#!/bin/bash
# Tac gia: avinh
# MSSV: 2400166
# Mo ta: Thu thap thong tin he thong Linux

if [ $# -ne 1 ]; then
    echo "Usage: ./sysreport.sh <output_file>"
    exit 1
fi

OUTPUT="$1"

get_disk_usage() {
    df -h / | awk 'NR==2 {print $5}' | tr -d '%'
}

{
    echo "===== SYSTEM REPORT ====="
    echo "Thoi gian tao: $(date)"
    echo "Ten may: $(hostname)"
    echo "Kernel: $(uname -r)"

    echo ""
    echo "===== RAM ====="
    free -h

    echo ""
    echo "===== DISK ====="
    df -h /

    echo ""
    echo "===== SO TIEN TRINH ====="
    ps -e --no-headers | wc -l

    echo ""
    echo "===== 5 TIEN TRINH SU DUNG NHIEU RAM NHAT ====="
    ps aux --sort=-%mem | head -6

    echo ""
    echo "===== NGUOI DUNG UID >= 1000 ====="
    awk -F: '$3 >= 1000 {print $1, $3}' /etc/passwd

    echo ""
    echo "===== KIEM TRA TIEN TRINH ====="
    for process in $(ps -e -o comm= | head -5); do
        echo "$process"
    done

    echo ""
    echo "===== THONG TIN MANG ====="
    echo "Dia chi IP:"
    ip -br addr

    echo ""
    echo "Cac cong dang lang nghe:"
    ss -tuln
} > "$OUTPUT"

DISK=$(get_disk_usage)

if [ "$DISK" -gt 80 ]; then
    echo "CANH BAO: O dia sap day (${DISK}%)"
else
    echo "O dia on dinh (${DISK}%)"
fi

echo "Da tao bao cao tai: $OUTPUT"
