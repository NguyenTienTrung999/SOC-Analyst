# Script kiểm tra xem Wazuh đã chặn IP thành công chưa
Write-Host "--- Kiểm tra danh sách chặn của Windows Firewall ---" -ForegroundColor Cyan
Get-NetFirewallRule -DisplayName "*Wazuh*" | Select-Object DisplayName, Enabled, Action

Write-Host "`n--- Chi tiết địa chỉ IP bị chặn ---" -ForegroundColor Yellow
Get-NetFirewallRule -DisplayName "*Wazuh*" | Get-NetFirewallAddressFilter | Select-Object RemoteAddress