# 03 - Windows Autopilot & Entra ID Security Baseline

Dieses Modul dokumentiert das Zero-Touch-Deployment von Windows-10/11-Endgeräten via **Windows Autopilot** sowie grundlegende **Conditional-Access-Sicherheitsrichtlinien** in Microsoft Entra ID.

## 1. Windows Autopilot Hardware-Hash Export

Mit `Get-AutopilotHardwareHash.ps1` wird die eindeutige Hardware-ID eines Geräts (z. B. während der OOBE-Ersteinrichtung über `Shift + F10`) ausgelesen und als CSV-Datei exportiert.

### Deployment-Ablauf in Intune
1. **Hash-Erfassung:** Skript auf dem Zielgerät (oder der Test-VM) ausführen -> erzeugt `C:\HWID\AutopilotHWID-<Computername>.csv`.
2. **Geräte-Import:** Im Microsoft Intune Admin Center unter *Geräte -> Registrierung -> Windows-Autopilot-Bereitstellungsprogramm -> Geräte* die CSV-Datei hochladen.
3. **Profilzuweisung:** Ein Autopilot-Bereitstellungsprofil (Benutzergesteuert / User-Driven, Azure AD Join, Standardbenutzerrechte) zuweisen.
4. **Enrollment Status Page (ESP):** Sicherstellen, dass Pflicht-Apps (z. B. M365 Apps, Company Portal) installiert sind, bevor der Benutzer auf den Desktop gelangt.

## 2. Entra ID Conditional Access Baseline (Zero Trust)

Empfohlene Mindest-Richtlinien für KMU-Umgebungen:
- **CA01 - MFA für Administratoren erzwingen:** Alle privilegierten Rollen (Global Admin, Intune Admin, Exchange Admin) benötigen zwingend Phishing-resistente MFA.
- **CA02 - MFA für alle Benutzer:** Multi-Faktor-Authentifizierung für alle Cloud-Apps aktivieren.
- **CA03 - Legacy Authentication blockieren:** Unsichere ältere Protokolle (POP3, IMAP, SMTP Auth ohne Modern Auth) konsequent sperren.
- **CA04 - Geoblocking:** Anmeldungen ausserhalb definierter Länder (z. B. Schweiz / DACH) blockieren, sofern keine Reisefreigabe besteht.
