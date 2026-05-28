# Script de verificación básica de hardening

Write-Host "=== Validaciones básicas de Windows Server 2019 ==="

Write-Host "\n[1] Estado del Firewall"
Get-NetFirewallProfile | Select-Object Name, Enabled, DefaultInboundAction, DefaultOutboundAction

Write-Host "\n[2] Miembros de Administrators"
Get-LocalGroupMember -Group "Administrators"

Write-Host "\n[3] Estado de Microsoft Defender"
Get-MpComputerStatus | Select-Object AMServiceEnabled, AntivirusEnabled, RealTimeProtectionEnabled, IoavProtectionEnabled, AntispywareEnabled

Write-Host "\n[4] Servicios automáticos"
Get-Service | Where-Object StartType -eq 'Automatic' | Select-Object Name, DisplayName, Status

Write-Host "\n[5] Reglas de Firewall habilitadas"
Get-NetFirewallRule | Where-Object Enabled -eq 'True' | Select-Object DisplayName, Direction, Action, Profile
