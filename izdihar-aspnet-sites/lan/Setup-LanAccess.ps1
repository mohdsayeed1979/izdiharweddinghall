# One-time setup so other devices on the network can open the three Izdihar sites.
# Must run as Administrator (double-click "1-Setup-LAN-once.cmd", it asks for admin).
#  - Reserves the URLs http://*:52341/ .. http://*:52343/ for normal (non-admin) users,
#    so IIS Express can listen on the network without running as admin.
#  - Opens those three TCP ports in Windows Firewall (Domain and Private networks only).

$ports = 52341, 52342, 52343

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "Please run this as Administrator." -ForegroundColor Red
    exit 1
}

# Well-known SID S-1-1-0 = Everyone (works on Arabic/English/any Windows language)
$everyone = (New-Object System.Security.Principal.SecurityIdentifier("S-1-1-0")).Translate([System.Security.Principal.NTAccount]).Value

foreach ($p in $ports) {
    $url = "http://*:$p/"
    $existing = netsh http show urlacl url=$url | Select-String "Reserved URL"
    if ($existing) {
        Write-Host "URL already reserved: $url"
    } else {
        netsh http add urlacl url=$url user="$everyone" | Out-Null
        Write-Host "Reserved $url" -ForegroundColor Green
    }
}

$ruleName = "Izdihar Sites (IIS Express 52341-52343)"
Get-NetFirewallRule -DisplayName $ruleName -ErrorAction SilentlyContinue | Remove-NetFirewallRule
New-NetFirewallRule -DisplayName $ruleName -Direction Inbound -Action Allow -Protocol TCP `
    -LocalPort ($ports -join ",") -Profile Domain,Private | Out-Null
Write-Host "Firewall opened for TCP $($ports -join ', ') (Domain + Private networks)" -ForegroundColor Green

Write-Host ""
Write-Host "Done. Now start the sites with 2-Start-Sites.cmd"
