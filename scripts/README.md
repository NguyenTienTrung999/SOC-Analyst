# 📜 Automation & Simulation Scripts

Thư mục này chứa các kịch bản (scripts) được sử dụng để tự động hóa quá trình tấn công mô phỏng và kiểm tra phản ứng của hệ thống.

## 📁 Danh sách Scripts

1. **`brute_force_attack.sh`**:
   - **Mục tiêu**: Tự động hóa công cụ Hydra để thực hiện Brute Force vào giao thức RDP.
   - **Môi trường**: Chạy trên Kali Linux.

2. **`verify_block.ps1`**:
   - **Mục tiêu**: Sử dụng PowerShell để truy vấn nhanh các quy tắc chặn của Windows Firewall do Wazuh tạo ra.
   - **Môi trường**: Chạy trên Windows 10 (Victim).

3. **`cleanup_lab.sh`**:
   - **Mục tiêu**: Xóa bỏ dữ liệu log cũ và reset trạng thái của Wazuh Manager, giúp quá trình thử nghiệm diễn ra nhất quán.
   - **Môi trường**: Chạy trên Wazuh Manager (Ubuntu).

## 🛠️ Cách sử dụng

Mọi script đều cần được cấp quyền thực thi trước khi dùng:

- Linux: `chmod +x <tên_script>.sh`
- Windows: Chạy PowerShell với quyền Administrator.

---

## 🚀 Hướng dẫn thực thi (Execution Guide)

### 1. Mô phỏng tấn công Brute Force

**Môi trường:** Kali Linux (Attacker)  
**Script:** `brute_force_attack.sh`

Kịch bản này sử dụng công cụ Hydra để thực hiện tấn công dò tìm mật khẩu vào dịch vụ RDP của máy mục tiêu.

- **Cấp quyền thực thi:**
  ```bash
  chmod +x brute_force_attack.sh
  ```
- **Cách chạy:**
  ```bash
  ./brute_force_attack.sh <IP_WINDOWS_VICTIM> <USERNAME>
  ```
  _Ví dụ: `./brute_force_attack.sh 192.168.12.160 PhongThu`_

---

### 2. Kiểm tra quy tắc Firewall

**Môi trường:** Windows 10 (Victim)  
**Script:** `verify_block.ps1`

Kịch bản PowerShell này giúp truy vấn nhanh các quy tắc chặn IP do Wazuh Active Response tạo ra trên Windows Defender Firewall.

- **Yêu cầu:** Chạy PowerShell với quyền **Administrator**.
- **Cho phép chạy script (nếu bị chặn):**
  ```powershell
  Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
  ```
- **Cách chạy:**
  ```powershell
  .\verify_block.ps1
  ```

---

### 3. Dọn dẹp hệ thống Lab

**Môi trường:** Ubuntu Server (Wazuh Manager)  
**Script:** `cleanup_lab.sh`

Sử dụng script này sau mỗi lần thử nghiệm để xóa các cảnh báo cũ và khởi động lại dịch vụ, giúp dữ liệu trên Dashboard luôn mới.

- **Cấp quyền thực thi:**
  ```bash
  chmod +x cleanup_lab.sh
  ```
- **Cách chạy:**
  ```bash
  sudo ./cleanup_lab.sh
  ```

---

## 📁 Chi tiết các tệp tin

| Tên tệp                 | Ngôn ngữ   | Chức năng                                                          |
| :---------------------- | :--------- | :----------------------------------------------------------------- |
| `brute_force_attack.sh` | Bash       | Thực hiện tấn công Hydra RDP theo tham số IP và User.              |
| `verify_block.ps1`      | PowerShell | Liệt kê các Rule Firewall có tên "Wazuh" và IP bị chặn.            |
| `cleanup_lab.sh`        | Bash       | Dừng Wazuh, xóa file `alerts.json`, `alerts.log` và khởi động lại. |

---

## ⚠️ Lưu ý quan trọng

- Chỉ sử dụng các script này trong môi trường Lab ảo hóa đã được cấp phép.
- Đảm bảo các file mật khẩu (wordlists) cần thiết nằm cùng thư mục với script tấn công.
- Luôn kiểm tra địa chỉ IP của các máy ảo trước khi thực thi để tránh tác động sai mục tiêu.
