<#
.SYNOPSIS
    Standard-Wrapper-Skript fuer stille Win32-App-Installationen via Microsoft Intune.
.DESCRIPTION
    Installiert eine MSI-Anwendung im Hintergrund (Silent Mode) und schreibt ein
    sauberes Installationsprotokoll in das Intune-Management-Extension-Logverzeichnis.
	AUTHOR
    Nermin Kamber
#>

param(
    [Parameter(Mandatory = $false)]
    [ValidateSet("Install", "Uninstall")]
    [string]$Mode = "Install"
)

$AppName = "7Zip-x64"
$InstallerFile = "$PSScriptRoot\7z-x64.msi"
$LogDir = "$env:ProgramData\Microsoft\IntuneManagementExtension\Logs"

if (-not (Test-Path $LogDir)) {
    New-Item -Path $LogDir -ItemType Directory -Force | Out-Null
}

$LogFile = "$LogDir\$AppName-$Mode.log"

if ($Mode -eq "Install") {
    Write-Output "Starte Installation von $AppName..."
    if (Test-Path $InstallerFile) {
        Start-Process -FilePath "msiexec.exe" -ArgumentList "/i `"$InstallerFile`" /qn /norestart /L*v `"$LogFile`"" -Wait -NoNewWindow
    } else {
        Write-Warning "Installationsdatei $InstallerFile nicht gefunden."
        exit 1
    }
}
elseif ($Mode -eq "Uninstall") {
    Write-Output "Starte Deinstallation von $AppName..."
    if (Test-Path $InstallerFile) {
        Start-Process -FilePath "msiexec.exe" -ArgumentList "/x `"$InstallerFile`" /qn /norestart /L*v `"$LogFile`"" -Wait -NoNewWindow
    } else {
        Write-Warning "Installationsdatei $InstallerFile nicht gefunden."
        exit 1
    }
}
