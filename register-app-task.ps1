$action = New-ScheduledTaskAction -Execute "powershell.exe" -Argument '-WindowStyle Hidden -ExecutionPolicy Bypass -File "D:\VScodefiles\XYZW\xyzw_web_helper\start-server.ps1"'
$trigger = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$trigger.Delay = "PT20S"
$settings = New-ScheduledTaskSettingsSet `
    -AllowStartIfOnBatteries `
    -DontStopIfGoingOnBatteries `
    -RestartCount 5 `
    -RestartInterval (New-TimeSpan -Minutes 1) `
    -StartWhenAvailable `
    -ExecutionTimeLimit ([TimeSpan]::Zero)
Register-ScheduledTask -TaskName "XYZW App Server" -Action $action -Trigger $trigger -Settings $settings -Description "XYZW game manager, production build served on port 3000" -Force | Out-Null
Write-Host "Registered: XYZW App Server (production build, port 3000)"
