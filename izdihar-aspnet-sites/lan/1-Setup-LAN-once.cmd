@echo off
rem One-time: reserves the network URLs and opens the firewall ports.
rem Windows will ask for admin permission - click Yes.
set "IZD=%~dp0Setup-LanAccess.ps1"
%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe -NoProfile -Command "Start-Process powershell -Verb RunAs -ArgumentList @('-NoProfile','-ExecutionPolicy','Bypass','-NoExit','-File',('\"'+$env:IZD+'\"'))"
