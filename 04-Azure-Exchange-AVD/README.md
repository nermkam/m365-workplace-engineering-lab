# 04 - Exchange Online, Hybrid Identity & Azure Virtual Desktop (AVD)

Dieses Modul behandelt den sicheren Betrieb von **Exchange Online**, hybriden **Active Directory / Entra ID Connect**-Umgebungen sowie die Grundlagen von **Azure Virtual Desktop (AVD)**.

## 1. Exchange Online & Mailflow-Security (`Test-MailSecurityDNS.ps1`)

Ein häufiges Thema im M365-Support und bei Tenant-Migrationen ist die korrekte DNS-Konfiguration zur Verhinderung von Spoofing und Spam:
- **MX-Record:** Leitet eingehende E-Mails an Exchange Online Protection (`*.mail.protection.outlook.com`).
- **SPF (`v=spf1`):** Definiert autorisierte Absender-Server (z. B. `include:https://outlook.com -all`).
- **DKIM:** Kryptografische Signatur ausgehender E-Mails über zwei CNAME-Records (`selector1._domainkey` und `selector2._domainkey`).
- **DMARC (`_dmarc`):** Legt fest, wie Empfängerserver bei fehlgeschlagener SPF/DKIM-Prüfung verfahren (`p=none`, `p=quarantine`, `p=reject`).

**Testausführung:**
```powershell
.\Test-MailSecurityDNS.ps1 -Domain "admin.ch"
```

## 2. Hybrid Identity (Windows Server AD + Entra ID Connect)

Typische Architektur in Schweizer KMU und Verwaltungen:
- Lokaler **Windows Server Domain Controller (AD DS)** als führende Benutzerquelle.
- Synchronisation der Benutzer, Gruppen und Passwort-Hashes (*Password Hash Sync*) über **Microsoft Entra Connect** in die Cloud.
- Pflege von ProxyAddresses (`SMTP:vorname.nachname@domain.ch`) im lokalen AD für Exchange Online.

## 3. Azure Virtual Desktop (AVD) – Betriebsübersicht

Kernkomponenten für virtuelle Cloud-Arbeitsplätze in Microsoft Azure:
- **Host Pool & Session Hosts:** Mehrere Windows-10/11-Multi-Session-VMs, auf denen sich Benutzer anmelden.
- **FSLogix Profile Container:** Auslagerung der Benutzerprofile (inkl. Outlook-Cache/OneDrive) auf einen **Azure Files Storage Account**, damit bei jeder Anmeldung auf beliebigen Session Hosts alle Daten sofort verfügbar sind.
- **Zuweisung über Entra-ID-Gruppen:** Steuerung, welche Benutzergruppe Zugriff auf welche Desktop- oder RemoteApp-Anwendungsgruppe erhält.
