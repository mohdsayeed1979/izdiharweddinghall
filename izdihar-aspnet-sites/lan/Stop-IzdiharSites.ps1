# Stops the three Izdihar sites started by Start-IzdiharSites.ps1.
$procs = Get-CimInstance Win32_Process -Filter "Name='iisexpress.exe'" |
    Where-Object { $_.CommandLine -like "*applicationhost.lan.config*" }
$procs | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }
Write-Host "Stopped $(@($procs).Count) IIS Express process(es)."
