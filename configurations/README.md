# ⚙️ Configuration Files

Thư mục này chứa các tệp cấu hình cốt lõi được sử dụng trong dự án SOC Lab để thiết lập cơ chế **Phát hiện và Ngăn chặn Tấn công Tự động (Active Response)**. 

## 📂 Danh mục tệp tin

| Tên tệp | Vai trò | Chức năng chính |
| :--- | :--- | :--- |
| `wazuh-manager.conf` | Server Side | Định nghĩa các lệnh (`command`) và kịch bản phản ứng (`active-response`) trên Wazuh Manager. |
| `custom-rules.xml` | Logic | Chứa quy tắc tùy chỉnh (Rule 100002) để trích xuất IP từ Windows Events và kích hoạt phản thủ. |
| `wazuh-agent-windows.conf` | Endpoint Side | Cấu hình phía máy Windows 10 để cho phép thực thi lệnh từ Manager. |

---

## 🚀 Điểm nhấn kỹ thuật (Technical Highlights)

### 1. Giải quyết vấn đề "IP Mapping" trong `custom-rules.xml`
Đây là phần quan trọng nhất của dự án. Mặc định, Wazuh không tự động lấy IP từ trường `win.eventdata.ipAddress` của Windows để làm tham số cho lệnh chặn.
* **Giải pháp:** Tôi đã viết Rule ID **100002** để "bắt" dữ liệu từ trường này và nâng mức cảnh báo lên **Level 10**, từ đó kích hoạt Active Response.

### 2. Tự động hóa phòng thủ trong `wazuh-manager.conf`
Trong tệp này, tôi đã thiết lập:
* **Command:** Khai báo việc sử dụng `netsh.exe` có sẵn trên Windows để thực hiện chặn.
* **Active-Response:** Thiết lập ngưỡng kích hoạt ngay khi Rule 100002 được thỏa mãn, với thời gian chặn (timeout) là **300 giây**.

---

## 🛠️ Cách triển khai lại (How to Replicate)
1. Sao chép nội dung `custom-rules.xml` vào file `/var/ossec/etc/rules/local_rules.xml` trên Wazuh Manager.
2. Cập nhật file `/var/ossec/etc/ossec.conf` trên Manager bằng các đoạn mã trong tệp `wazuh-manager.conf` tương ứng.
3. Đảm bảo phía Windows Agent đã bật Active Response trong file cấu hình cục bộ (`wazuh-agent-windows.conf`).
4. Khởi động lại các dịch vụ (`wazuh-manager` và `Wazuh Agent`) để áp dụng thay đổi.

> **Lưu ý:** Các file cấu hình đã được gỡ bỏ thông tin nhạy cảm (Sanitized) để đảm bảo an toàn bảo mật trước khi upload lên GitHub.