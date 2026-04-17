#!/bin/bash
# Dọn dẹp log cũ trên Wazuh Manager để bắt đầu phiên test mới
echo "[+] Đang dừng dịch vụ Wazuh..."
sudo systemctl stop wazuh-manager

echo "[+] Xóa các cảnh báo (alerts) cũ..."
sudo rm -rf /var/ossec/logs/alerts/alerts.json
sudo rm -rf /var/ossec/logs/alerts/alerts.log

echo "[+] Khởi động lại dịch vụ..."
sudo systemctl start wazuh-manager
echo "[+] Lab đã sẵn sàng cho đợt tấn công mới!"