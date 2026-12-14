# PukiOffline 1.1 · iPhone

Bản thử nghiệm SwiftUI cho iOS 16.1 trở lên, chơi ngang và lưu trên máy. IPA chưa ký. Sau khi ký bằng chứng chỉ phù hợp, bạn có thể chơi không cần mạng hay tài khoản. Vàng, kim cương và vật liệu được dùng tự do. Không có giao dịch thật.

## Chơi thử trong 2 phút

1. Vào **Kho Pet**, tìm Yuki hoặc 3010 và chọn làm Pet chính. Chọn thêm một Pet khác bằng nút **Hỗ trợ**. Nút **Boss** dùng cho đấu tự do.
2. Trong **Nâng cấp**, thử **Cấp 1** rồi **Tối đa**. Cấp và sao lưu riêng cho từng Pet. Với GL Lucky, chọn 4 sao để bật thử đột phá.
3. Trong **Đội hình**, chọn một trong 5 Linh Thú, chỉnh cấp 1–3 và xem tổng chỉ số vào trận. Chọn Avatar có dòng HP, dmg hoặc ar để thử thay đổi. Danh sách dùng mã số.
4. Trong **Chọn ải**, kéo thanh đến màn 180 của Phó bản để gặp Archos, hoặc chọn Đấu trường để đấu AI. Chạm nút vàng **Chiến**. Có thể cuộn ngang hàng nút trên iPhone hẹp.
5. Vuốt hoặc chạm hai ô kề để ghép ít nhất ba viên. Số trên viên là hệ số. Chọn **Gợi ý** nếu chưa tìm được nước. Hết 15 giây máy đi thay. Một số kỹ năng yêu cầu chọn đá, chọn hàng, chọn bài hoặc canh lực. Khi hồi chiêu, ghép đá để giảm thời gian chờ.

## Phạm vi bản 1.1

| Mục | Có trong ứng dụng | Giới hạn |
|---|---|---|
| Kho | 473 mã có hoạt ảnh đứng, 463 hồ sơ chỉ số PC. Tìm theo tên hoặc mã, xem thử ảnh, hoạt ảnh và âm thanh | 10 mã chỉ có hình dùng chỉ số mẫu. Tốc độ hoạt ảnh ước lượng |
| Tăng trưởng | 9 chỉ số riêng, 40 cấu hình sao. Mặc định mở tối đa. Cấp 12 thông thường, 9 Pet có r_lv 13 được thử cấp 13 | Giới hạn cấp 13 suy ra từ cấu hình. Điều kiện đổi, sở hữu và thu thập mảnh được bỏ qua |
| Kỹ năng | 47 hồ sơ gồm 46 chủ động và GiantWhale nội tại. 33 mô tả từ bộ cài, 14 tóm tắt từ video và ảnh | Mô tả có thể khác hiệu ứng chạy. Chưa tái hiện đủ mọi chiêu, cặp hợp thể hoặc mốc sao |
| Phó bản | 199 màn, 30 chương, 131 mã đối thủ | Mở tự do, dùng chung bàn đấu |
| Đảo Thần Tiên | 266 màn, 50 vùng, 263 mã đối thủ | Chưa có bản đồ di chuyển và toàn bộ điều kiện thưởng |
| Đấu trường | Đối thủ AI, Elo lưu cục bộ, thắng +15 và thua −15 | Đấu tập, không có người chơi mạng. Thoát qua Về nhà khi chưa thắng được tính thua |
| Đội hình | Hỗ trợ cộng HP và 1/4 Kiếm theo quy tắc thử nghiệm. 5 Linh Thú có 3 cấp. 266 mục Avatar, 100 mục có trường bổ sung | Chưa mặc nguyên bộ trang bị hay thay diện mạo. Chỉ áp dụng một số chỉ số cố định |
| Chiến đấu | Bàn 8×8, đồng hồ, gợi ý, chuỗi ghép, mana và nộ tối đa 300, giáp, chí mạng, một số hiệu ứng boss | Trừ giáp, AI, hồi chiêu, các điều kiện tích điểm và cân bằng sát thương là mô phỏng. Có ải khó hoặc chưa cân bằng |
| Tài nguyên | 29.612 mục trong chỉ mục ảnh và âm thanh, 1.605 chuỗi hoạt ảnh | Bao gồm tài nguyên chưa đưa vào màn chơi. Không kèm APK, EXE, DLL, video hay dữ liệu tài khoản |

**Chưa có chế độ chơi riêng** cho Boss Cổ Đại, Tháp Tinh Anh, Viễn Chinh, Trận Hình Chiến, cửa hàng, lật thẻ và vòng quay. Không có hệ thống máy chủ, thưởng ngày hay đồng bộ tiến độ.

## Cách tính đang dùng

- Với n bằng cấp trừ 1, hệ số cấp là (1,1 + 0,001 × n) mũ n. Nhân tiếp hệ số sao mũ số sao rồi làm tròn hệ số gộp đến ba chữ số thập phân. Nhân với chỉ số gốc và bỏ phần lẻ. HP dùng 1,06, Kiếm 1,01, Giáp 1,07, kháng 1,05. Chí mạng dùng 1,01 và cộng thêm một điểm mỗi sao theo các mẫu quan sát.
- Mỗi viên đá cùng cấp có trọng số 2.500, cao hơn có trọng số 7.500. Đá thấp hơn bị chia cho 3 mũ chênh lệch. Từ cấp 7 nhân thêm cấp mũ 0,45. Tổng trọng số chia 100 và giới hạn ở 100%. Kết quả nâng do máy tự quay. Chưa tính thưởng tài khoản hay hiệu chỉnh phía máy chủ.
- Yuki dùng 7 Kiếm và phản sát thương. Lucky có ba bài với hồi mana, hút máu hoặc choáng. Đột phá Lucky thử cộng thêm 5 điểm phần trăm sát thương theo máu boss, chưa xác minh phép cộng này. Galaxy X tích theo mana thu khi dùng chiêu. Hệ thống cộng dồn sử dụng thông số từ cấu hình, điều kiện kích hoạt có thể khác bản mạng.
- Các bảng gốc đã lọc nằm trong Vault. Có thể xem chi tiết từng Pet trong [Danh sách 47 kỹ năng](SKILLS.md), [463 hồ sơ Pet](Vault/roster.json), [Phó bản](Vault/campaign.json), [Thần Tiên](Vault/fairy.json), [Linh Thú](Vault/spirits.json), [Avatar](Vault/wardrobe.json) và [75 mã hiệu ứng](Vault/glossary.json). Không phải tất cả trường đều tham gia tính toán.
