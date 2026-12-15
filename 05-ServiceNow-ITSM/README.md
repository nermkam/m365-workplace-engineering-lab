# 05 - ServiceNow ITSM & Workflow-Konfiguration

Dieses Modul dokumentiert typische Administrations- und Konfigurationsaufgaben in **ServiceNow** (Personal Developer Instance / PDI) auf Basis strukturierter ITSM-Prozesse (Incident, Service Request, Change Management).

## 1. Service Catalog & Automatisierter Onboarding-Workflow (Flow Designer)

Anwendungsfall: Ein Teamleiter bestellt über das ServiceNow-Self-Service-Portal einen neuen Arbeitsplatz für einen eintretenden Mitarbeitenden (*Catalog Item: Neuer Mitarbeiter Arbeitsplatz*).

### Prozess-Ablauf im ServiceNow Flow Designer
1. **Trigger:** Einreichen des Service-Katalog-Formulars (`sc_req_item`) mit Pflichtfeldern (Vorname, Nachname, Eintrittsdatum, Abteilung, benötigte M365-Lizenz, Hardware-Typ).
2. **Genehmigung (Approval):** Automatische Genehmigungsanfrage (*Ask for Approval*) an den zuständigen Vorgesetzten (`Requested for.Manager`).
3. **Parallele Aufgaben-Erstellung (Catalog Tasks):** Nach erfolgter Freigabe erzeugt der Flow automatisch zwei getrennte Tasks:
   - **Task 1 (IT Identity / M365 Ops):** Benutzerkonto im Active Directory / Entra ID anlegen, M365-Lizenz zuweisen und Abteilungs-Gruppen berechtigen.
   - **Task 2 (Workplace / Hardware):** Laptop für Windows Autopilot zuweisen und Versand/Bereitstellung dokumentieren.
4. **Abschluss:** Sobald beide Tasks auf *Closed Complete* stehen, wird das Request Item automatisch geschlossen und der Besteller per E-Mail benachrichtigt.

## 2. Rollen, Berechtigungen (ACLs) & Knowledge Management

- **Rollen-Konzept:** Saubere Trennung zwischen Endanwendern (`snc_internal`), Service-Desk-Agenten (`itil`), Katalog-Administratoren (`catalog_admin`) und System-Administratoren (`admin`).
- **Incident Priorisierung (Impact x Urgency):** Automatisierte Berechnung der Priorität (P1 Kritisch bis P4 Niedrig) inklusive SLA-Timer (*Response SLA* & *Resolution SLA*).
- **Knowledge Base (KB):** Verknüpfung wiederkehrender Störungen mit geprüften Lösungsartikeln zur Erhöhung der First-Contact-Resolution-Rate (FCR).
