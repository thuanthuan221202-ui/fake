package com.fakegps.browser

import android.content.Intent
import android.os.Bundle
import android.view.View
import android.widget.ArrayAdapter
import android.widget.Button
import android.widget.CheckBox
import android.widget.EditText
import android.widget.ListView
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import com.journeyapps.barcodescanner.ScanContract
import com.journeyapps.barcodescanner.ScanOptions
import org.json.JSONArray
import java.net.HttpURLConnection
import java.net.URL
import java.net.URLEncoder
import java.util.Locale

class MainActivity : AppCompatActivity() {

    private lateinit var etUrl: EditText
    private lateinit var etQuery: EditText
    private lateinit var etLat: EditText
    private lateinit var etLng: EditText
    private lateinit var cbFakeEnabled: CheckBox
    private lateinit var lvResults: ListView
    private lateinit var tvStatus: TextView

    private data class PlaceResult(val name: String, val lat: Double, val lng: Double)

    private val searchResults = mutableListOf<PlaceResult>()

    private val qrLauncher = registerForActivityResult(ScanContract()) { result ->
        val contents = result.contents
        if (!contents.isNullOrBlank()) {
            etUrl.setText(contents.trim())
            tvStatus.text = "Đã quét mã QR thành công!"
        }
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        etUrl = findViewById(R.id.etUrl)
        etQuery = findViewById(R.id.etQuery)
        etLat = findViewById(R.id.etLat)
        etLng = findViewById(R.id.etLng)
        cbFakeEnabled = findViewById(R.id.cbFakeEnabled)
        lvResults = findViewById(R.id.lvResults)
        tvStatus = findViewById(R.id.tvStatus)

        val prefs = getSharedPreferences("fake_gps_prefs", MODE_PRIVATE)
        etUrl.setText(
            prefs.getString(
                "url",
                "https://script.google.com/macros/s/AKfycbzcGxbBya059vu6IxslP11rgAmS7ikYZoYYQA3lQz_Ux4gV1YhdLzKPlm6yM-sFxni_Vg/exec"
            )
        )
        etLat.setText(prefs.getString("lat", "20.8422698"))
        etLng.setText(prefs.getString("lng", "106.6954935"))
        cbFakeEnabled.isChecked = prefs.getBoolean("enabled", true)

        findViewById<Button>(R.id.btnScanQr).setOnClickListener {
            val options = ScanOptions().apply {
                setDesiredBarcodeFormats(ScanOptions.QR_CODE)
                setPrompt("Quét mã QR chứa link")
                setBeepEnabled(true)
                setOrientationLocked(false)
            }
            qrLauncher.launch(options)
        }

        findViewById<Button>(R.id.btnSearch).setOnClickListener {
            handleSearchOrParse()
        }

        lvResults.setOnItemClickListener { _, _, position, _ ->
            val picked = searchResults.getOrNull(position) ?: return@setOnItemClickListener
            etLat.setText(String.format(Locale.US, "%.7f", picked.lat))
            etLng.setText(String.format(Locale.US, "%.7f", picked.lng))
            lvResults.visibility = View.GONE
            tvStatus.text = "Đã chọn tọa độ: ${picked.lat}, ${picked.lng}"
        }

        findViewById<Button>(R.id.btnOpenWeb).setOnClickListener {
            openWebView()
        }
    }

    private fun tryParseCoordsOrUrl(text: String): Pair<Double, Double>? {
        val s = text.trim()
        Regex("@(-?\\d+(?:\\.\\d+)?),\\s*(-?\\d+(?:\\.\\d+)?)").find(s)?.let {
            val lat = it.groupValues[1].toDoubleOrNull()
            val lng = it.groupValues[2].toDoubleOrNull()
            if (lat != null && lng != null) return lat to lng
        }
        Regex("!3d(-?\\d+(?:\\.\\d+)?)!4d(-?\\d+(?:\\.\\d+)?)").find(s)?.let {
            val lat = it.groupValues[1].toDoubleOrNull()
            val lng = it.groupValues[2].toDoubleOrNull()
            if (lat != null && lng != null) return lat to lng
        }
        Regex("^(-?\\d+(?:\\.\\d+)?)\\s*[,;\\s]\\s*(-?\\d+(?:\\.\\d+)?)$").find(s)?.let {
            val lat = it.groupValues[1].toDoubleOrNull()
            val lng = it.groupValues[2].toDoubleOrNull()
            if (lat != null && lng != null) return lat to lng
        }
        return null
    }

