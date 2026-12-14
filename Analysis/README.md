# Kiểm kê Pet Puzzle 1.7.4-b19 cho PetOffline 0.3

## Phạm vi kiểm tra

Đã đọc 58 tệp và 12 mục thư mục trong RAR5. Tệp nén dài 639.979.299 byte, tổng sau giải nén là 2.647.054.506 byte. Bản Windows x86-64 dùng Unity 6000.7.0b7 và IL2CPP. SHA-256 của RAR là `ccaff842b794b636428c270de1971ddffb31e53a5164bb7571d631b12d156306`.

Đã đọc riêng bảng đối tượng của 17 tệp Unity để tránh đếm lặp khi một cảnh tham chiếu tệp khác. Có 80.744 đối tượng thuộc 55 nhóm, trong đó hai mã loại chưa nhận diện chiếm 12 và 4 byte. Công cụ dùng gồm libarchive, UnityPy, fsb5, FFmpeg và bảng Vorbis của [vgmstream](https://github.com/vgmstream/vgmstream) cho đoạn home 63 giây.

## Từ dữ liệu Windows sang iOS

| Thành phần | Kết quả và cách sử dụng |
|---|---|
| 5 tệp resS | Tổng 2.433.035.872 byte, riêng resources.assets.resS là 2.324.327.168 byte. Texture tham chiếu 2.432.505.447 byte. Một Cubemap chứa 524.280 byte được tách thành 6 mặt 128 × 128. Chênh lệch còn lại là 6.145 byte. |
| 4.429 Texture2D | Chuyển 4.219 ảnh có kích thước hợp lệ sang PNG ở độ phân giải gốc của lớp lớn nhất. 210 mục không có kích thước để hiển thị. Không giữ các mức mipmap thấp. |
| 10.597 Sprite | Dùng vùng cắt từ ảnh mẹ hoặc ảnh tách từ atlas. Đã lần tham chiếu sang resources.assets cho 57 sprite của hai sharedassets. 26 vùng cần điều chỉnh biên hoặc làm tròn, trong đó hai vùng nhỏ dưới một pixel dùng ảnh mẹ. Một số sprite có thể hiện cả khoảng trong suốt hoặc các phần lân cận do không tái tạo lưới Unity. |
| 101 AudioClip | Bốn tệp resource có tổng 4.940.288 byte. Chuyển FSB5 sang AAC trong M4A, có nén lại. Thư viện cho phát riêng và chọn nhạc lặp. Trận đấu phát âm thanh đổi ô, combo, va chạm, thắng và thua. |
| 688 khung thẻ | 8 chuỗi, mỗi chuỗi 86 ảnh. Số thẻ 4, 5, 9, 10, 11, 12, 15, 16. Hoạt ảnh trong app phát theo thời gian mô phỏng. |
| 33 TextAsset | Hai bảng ngôn ngữ vi và en có 6.743 khóa mỗi bảng. skill_pet có 44 cặp mã thẻ và Pet. SkillCardCostBoxes có 24 mục bố cục. Bảng hiển thị chi phí không cho biết công thức sát thương. Cấu hình dịch vụ không được kích hoạt trên iOS. |
| 13.464 GameObject, 21.905 MonoBehaviour, 3.687 MonoScript | Lập chỉ mục đối tượng và tham chiếu script. Không giải tuần tự toàn bộ trường riêng hay khôi phục thân hàm C#. |
| 24 AnimationClip, 20 AnimatorController, 143 Animator | Đã kiểm kê, chưa chuyển các máy trạng thái, đường cong hoạt ảnh và liên kết đối tượng sang SwiftUI. |
| 209 Font, 261 Material, 117 Shader, 13 ComputeShader, 13 Mesh | Có trong bảng đối tượng. Ứng dụng dùng phông hệ thống và bộ vẽ iOS. Chưa triển khai lại shader, phông, vật liệu hay mô hình Unity. |
| 719 tham chiếu bundle ngoài | 605 tên gói thuộc petsremote. Không có tệp .bundle tương ứng trong RAR. Tên gói không khẳng định một Pet chơi được. |
| 18 DLL và 2 EXE | Thành phần chạy Windows. Không đóng gói mã thực thi Windows vào IPA. Bảng metadata Assembly-CSharp có 5.044 định nghĩa kiểu và 42.679 phương thức kể cả mã sinh tự động. |

## Cảnh và giới hạn phục dựng

Các cảnh được ghép theo thứ tự đường dẫn trong bản build. QuangTruong có 9.525 đối tượng. Tệp level3 tương ứng battleScene chỉ có 8 đối tượng với một GameObject là EventSystem. Hai script của cảnh là EventSystem và StandaloneInputModule. Cần dữ liệu được khởi tạo trong lúc chạy để dựng trận. Tên BoardWsApplier, HandleMatchStart và LoadBoardFromSnapshot cho thấy có xử lý trạng thái trận đấu nhận từ bên ngoài. Không có mã nguồn máy chủ trong RAR.

PetOffline dùng luật chơi cục bộ, không tái hiện đầy đủ kỹ năng, nâng cấp, gacha, bang hội, PvP hay đồng bộ tài khoản. Có thể tra ảnh trong thư viện và gán vào trận. 81 hình Pet đã chọn trong bản trước vẫn là bộ chọn chính. Các mã thiếu ảnh dùng hình thay thế.

## Cách tra cứu

- [files.csv](files.csv) liệt kê đường dẫn, kích thước và SHA-256 từng tệp.
- [types.csv](types.csv) tổng hợp số lượng và byte của các loại đối tượng. Không cộng số byte tham chiếu vào tổng RAR lần nữa.
- [objects.csv](objects.csv) chứa từng đối tượng. Ghép source với pathID để có khóa duy nhất. Với MonoBehaviour, detail là pathID script, cần xét cả tệp tham chiếu. index là đã kiểm kê, empty là texture không có kích thước.
- [scenes.csv](scenes.csv), [sounds.csv](sounds.csv), [text.csv](text.csv) phân tích từng cảnh, âm thanh và nguồn văn bản.
- [bundles.csv](bundles.csv) liệt kê các tham chiếu động nhận diện theo mẫu đường dẫn trong catalog.bin.
- [media.csv](media.csv) ánh xạ khóa tệp sang gói, vị trí và số byte. [library.json](../Vault/library.json) là danh mục thật của app, lưu vị trí, độ dài và vùng cắt. Tra theo id để tìm cả sprite.
- 14.923 mục trong app trỏ đến 4.236 PNG riêng biệt và 101 đoạn âm thanh. Các gói còn giữ một bản chuyển mã âm thanh dư không được tham chiếu. Bộ kiểm tra cục bộ đã đọc cấu trúc PNG và kiểm tra biên các vùng cắt. [verify.py](../verify.py) kiểm tra SHA-256 các gói và mọi vị trí dữ liệu bên trong IPA. Các kiểm tra này không thay cho chơi thử trên iPhone.
