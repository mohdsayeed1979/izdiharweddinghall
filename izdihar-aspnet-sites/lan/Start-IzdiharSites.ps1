# Starts all three Izdihar sites on IIS Express, reachable from the whole network.
#   Site 1  Najdi Night   -> http://<this-PC-IP>:52341/
#   Site 2  Taif Rose     -> http://<this-PC-IP>:52342/
#   Site 3  Crystal Noir  -> http://<this-PC-IP>:52343/
# Run Setup-LanAccess.ps1 once (as admin) before the first start.

$ErrorActionPreference = "Stop"
$here     = Split-Path -Parent $MyInvocation.MyCommand.Path
$root     = Split-Path -Parent $here
$iis      = Join-Path $env:ProgramFiles "IIS Express\iisexpress.exe"
$template = Join-Path $env:ProgramFiles "IIS Express\config\templates\PersonalWebServer\applicationhost.config"
$config   = Join-Path $here "applicationhost.lan.config"

$sites = @(
    @{ Id = 1; Name = "Izdihar-Site1-NajdiNight";  Folder = "Site1-NajdiNight";  Port = 52341 },
    @{ Id = 2; Name = "Izdihar-Site2-TaifRose";    Folder = "Site2-TaifRose";    Port = 52342 },
    @{ Id = 3; Name = "Izdihar-Site3-CrystalNoir"; Folder = "Site3-CrystalNoir"; Port = 52343 }
)

if (-not (Test-Path $iis)) { throw "IIS Express not found at $iis. Install it with Visual Studio 2019." }

# Build an IIS Express config from the standard template, with our three sites in it.
$siteXml = ""
foreach ($s in $sites) {
    $path = Join-Path $root $s.Folder
    $siteXml += @"
            <site name="$($s.Name)" id="$($s.Id)" serverAutoStart="true">
                <application path="/" applicationPool="Clr4IntegratedAppPool">
                    <virtualDirectory path="/" physicalPath="$path" />
                </application>
                <bindings>
                    <binding protocol="http" bindingInformation="*:$($s.Port):" />
                </bindings>
            </site>

"@
}
$xml = Get-Content $template -Raw
$xml = [regex]::Replace($xml, '(?s)<sites>.*?<siteDefaults>', "<sites>`r`n$siteXml            <siteDefaults>")
[IO.File]::WriteAllText($config, $xml, (New-Object Text.UTF8Encoding($true)))

# Stop copies of these sites that are already running (from an earlier start).
Get-CimInstance Win32_Process -Filter "Name='iisexpress.exe'" |
    Where-Object { $_.CommandLine -like "*applicationhost.lan.config*" } |
    ForEach-Object { Stop-Process -Id $_.ProcessId -Force }

foreach ($s in $sites) {
    Start-Process -FilePath $iis -ArgumentList "/config:`"$config`"", "/site:$($s.Name)" -WindowStyle Minimized
}
Start-Sleep -Seconds 3

$ips = Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.IPAddress -notlike "127.*" -and $_.IPAddress -notlike "169.254.*" } |
    Select-Object -ExpandProperty IPAddress

Write-Host ""
Write-Host "Izdihar sites are running. Open these on any phone or PC on the same network:" -ForegroundColor Green
foreach ($s in $sites) {
    foreach ($ip in $ips) { Write-Host ("  {0,-26} http://{1}:{2}/" -f $s.Folder, $ip, $s.Port) }
}
Write-Host ""
Write-Host "On this PC you can also use http://localhost:52341/ (and 52342, 52343)."
Write-Host "To stop them, run 3-Stop-Sites.cmd (or close the three minimized IIS Express windows)."
