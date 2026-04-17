# 🛡️ SOC Lab: Automated Brute Force Mitigation with Wazuh SIEM/XDR

## 📝 Mô tả dự án (Project Overview)

Dự án này triển khai một môi trường **Security Operations Center (SOC)** hoàn chỉnh nhằm giám sát, phát hiện và tự động ngăn chặn các cuộc tấn công dò mật khẩu (Brute Force) theo thời gian thực. Hệ thống sử dụng **Wazuh (SIEM/XDR)** để phân tích dữ liệu tập trung từ các Endpoint và thực thi phản thủ chủ động (Active Response) để bảo vệ hạ tầng.

### 🎯 Mục tiêu chính:

- **Detection:** Giám sát các lần đăng nhập thất bại (Event ID 4625) trên Windows 10 thông qua Wazuh Agent.
- **Logic:** Xử lý vấn đề trích xuất IP tấn công bằng **Custom XML Rules (ID 100002)**.
- **Automation:** Tự động chặn IP kẻ tấn công thông qua Windows Firewall ngay lập tức.

---

## 🏗️ Thành phần hệ thống (Lab Infrastructure)

- **Attacker:** Kali Linux (IP: `192.168.12.136`) - Sử dụng Hydra cho RDP Brute Force.
- **Victim (Endpoint):** Windows 10 (IP: `192.168.12.160`) - Cài đặt Wazuh Agent để đẩy log về Manager.
- **SOC Manager:** Wazuh Server trên Ubuntu (IP: `192.168.12.142`) - Trung tâm xử lý và điều phối phản ứng.

---

## 🚀 Hướng dẫn thực hiện Lab (Step-by-Step Guide)

### Bước 1: Thiết lập môi trường giám sát

1. **Cài đặt Wazuh Manager:** Triển khai Wazuh Server trên nền tảng Ubuntu.
2. **Cài đặt Wazuh Agent:** Cài đặt Agent trên máy Windows 10 và kết nối về IP của Manager.
3. **Cấu hình Log:** Đảm bảo Windows Event Log (Security) được đẩy về Manager, đặc biệt là mã sự kiện **4625**.

### Bước 2: Cấu hình quy tắc tùy chỉnh (Custom Rules)

Do bộ giải mã mặc định có thể gặp khó khăn trong việc trích xuất IP cho Active Response, chúng ta cần tạo quy tắc riêng:

1. Truy cập vào file `/var/ossec/etc/rules/local_rules.xml` trên Manager.
2. Thêm **Rule ID 100002** (Level 10) để bắt dữ liệu từ trường `win.eventdata.ipAddress`.

### Bước 3: Thiết lập phản ứng tự động (Active Response)

1. Trên Manager, cấu hình file `ossec.conf` để định nghĩa lệnh chặn.
2. Sử dụng lệnh `netsh.exe` để can thiệp vào tường lửa Windows.
3. Thiết lập Active Response kích hoạt ngay khi Rule 100002 xuất hiện.

### Bước 4: Tấn công mô phỏng và Kiểm chứng

1. **Tấn công:** Từ Kali Linux, thực hiện tấn công Brute Force vào dịch vụ RDP của máy Windows.
2. **Theo dõi:** Quan sát Dashbroad Wazuh để thấy các cảnh báo đăng nhập thất bại tăng đột biến (ví dụ: 783 hits).
3. **Xác minh:** Kiểm tra log Active Response để thấy lệnh `netsh` đã thực thi.
4. **Kết quả:** Kiểm tra Windows Firewall trên máy Victim, quy tắc chặn mang tên **"WAZUH ACTIVE RESPONSE BLOCKED IP"** phải được tạo ra tự động.

---

## 📂 Cấu trúc thư mục dự án

| Thư mục                                 | Nội dung                                                  |
| :-------------------------------------- | :-------------------------------------------------------- |
| [📂 `configurations`](./configurations) | Chứa file `ossec.conf` và các Custom Rules kỹ thuật.      |
| [📂 `scripts`](./scripts)               | Các kịch bản Bash/PowerShell hỗ trợ tấn công và kiểm tra. |
| [📂 `screenshots`](./screenshots)       | Hình ảnh minh chứng (PoC) cho từng giai đoạn của Lab.     |

---

**Author:** Nguyễn Tiến Trung
**Category:** Cybersecurity / SOC / SIEM