    private fun handleSearchOrParse() {
        val query = etQuery.text.toString().trim()
        if (query.isEmpty()) {
            Toast.makeText(this, "Nhập tên địa chỉ hoặc dán link Google Maps", Toast.LENGTH_SHORT).show()
            return
        }

        tryParseCoordsOrUrl(query)?.let { (lat, lng) ->
            etLat.setText(lat.toString())
            etLng.setText(lng.toString())
            lvResults.visibility = View.GONE
            tvStatus.text = "Đã tách tọa độ từ link/chuỗi!"
            return
        }

        tvStatus.text = "Đang tìm địa chỉ..."
        lvResults.visibility = View.GONE

        Thread {
            try {
                val encoded = URLEncoder.encode(query, "UTF-8")
                val url = URL("https://nominatim.openstreetmap.org/search?format=json&limit=5&q=$encoded")
                val conn = (url.openConnection() as HttpURLConnection).apply {
                    requestMethod = "GET"
                    setRequestProperty("User-Agent", "FakeGpsBrowser/1.0")
                    setRequestProperty("Accept-Language", "vi,en")
                    connectTimeout = 8000
                    readTimeout = 8000
                }
                val body = conn.inputStream.bufferedReader().use { it.readText() }
                val arr = JSONArray(body)
                val list = mutableListOf<PlaceResult>()
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    val name = obj.optString("display_name")
                    val lat = obj.optString("lat").toDoubleOrNull()
                    val lng = obj.optString("lon").toDoubleOrNull()
                    if (name.isNotEmpty() && lat != null && lng != null) {
                        list.add(PlaceResult(name, lat, lng))
                    }
                }
                runOnUiThread {
                    searchResults.clear()
                    searchResults.addAll(list)
                    if (list.isEmpty()) {
                        tvStatus.text = "Không tìm thấy địa chỉ. Thử từ khóa khác hoặc dán link Google Maps."
                    } else {
                        lvResults.adapter = ArrayAdapter(
                            this,
                            android.R.layout.simple_list_item_1,
                            list.map { it.name }
                        )
                        lvResults.visibility = View.VISIBLE
                        tvStatus.text = "Tìm thấy ${list.size} kết quả, chạm để chọn."
                    }
                }
            } catch (e: Exception) {
                runOnUiThread {
                    tvStatus.text = "Lỗi tìm địa chỉ: ${e.message}"
                }
            }
        }.start()
    }

    private fun openWebView() {
        val rawUrl = etUrl.text.toString().trim()
        if (rawUrl.isEmpty()) {
            Toast.makeText(this, "Vui lòng nhập hoặc quét link web", Toast.LENGTH_SHORT).show()
            return
        }
        val url = if (rawUrl.startsWith("http://") || rawUrl.startsWith("https://")) {
            rawUrl
        } else {
            "https://$rawUrl"
        }

        val latText = etLat.text.toString().trim().replace(',', '.')
        val lngText = etLng.text.toString().trim().replace(',', '.')
        val lat = latText.toDoubleOrNull()
        val lng = lngText.toDoubleOrNull()
        val enabled = cbFakeEnabled.isChecked

        if (enabled && (lat == null || lng == null || lat < -90 || lat > 90 || lng < -180 || lng > 180)) {
            Toast.makeText(this, "Tọa độ Latitude / Longitude không hợp lệ", Toast.LENGTH_SHORT).show()
            return
        }

        getSharedPreferences("fake_gps_prefs", MODE_PRIVATE).edit()
            .putString("url", url)
            .putString("lat", latText)
            .putString("lng", lngText)
            .putBoolean("enabled", enabled)
            .apply()

        val intent = Intent(this, WebViewActivity::class.java).apply {
            putExtra("url", url)
            putExtra("lat", lat ?: 0.0)
            putExtra("lng", lng ?: 0.0)
            putExtra("enabled", enabled)
        }
        startActivity(intent)
    }
}
