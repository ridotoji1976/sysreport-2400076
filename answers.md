## Khác nhau giữa git revert và git reset --hard

- `git revert <commit>`: Tạo một commit mới đảo ngược lại thay đổi của commit mục tiêu, giữ nguyên lịch sử các commit trước đó. An toàn khi nhánh đã đẩy lên remote hoặc làm việc nhóm.
- `git reset --hard <commit>`: Đưa con trỏ nhánh lùi trực tiếp về commit mục tiêu và xóa sạch các thay đổi ở staging area lẫn working directory sau commit đó; làm thay đổi lịch sử nên dễ gây xung đột khi đã push.
