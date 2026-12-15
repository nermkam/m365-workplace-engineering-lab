# 02 - Intune Win32 App Packaging

In diesem Bereich dokumentiere ich die Paketierung und Verteilung von Standard-Software über **Microsoft Intune** (Win32 App Management).

## Enthaltene Dateien

- `Install-AppTemplate.ps1`: Wiederverwendbares PowerShell-Wrapper-Skript für stille Installationen und Deinstallationen (`/qn /norestart`) inklusive Logging direkt in den offiziellen Intune-Log-Ordner (`C:\ProgramData\Microsoft\IntuneManagementExtension\Logs`).

## Paketierungs-Workflow (`.intunewin`)

1. **Vorbereitung:** Installationsdatei (`.msi` oder `.exe`) zusammen mit dem Wrapper-Skript in einen Quellordner legen.
2. **Paketierung:** Mit dem *Microsoft Win32 Content Prep Tool* (`IntuneWinAppUtil.exe`) das `.intunewin`-Paket generieren.
3. **Intune-Konfiguration:**
   - **Installationsbefehl:** `powershell.exe -ExecutionPolicy Bypass -File .\Install-AppTemplate.ps1 -Mode Install`
   - **Deinstallationsbefehl:** `powershell.exe -ExecutionPolicy Bypass -File .\Install-AppTemplate.ps1 -Mode Uninstall`
   - **Installationsverhalten:** System
   - **Detection Rule (Erkennungsregel):** Prüfung über MSI-Produktcode oder Dateipfad (z. B. `C:\Program Files\7-Zip\7z.exe`).
