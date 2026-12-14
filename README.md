# PetOffline 0.3 · iOS 16.1+

[Đọc báo cáo kiểm kê và các bảng CSV](Analysis/README.md) · [Xem các lượt build](https://github.com/thuanthuan221202-ui/fake/actions?query=branch%3Apet-offline-ios)

Trò chơi SwiftUI ngoại tuyến với bàn 8×8. Cài bằng IPA đã ký cho thiết bị. Bản tải từ Actions là tệp ZIP, giải nén để lấy IPA chưa ký. Không đưa chứng chỉ hoặc mật khẩu lên kho.

## Thử bản mới

1. Mở **Thư viện** ở bên trái màn hình. Đồng hồ tạm dừng trong khi xem.
2. Chọn **Phông nền** hoặc **Ảnh**, chạm ảnh rồi đặt làm nền, hình Pet hoặc hình boss. Đổi hình không thay đổi chỉ số.
3. Chọn **Thẻ chiêu** rồi chạm một khung để xem chuỗi chuyển động và đặt hiệu ứng cho đòn đánh. Tìm card4, card5, card9, card10, card11, card12, card15 hoặc card16.
4. Mở **Âm thanh**, tìm adventure hoặc isle và chọn nhạc nền. Chạm **Mặc định** để bỏ hình tùy chỉnh, nhạc nền và đặt lại hiệu ứng. Cài đặt được lưu trên máy.
5. Vào trận, vuốt ô lửa thứ ba hàng hai sang phải để ghép ba ô sét tổng 11. Boss chọn nước có tổng hệ số cao nhất. Sau 14 giây máy chọn hộ. Thanh dưới hỗ trợ hồi HP, năng lượng, giáp và tăng sức mạnh khi đầy thanh vàng.

## Phạm vi bản thử

29 gói chứa ảnh và âm thanh, tổng 822.028.736 byte trước khi nén IPA. Thư viện 14.923 mục dùng chung dữ liệu ảnh. Một số hình là mảnh giao diện hoặc khung hiệu ứng. Bộ chọn Pet có 81 hình, các mã khác có thể hiện ảnh tạm. Vàng và kim cương hiển thị vô hạn, các lựa chọn miễn phí. Chưa có cửa hàng hay hệ thống tiến hóa. Công thức, đối thủ, thời gian hiệu ứng và kỹ năng đều mô phỏng.

## Build

Đẩy mã lên nhánh pet-offline-ios. Workflow kiểm thử bàn đấu, tạo dự án bằng XcodeGen trên macOS, build rồi kiểm tra trực tiếp gói IPA bằng verify.py. Tệp trong Vault cần đi cùng phiên bản library.json và checksums.txt tương ứng. Dữ liệu được đọc theo vị trí byte khi cần.
