# 🛡️ SOC Lab: Automated Brute Force Detection & Mitigation with Wazuh

Dự án này triển khai hệ thống giám sát và phản ứng sự cố tự động, tập trung vào việc phát hiện và ngăn chặn các cuộc tấn công dò mật khẩu (Brute Force) trong thời gian thực trên nền tảng **Wazuh (SIEM/XDR)**.

---

## 🏗️ Kiến trúc hệ thống

- **Attacker:** Kali Linux (IP: `192.168.12.136`).
- **Victim (Endpoint):** Windows 10 (IP: `192.168.12.160`).
- **SOC Manager:** Wazuh Server (Ubuntu).

---

## 📊 Minh chứng thực tế (Proof of Concept)

Quá trình vận hành được chia thành 3 giai đoạn chính dựa trên các dữ liệu thực tế thu thập được:

### Giai đoạn 1: Giám sát và Phát hiện (Detection)

**1. Tổng quan bảng điều khiển Wazuh (Wazuh Dashboard Overview)**
Giao diện quản trị chính cung cấp cái nhìn tổng thể về trạng thái hệ thống

- **Trạng thái:** Trong 24 giờ qua, hệ thống ghi nhận 130 cảnh báo mức độ trung bình và 392 cảnh báo mức độ thấp.
- **Phạm vi:** Các module chính bao gồm Endpoint Security, Threat Intelligence, Security Operations và Cloud Security được hiển thị đầy đủ.

**2. Danh sách các sự kiện đăng nhập thất bại (Logon Failures)**
Giao diện Threat Hunting hiển thị các sự kiện liên quan đến Rule ID `60122`, tương ứng với lỗi đăng nhập sai mật khẩu hoặc người dùng không tồn tại

- **Cảnh báo:** Hệ thống đã ghi nhận 783 lần thử đăng nhập thất bại trên Agent mang tên "PhongThu".
- **Nhận định:** Các sự kiện diễn ra liên tục với mật độ dày đặc, dấu hiệu đặc trưng của một cuộc tấn công dò mật khẩu (Brute Force).

### Giai đoạn 2: Điều tra và Phân tích (Investigation)

**3. Chi tiết kỹ thuật của sự kiện tấn công (Document Details)**
Bảng thông tin chi tiết (JSON/Table) về một bản tin cảnh báo cụ thể để xác định nguồn gốc cuộc tấn công

- **Địa chỉ IP nguồn (Attacker):** `192.168.12.136` từ máy tính có tên "kali"].
- **Địa chỉ IP đích (Victim):** `192.168.12.160` (máy win10-vm) với tài khoản mục tiêu là "PhongThu"
- **Mã sự kiện Windows:** `4625` (An account failed to log on)

### Giai đoạn 3: Phản ứng và Ngăn chặn (Mitigation)

**4. Nhật ký thực thi phản ứng tự động (Active Response Logs)**
Giao diện theo dõi các sự kiện phản ứng tự động của Wazuh,

- **Kích hoạt:** Rule `100002` (Level 10) xác nhận phát hiện Brute Force từ IP `192.168.12.136` và bắt đầu kích hoạt Active Response (Triggering AR)
- **Thực thi:** Rule `657` (Level 3) ghi nhận thực thi thành công lệnh `netsh.exe` để thêm IP kẻ tấn công vào danh sách chặn trên tường lửa Windows

**5. Kết quả chặn IP trên Tường lửa (Windows Defender Firewall)**
Giao diện cấu hình tường lửa Windows trên máy nạn nhân sau khi cơ chế tự động được kích hoạt,

- **Quy tắc tự động:** Một quy tắc chặn mang tên **"WAZUH ACTIVE RESPONSE BLOCKED IP"** đã được tạo ra
- **Hiệu quả:** Quy tắc ở trạng thái kích hoạt (Enabled: Yes) và thực hiện chặn hoàn toàn mọi kết nối từ địa chỉ IP của kẻ tấn công `192.168.12.136`

---

**Tác giả:** Nguyễn Tiến Trung
**Lĩnh vực:** Cybersecurity / SOC / SIEM
