Stop-ScheduledTask -TaskName "XYZW App Server" -ErrorAction SilentlyContinue
Stop-ScheduledTask -TaskName "XYZW Dev Server" -ErrorAction SilentlyContinue
Start-Sleep -Seconds 2

# 按端口精确杀（dev 进程命令行是相对路径，靠命令行匹配会漏）
Get-NetTCPConnection -LocalPort 3000 -State Listen -ErrorAction SilentlyContinue |
    ForEach-Object { Stop-Process -Id $_.OwningProcess -Force -ErrorAction SilentlyContinue }
Start-Sleep -Seconds 2

Start-ScheduledTask -TaskName "XYZW App Server"
Write-Host "XYZW app server restarted on port 3000."
