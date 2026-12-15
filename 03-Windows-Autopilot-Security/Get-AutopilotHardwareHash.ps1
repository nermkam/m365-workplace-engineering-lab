<#
.SYNOPSIS
    Liest den Windows Autopilot Hardware-Hash (Device Hash) eines Clients aus und speichert ihn als CSV.
.DESCRIPTION
    Erstellt ein Export-Verzeichnis unter C:\HWID, installiert bei Bedarf das offizielle Microsoft-Skript
    Get-WindowsAutopilotInfo und exportiert Seriennummer sowie Hardware-Hash fuer den Intune-Import.
.AUTHOR
    Nermin Kamber
#>

$OutputFolder = "C:\HWID"
$OutputFile = "$OutputFolder\AutopilotHWID-$env:COMPUTERNAME.csv"

# 1. Zielordner anlegen, falls nicht vorhanden
if (-not (Test-Path -Path $OutputFolder)) {
    New-Item -Path $OutputFolder -ItemType Directory -Force | Out-Null
    Write-Output "Ordner $OutputFolder wurde erstellt."
}

# 2. ExecutionPolicy fuer die aktuelle Sitzung erlauben & NuGet/Skript pruefen
Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned -Force

Write-Output "Pruefe und installiere Get-WindowsAutopilotInfo aus der PowerShell Gallery..."
Install-Script -Name Get-WindowsAutopilotInfo -Force -ErrorAction Stop

# 3. Hardware-Hash auslesen und als CSV exportieren
Write-Output "Lese Hardware-Hash aus und speichere nach $OutputFile..."
Get-WindowsAutopilotInfo -OutputFile $OutputFile

Write-Host "Fertig! Die CSV-Datei liegt unter: $OutputFile" -ForegroundColor Green