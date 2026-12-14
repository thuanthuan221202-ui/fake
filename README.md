# PukiOffline • thử nghiệm iPhone, iOS 16.1+

Ứng dụng SwiftUI độc lập, không dùng máy chủ hay tài khoản Pukiwo. Nhánh dự kiến pukiwo-offline-ios. Dữ liệu đầu vào từ APK com.d3.pukiwo (versionName 1.49.0.0). Không kèm APK, thư viện thực thi Android hay thông tin kết nối dịch vụ.

## Dùng thử
- Chọn Kho Pet để tìm theo ID hoặc tên Yuki. Chạm Đứng, Đánh, Chiêu hoặc Gục khi có khung tương ứng. Có thể chọn làm Pet hoặc boss.
- Dùng nút sao để thử từng mốc. Nâng cấp miễn phí đến cấp 50 theo chỉ số mô phỏng. Cấp và sao dùng chung. Vàng và kim cương hiển thị vô hạn.
- Trong trận, chạm hai ô kề hoặc vuốt. Boss chọn nước có tổng hệ số cao nhất. Đồng hồ 15 giây tự chọn nước khi hết giờ. Phép tính ghép ô, giáp và AI là quy tắc viết mới.
- MG Yuki dùng hình #3010 dựa trên đối chiếu hình thẻ. Bắt đầu trận có đủ 100 mana và 100 nộ. Nhấn Bong bóng để thử ngay. Cấp 12 dùng HP 3.818, Kiếm 1.291 và giáp 375 từ ảnh. 10% chí mạng là thông số hiển thị, chưa tính vào đòn đánh.
- Bản thử tính 7 Kiếm bằng 7 lần chỉ số Kiếm. Mức 1–2 sao tiêu hao 100 mỗi loại, 3–4 sao hoàn 50 mỗi loại. Phản 20% HP thực mất sau giáp, tối đa 100.000 trong 1 lượt đối thủ. Mốc 4 sao dùng 50%, tối đa 250.000 trong 2 lượt đối thủ, bao gồm hoàn tài nguyên mốc 3 sao. Chưa biết ngoại lệ ở phần ảnh bị cắt. Các Pet khác dùng đòn mô phỏng.
- 473 mã có ảnh đứng. Ảnh động dùng WebP tối đa 360 px cho từng khung flash, phát theo thứ tự tên tệp với tốc độ ước lượng. Không dựng lại bộ xương NewBone. Âm thanh chuyển sang AAC. Một số ảnh atlas cắt hình chữ nhật có thể có viền. Không có máy chủ hay cơ chế gốc đầy đủ.

## Kiểm tra
Chạy python3 checkmedia.py trong thư mục dự án. Workflow macOS biên dịch Checks.swift cùng Logic.swift, kiểm thử bàn đấu và bong bóng rồi tạo dự án với XcodeGen. Sau khi build, verify.py kiểm tra IPA chưa ký và 37 gói dữ liệu. Cần ký phù hợp trước khi cài đặt.

## Kỹ năng trong bản offline
Kho Pet có bộ lọc 46 chiêu. Vault/skills.json lưu tên trường phản hồi, lớp điều khiển và cờ xử lý riêng. Vault/effects.json chứa tên hằng số. Vault/frames.json lưu khung, tọa độ và kích thước để tham khảo. Một số mục dữ liệu chỉ nằm trong danh mục.
18 Pet có thao tác riêng theo nhóm. Chạm nút kỹ năng và chọn ô, chọn hàng, chọn thẻ hoặc canh lực. Chạm Hủy để quay về ghép ô. Số hàng, vùng nổ, hệ số, tác dụng thẻ, khả năng hồi phục và giảm sát thương là mô phỏng. Các Pet còn lại chia sẻ một số chiêu. Không triển khai toàn bộ nội tại, sự kiện và chế độ trực tuyến.
