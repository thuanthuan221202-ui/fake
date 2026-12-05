package com.fakegps.browser

import android.annotation.SuppressLint
import android.graphics.Bitmap
import android.os.Bundle
import android.webkit.CookieManager
import android.webkit.GeolocationPermissions
import android.webkit.WebChromeClient
import android.webkit.WebResourceRequest
import android.webkit.WebView
import android.webkit.WebViewClient
import android.widget.Button
import android.widget.TextView
import androidx.activity.OnBackPressedCallback
import androidx.appcompat.app.AppCompatActivity
import androidx.webkit.WebViewCompat
import androidx.webkit.WebViewFeature

class WebViewActivity : AppCompatActivity() {

    private lateinit var webView: WebView

    @SuppressLint("SetJavaScriptEnabled")
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_webview)

        val url = intent.getStringExtra("url") ?: "https://google.com"
        val lat = intent.getDoubleExtra("lat", 20.8422698)
        val lng = intent.getDoubleExtra("lng", 106.6954935)
        val enabled = intent.getBooleanExtra("enabled", true)

        val tvBanner = findViewById<TextView>(R.id.tvBanner)
        tvBanner.text = if (enabled) {
            "Fake GPS: $lat, $lng"
        } else {
            "Fake GPS: ĐANG TẮT"
        }

        webView = findViewById(R.id.webView)

        val cookieManager = CookieManager.getInstance()
        cookieManager.setAcceptCookie(true)
        cookieManager.setAcceptThirdPartyCookies(webView, true)

        webView.settings.apply {
            javaScriptEnabled = true
            domStorageEnabled = true
            databaseEnabled = true
            setGeolocationEnabled(true)
            useWideViewPort = true
            loadWithOverviewMode = true
        }

        val overrideScript = buildOverrideScript(lat, lng)

        if (enabled && WebViewFeature.isFeatureSupported(WebViewFeature.DOCUMENT_START_JAVASCRIPT)) {
            WebViewCompat.addDocumentStartJavaScript(webView, overrideScript, setOf("*"))
        }

        webView.webChromeClient = object : WebChromeClient() {
            override fun onGeolocationPermissionsShowPrompt(
                origin: String?,
                callback: GeolocationPermissions.Callback?
            ) {
                callback?.invoke(origin, true, false)
            }
        }

        webView.webViewClient = object : WebViewClient() {
            override fun shouldOverrideUrlLoading(
                view: WebView?,
                request: WebResourceRequest?
            ): Boolean = false

            override fun onPageStarted(view: WebView?, url: String?, favicon: Bitmap?) {
                super.onPageStarted(view, url, favicon)
                if (enabled) view?.evaluateJavascript(overrideScript, null)
            }

            override fun onPageFinished(view: WebView?, url: String?) {
                super.onPageFinished(view, url)
                if (enabled) view?.evaluateJavascript(overrideScript, null)
            }
        }

        findViewById<Button>(R.id.btnBack).setOnClickListener { finish() }
        findViewById<Button>(R.id.btnReload).setOnClickListener { webView.reload() }

        onBackPressedDispatcher.addCallback(this, object : OnBackPressedCallback(true) {
            override fun handleOnBackPressed() {
                if (webView.canGoBack()) {
                    webView.goBack()
                } else {
                    finish()
                }
            }
        })

        webView.loadUrl(url)
    }

    private fun buildOverrideScript(lat: Double, lng: Double): String = """
        (() => {
          if (window.__fakeGpsInstalled) return;
          window.__fakeGpsInstalled = true;
          const LAT = $lat;
          const LNG = $lng;
          const ACCURACY = 18;
          const makePos = () => ({
            coords: {
              latitude: LAT,
              longitude: LNG,
              accuracy: ACCURACY,
              altitude: null,
              altitudeAccuracy: null,
              heading: null,
              speed: null,
              toJSON() {
                return { latitude: LAT, longitude: LNG, accuracy: ACCURACY, altitude: null, altitudeAccuracy: null, heading: null, speed: null };
              }
            },
            timestamp: Date.now(),
            toJSON() {
              return { coords: this.coords.toJSON(), timestamp: this.timestamp };
            }
          });
          const fakeGet = function(success) {
            if (typeof success === 'function') setTimeout(() => success(makePos()), 30);
          };
          const fakeWatch = function(success) {
            if (typeof success === 'function') setTimeout(() => success(makePos()), 30);
            return 1;
          };
          if (typeof Geolocation !== 'undefined' && Geolocation.prototype) {
            Object.defineProperty(Geolocation.prototype, 'getCurrentPosition', { value: fakeGet, configurable: true, writable: true });
            Object.defineProperty(Geolocation.prototype, 'watchPosition', { value: fakeWatch, configurable: true, writable: true });
          }
          if (navigator.geolocation) {
            try {
              navigator.geolocation.getCurrentPosition = fakeGet;
              navigator.geolocation.watchPosition = fakeWatch;
            } catch (_) {}
          }
        })();
    """.trimIndent()
}
