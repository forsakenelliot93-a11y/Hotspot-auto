
Write-Host "=== Hotspot Auto ON ==="
Write-Host ""

$os = Get-CimInstance Win32_OperatingSystem

Write-Host "Windows: $($os.Caption)"
Write-Host "Version: $($os.Version)"
Write-Host "Build: $($os.BuildNumber)"

Write-Host ""
Write-Host "Wi-Fi adapter:"
Get-NetAdapter | Where-Object {
    $_.InterfaceDescription -match "Wi-Fi|Wireless|802.11"
} | Format-Table Name, Status, InterfaceDescription -AutoSize

Write-Host ""
Read-Host "確認できました。Enterで終了"
