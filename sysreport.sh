#!/bin/bash
# Tác giả: Nguyễn Duy Hưng | MSSV: 2400076
# Mô tả: Thu thập thông tin hệ thống Linux và xuất báo cáo ra tệp

if [ "$#" -lt 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT_FILE="$1"

collect_basic_info() {
    {
        echo "================ BÁO CÁO HỆ THỐNG SYSREPORT ================"
        echo "Thời điểm tạo báo cáo: $(date '+%Y-%m-%d %H:%M:%S')"
        echo "Hostname: $(hostname)"
        echo "Kernel: $(uname -r)"
        echo ""
        echo "--- Bộ nhớ RAM (free -h) ---"
        free -h
        echo ""
        echo "--- Dung lượng phân vùng / (df -h /) ---"
        df -h /
        echo ""
        echo "Số tiến trình đang chạy: $(ps -e --no-headers | wc -l)"
        echo ""
        echo "--- Top 5 tiến trình chiếm nhiều RAM nhất ---"
        ps aux --sort=-%mem | head -n 6
        echo ""
        echo "--- Người dùng có UID >= 1000 ---"
        awk -F: '$3 >= 1000 {print $1 " (UID=" $3 ", Home=" $6 ")"}' /etc/passwd
    } > "$OUTPUT_FILE"
}

check_disk_warning() {
    local usage_pct
    usage_pct=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

    # Vòng lặp kiểm tra hợp lệ giá trị phần trăm
    for val in "$usage_pct"; do
        if [ "$val" -gt 80 ]; then
            echo "CẢNH BÁO: Ổ đĩa sắp đầy (${val}%)"
        else
            echo "Ổ đĩa ổn định (${val}%)"
        fi
    done
}

collect_basic_info
check_disk_warning

collect_network_info() {
    {
        echo ""
        echo "--- Địa chỉ IP các card mạng (ip -br addr) ---"
        ip -br addr
        echo ""
        echo "--- Các cổng đang lắng nghe (ss -tuln) ---"
        ss -tuln
    } >> "$OUTPUT_FILE"
}

collect_network_info
