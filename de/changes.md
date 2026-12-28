# Changelog - MII IG Modul Patho v2027.0.0

## Changelog

### 2027.0.0

* `feature` Base Observation (vererbt an Section Grouper und Finding): R5-Extension `Observation.bodyStructure` als Verweis auf BodyStructure (#271)
* `feature` DiagnosticReport.conclusionCode: Slices je Kodiersystem (ICD-10-GM, ICD-O-3, SNOMED CT)
* `changed` Composition.section:patho-diagnostic-report 1..* → 0..*; neue Invariante `mii-patho-comp-1`: Section Pathologie-Diagnostikbericht oder Diagnostische Schlussfolgerung ist Pflicht
* `changed` Composition.relatesTo.targetIdentifier als Must Support (z. B. Vorbefund aus Altsystem)
* `changed` Abhängigkeit ISiK 5.1.2 → 6.0.0 (Eltern von Composition, Bundle und Composition.author)
* `documentation` Finding: Link auf den HL7 IG Structured Data Capture versionsunabhängig
* `fix` Logical Model `mii-lm-patho-logical-model` leitet von `Element` ab statt von `Base`. `Base` gibt es erst ab FHIR R5; abhängige Module konnten für das Modell keinen Snapshot erzeugen.
* `documentation` Terminologien: Abschnitt Färbeergebnisse ergänzt (Finding mit Specimen-Referenz, IHC/ISH nach Modul Molekulares Tumorboard, Signalzählung bei ISH) (#273)
* `changed` Abhängigkeiten Meta und Basismodul auf 2027.0.0; Specimen erbt das Profil Bioprobe - Core jetzt aus dem Basismodul, die Abhängigkeit zum Modul Biobank entfällt
* `fix` Beispiele: SNOMED-CT-Displays auf die deutschen Bezeichnungen umgestellt (Gewebeblock-Probe, Gewebeschnitt, Immunhistologische Färbung, Neutral gepuffertes Formalin, Paraffinwachs)
* `changed` ValueSets: SNOMED-CT-Codes sind auf die deutsche Edition 2026-11-15 festgelegt (`http://snomed.info/sct/11000274103/version/20261115`), gemäß der [Terminology Version Policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) des Kerndatensatzes; Expansionen sind damit reproduzierbar. Profile und Instanzen verwenden weiterhin die System-URI ohne Version.
* `fix` Beispiele: Instanzen mit deutschen Bezeichnungen tragen `language = de`; ICD-O-3-Codings nennen die Revision 2019

### 2027.0.0-ballot.rc1

* `documentation` Verweise auf den [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html) als Referenzbeispiel ergänzt
* `documentation` Verweise auf originalText/narrativeLink aus der Section-Grouper-Beschreibung entfernt
* `documentation` Text "ein Grouper pro Präparat" aus allen Grouper-Profilseiten entfernt (#249)
* `documentation` Zusammenhang Untersuchungsauftrag/Probe/Fall ergänzt (#250)
* `documentation` Suchparameter auf Finding/Grouper angepasst (#248)
* `feature` DiagnosticReport.code: neues ValueSet MII_VS_Patho_Report_Code_LOINC, extensible Binding (#166)
* `documentation` Untersuchungsauftrag: requisition als Auftragsgruppe/Fall (#253)
* `documentation` Specimen: Referenzierungslogik der Proben ergänzt (#255)
* `documentation` Grouper: derivedFrom-Hinweis ergänzt (#257)
* `changed` Composition.event korrigiert (#258)
* `documentation` Szenarien: SDC-Passus präzisiert (#256)
* `documentation` Beschreibung Modul ergänzt: Gestaltungsentscheidungen, synoptisch strukturierte Berichte (#261)
* `documentation` Lebenszyklus-Tabellen auf aktualisierte Berichtsform-Matrix gebracht (#247)
* `feature` Specimen.collection.bodySite: R5-BodyStructure-Extension (mCode entfällt) inkl. Prostatektomie- und Mamma-Beispiel (#259)
* `feature` EU-Lab-Angleichung: DiagnosticReport↔Composition-Extensions und optionale Composition-Section-Slices (#262, #263)
* `changed` IG wird ab dieser Version mit dem HL7 IG Publisher erstellt (zuvor Simplifier)

### 2026.0.1

* Empfehlungen zum Lebenszyklus des Dokumentes "Pathologiebefund" auf der Seite Hierarchie- und Workflow-Aspekte aufgenommen

### 2026.0.0-ballot

* Grouperkardinalität auf ..1 beschnitten. Somit ist nur noch jeweils ein Grouper innerhalb eines Befundberichtes zu verwenden 
* Entsprechende Veränderung innerhalb der Grouperprofile und des DiagnosticReports
 
* Profil PathoBundle hinzugefügt
* VS MII_VS_Patho_Service_Request_Code umbenannt, um LOINC Codes erweitert und das Binding von preferred auf extensible geändert
* Composition.type und Composition.category - Eigene Slices auf SNOMED CT Codes umgestellt und passend umbenannt 
* MII_VS_Patho_Composition_Type_KDL für den KDL-Slice hinzugefügt
 
* Aktualisierung des IG 
* Bezeichnungen der Profilseiten im IG wurden angepasst
* neue Seite für Patho-Bundle
* neue Seite für Hierarchien
* Englische Übersetzung des IG
 
* Aktualisierung der Beispieldaten (u.a. Specimen)
* Zwei falsche Codes (substances) aus dem VS MII_VS_Patho_Container_Type_SNOMED_CT entfernt
* Update MII Dependencies
* Update externe Dependencies (z.B. ISiK)
* Specimen.identifier Slices (PLAC & FILL) hinzugefügt und .accessionIdentifier Kardinalität von 1.. auf 0.. geändert
* PathoFinding.value[x] um Range erweitert

