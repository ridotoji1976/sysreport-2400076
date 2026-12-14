## Khác nhau giữa git revert và git reset --hard

- `git revert <commit>`: Tạo một commit mới đảo ngược lại thay đổi của commit mục tiêu, giữ nguyên lịch sử các commit trước đó. An toàn khi nhánh đã đẩy lên remote hoặc làm việc nhóm.
- `git reset --hard <commit>`: Đưa con trỏ nhánh lùi trực tiếp về commit mục tiêu và xóa sạch các thay đổi ở staging area lẫn working directory sau commit đó; làm thay đổi lịch sử nên dễ gây xung đột khi đã push.

## Giấy phép mã nguồn mở

- (a) Giấy phép MIT là giấy phép dạng **permissive** (cho phép tự do sử dụng, sao chép, sửa đổi và phân phối lại, kể cả trong dự án thương mại/mã nguồn đóng, miễn giữ nguyên thông báo bản quyền và giấy phép gốc).
- (b) Điểm khác biệt chính giữa MIT và GPL-3.0: GPL-3.0 là giấy phép **copyleft** yêu cầu mã nguồn phái sinh/phân phối phải giữ nguyên giấy phép GPL-3.0, trong khi MIT cho phép đưa mã vào sản phẩm phái sinh mà không bắt buộc mở nguồn phần phát triển thêm.
- (c) 3 phần mềm mã nguồn mở đã dùng trong bài:
  1. **GNU Bash** — giấy phép **GPL-3.0**
  2. **Git** — giấy phép **GPL-2.0**
  3. **Linux kernel** — giấy phép **GPL-2.0**
