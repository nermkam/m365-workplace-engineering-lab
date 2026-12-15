<#
.SYNOPSIS
    Erstellt einen schnellen System-Health-Bericht fuer Windows 10/11 Clients.
.DESCRIPTION
    Prueft OS-Version, Uptime, Arbeitsspeicher, freien Speicherplatz auf Laufwerk C:
    sowie den Status wichtiger System- und Endpoint-Dienste (Windows Update, Defender, Intune).
.AUTHOR
    Nermin Kamber (Informatiker EFZ / ITIL 4)
#>

$ComputerName = $env:COMPUTERNAME
$Date = Get-Date -Format "yyyy-MM-dd HH:mm"

# 1. Betriebssystem & Uptime auslesen
$OS = Get-CimInstance Win32_OperatingSystem
$LastBoot = $OS.LastBootUpTime
$UptimeDays = [math]::Round(((Get-Date) - $LastBoot).TotalDays, 1)

# 2. Arbeitsspeicher (RAM) berechnen
$TotalRAM_GB = [math]::Round($OS.TotalVisibleMemorySize / 1MB, 2)
$FreeRAM_GB = [math]::Round($OS.FreePhysicalMemory / 1MB, 2)
$UsedRAM_Percent = [math]::Round((($TotalRAM_GB - $FreeRAM_GB) / $TotalRAM_GB) * 100, 1)

# 3. Festplattenspeicher (Laufwerk C:) pruefen
$DiskC = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"
$FreeSpace_GB = [math]::Round($DiskC.FreeSpace / 1GB, 2)
$TotalSpace_GB = [math]::Round($DiskC.Size / 1GB, 2)

# 4. Wichtige Endpoint-Dienste pruefen
$ServicesToCheck = @("wuauserv", "WinDefend", "IntuneManagementExtension", "BITS")
$ServiceStatus = foreach ($SvcName in $ServicesToCheck) {
    $Service = Get-Service -Name $SvcName -ErrorAction SilentlyContinue
    if ($Service) {
        [PSCustomObject]@{
            Dienst = $Service.DisplayName
            Name   = $Service.Name
            Status = $Service.Status
        }
    } else {
        [PSCustomObject]@{
            Dienst = "Nicht installiert"
            Name   = $SvcName
            Status = "NotFound"
        }
    }
}

# 5. Ergebnis im Terminal ausgeben
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " CLIENT HEALTH REPORT - $ComputerName ($Date)" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Betriebssystem : $($OS.Caption) (Build $($OS.BuildNumber))"
Write-Host "Letzter Reboot : $LastBoot ($UptimeDays Tage Uptime)"
Write-Host "RAM Auslastung : $UsedRAM_Percent % ($FreeRAM_GB GB von $TotalRAM_GB GB frei)"
Write-Host "Speicher C:    : $FreeSpace_GB GB frei von $TotalSpace_GB GB"
Write-Host "`nStatus der Endpoint-Dienste:" -ForegroundColor Yellow
$ServiceStatus | Format-Table -AutoSize