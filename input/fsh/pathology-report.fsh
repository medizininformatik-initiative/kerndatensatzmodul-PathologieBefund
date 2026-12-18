// -------------------------
// DiagnosticReport
// -------------------------
Profile: MII_PR_Patho_Report
Parent: DiagnosticReport
Id: mii-pr-patho-report
Title: "MII PR Patho Report"
Description: """
Das Profil **MII PR Patho Report** der Ressource [DiagnosticReport](http://hl7.org/fhir/R4/diagnosticreport.html) bildet den kompletten Befundbericht ab, ohne Dokumenteigenschaften zu besitzen (siehe **MII-PR-Patho-Composition**). 

Es stellt hochstrukturierte Untersuchungsergebnisse einschließlich menschenlesbarer Texte (Narrative) dar, die zu „Panels“ von Einzeluntersuchungen gehören. Es sammelt und organisiert PathologyFindings für auch komplexe Einzelergebnisse und kann weitere Informationen zum Untersuchungspanel, z.B. auch klinische Informationen und Probeninformationen referenzieren. Ein vollständiger formatierter Befundtext sollte Teil des **MII PR Patho Report** sein. Ein vollständiges Beispiel eines Pathologiebefundberichts mit Narrativen findet sich im [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html).
 
Die wichtigsten Besonderheiten des **MII PR Patho Report** sind: 
- die Möglichkeit, zusätzlichen klinischen Kontext, z.B. eine Mischung von Ergebnissen aus Einzelbeobachtungen, Bildern, Texten und formatisierten Darstellungen einzubinden, 
- die Möglichkeit, Informationen zu mehreren Proben (hier die klinischerseits eingesandten Proben) zu einzubinden,
- und die Möglichkeit, eine zusammenfassende Bewertung, die Conclusion, sowie einen oder mehrere Conclusion.codes abzubilden, die nicht identisch mit  PathologyFindings sind.  

Für `conclusionCode` sind Slices je Kodiersystem vorgesehen: ICD-10-GM, ICD-O-3 (Morphologie bzw. Topographie) und SNOMED CT. Jeder `conclusionCode` trägt Codings genau eines Systems; unterschiedliche Kodierungen derselben Schlussfolgerung stehen in getrennten Wiederholungen, da sie nicht zwingend dasselbe Konzept bezeichnen.
 
Das **MII PR Patho Report** bildet als Entry in der Section "patho-diagnostic-report" des Profils [MII PR Patho Composition](StructureDefinition-mii-pr-patho-composition.html) den Kern eines persistenten Dokuments "Pathologiebefundbericht".

---

In untenstehender Tabelle sind Elemente mit * markiert, die im Profil MII PR Patho Composition dupliziert werden.
"""
* insert PR_CS_VS_Version
* insert CRMIProfile
* insert Publisher
* insert Translation(^title, de-DE, MII PR Patho Bericht)
* insert Translation(^title, en-US, MII PR Patho Report)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #en-US
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueString = """
The **MII PR Patho Report** profile of the [DiagnosticReport](http://hl7.org/fhir/R4/diagnosticreport.html) resource represents the complete report without possessing document properties (see **MII-PR-Patho-Composition**).

It represents highly structured examination results including human-readable texts (narratives) that belong to "panels" of individual examinations. It collects and organizes PathologyFindings for even complex individual results and can reference further information on the examination panel, e.g. also clinical information and specimen information. A complete formatted report text should be part of the **MII PR Patho Report**. A complete example of a pathology report with narratives can be found in the [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html).

The most important features of the **MII PR Patho Report** are:
- the ability to incorporate additional clinical context, e.g. a mixture of results from individual observations, images, texts and formatted representations,
- the ability to incorporate information on multiple specimens (here the specimens submitted by the clinical side),
- and the ability to represent a summarizing assessment, the conclusion, as well as one or more conclusion.codes that are not identical to PathologyFindings.

Slices per code system are defined for `conclusionCode`: ICD-10-GM, ICD-O-3 (morphology or topography) and SNOMED CT. Each `conclusionCode` carries codings of exactly one system; different codings of the same conclusion are placed in separate repetitions, as they do not necessarily denote the same concept.

As an entry in the "patho-diagnostic-report" section of the [MII PR Patho Composition](StructureDefinition-mii-pr-patho-composition.html) profile, the **MII PR Patho Report** forms the core of a persistent document "pathology report".

---

In the table below, elements are marked with * that are duplicated in the MII PR Patho Composition profile.
"""
// ID
* id MS
* meta
  * lastUpdated MS
  * profile MS
* text MS
// Extension for parent report
* extension contains $fhir-workflow-related-artifact named related-report 0..* MS
* insert Label(extension[related-report], Verwandter Bericht, Verweis auf Vorbefunde)
* insert Translation(extension[related-report] ^short, de-DE, Verwandter Bericht)
* insert Translation(extension[related-report] ^short, en-US, Related report)
* insert Translation(extension[related-report] ^definition, de-DE, Verweis auf Vorbefunde)
* insert Translation(extension[related-report] ^definition, en-US, Reference to related reports)
// Der von workflow-relatedArtifact geerbte Kommentar verlinkt auf
// StructureDefinition-workflow-supportingInfo.html - diese Seite gibt es in
// diesem IG nicht, der Publisher meldet vier Broken Links (DE+EN, je zwei
// Tabellenzeilen). Ein eigener, hier zutreffender Kommentar ersetzt ihn.
* extension[related-report] ^comment = "Verweist auf fachlich zusammenhaengende Vorbefunde desselben oder eines frueheren Falls. Unterstuetzende klinische Informationen zum Auftrag stehen dagegen im MII PR Patho Service Request unter .supportingInfo."
* insert Translation(extension[related-report] ^comment, de-DE, [[Verweist auf fachlich zusammenhaengende Vorbefunde desselben oder eines frueheren Falls. Unterstuetzende klinische Informationen zum Auftrag stehen dagegen im MII PR Patho Service Request unter .supportingInfo.]])
* insert Translation(extension[related-report] ^comment, en-US, [[References previous reports that are related in content, from the same or an earlier case. Supporting clinical information on the request is instead found in the MII PR Patho Service Request under .supportingInfo.]])
// R5-Cross-Version-Extension: Verweis auf die zugehoerige Composition (Angleichung an HL7 EU Lab Report).
// Optional (kein Breaking Change); ermoeglicht, den Bericht dokumentenzentrisch ueber die Composition zu rendern.
* extension contains $r5-diagnosticreport-composition named composition 0..1 MS
* insert Label(extension[composition], Composition, Verweis auf die zugehoerige Composition)
* insert Translation(extension[composition] ^short, de-DE, Composition)
* insert Translation(extension[composition] ^short, en-US, Composition)
* insert Translation(extension[composition] ^definition, de-DE, Verweis auf die zugehoerige Composition)
* insert Translation(extension[composition] ^definition, en-US, Reference to the associated Composition)
// Identifikator
* identifier 1.. MS
  * ^slicing.discriminator.type = #pattern
  * ^slicing.discriminator.path = "$this.type"
  * ^slicing.rules = #open
* identifier contains Set-ID 1..1 MS
* identifier[Set-ID] 
  * type 1.. MS
  * type = $v2-0203#ACSN "Accession ID"
  * value 1.. MS
  * system 1.. MS
* insert Label(identifier[Set-ID], Set-ID, Befundnummer oder Eingangsnummer des Befundes)
* insert Translation(identifier[Set-ID] ^short, de-DE, Set-ID)
* insert Translation(identifier[Set-ID] ^short, en-US, Set-ID)
* insert Translation(identifier[Set-ID] ^definition, de-DE, Befundnummer oder Eingangsnummer des Befundes)
* insert Translation(identifier[Set-ID] ^definition, en-US, Accession number of the report)
// Referenz zum Untersuchungsauftrag
* basedOn 1.. MS
* insert Label(basedOn, Untersuchungsauftrag, Verweis auf den zugehörigen Untersuchungsauftrag)
* insert Translation(basedOn ^short, de-DE, Untersuchungsauftrag)
* insert Translation(basedOn ^short, en-US, Request)
* insert Translation(basedOn ^definition, de-DE, Verweis auf den zugehörigen Untersuchungsauftrag)
* insert Translation(basedOn ^definition, en-US, Reference to the respective examination request)
* basedOn only Reference(mii-pr-patho-service-request)
* basedOn ^short = "Reference to respective MII_PR_Patho_Service_Request"
// Status
* status MS
* insert Label(status, Status, Status des Befundes)
* insert Translation(status ^short, de-DE, Status)
* insert Translation(status ^short, en-US, Status)
* insert Translation(status ^definition, de-DE, Status des Befundes)
* insert Translation(status ^definition, en-US, Status of the report)
* category MS
* insert Label(category, Kategorie, Kategorisierung des Befundes)
* insert Translation(category ^short, de-DE, Kategorie)
* insert Translation(category ^short, en-US, Category)
* insert Translation(category ^definition, de-DE, Kategorisierung des Befundes)
* insert Translation(category ^definition, en-US, Categorization of the report) 
* category from mii-vs-patho-report-category-hl7 (extensible)
// Code
* code MS
* insert Label(code, Code, Code des Pathologie-Befundes)
* insert Translation(code ^short, de-DE, Code)
* insert Translation(code ^short, en-US, Code)
* insert Translation(code ^definition, de-DE, Code des Pathologie-Befundes)
* insert Translation(code ^definition, en-US, Code of the pathology report)
* code ^short = "Pathology report code"
  * coding ^slicing.discriminator.type = #value
  * coding ^slicing.discriminator.path = "system"
  * coding ^slicing.rules = #open
  * coding contains pathology-report 1..1 MS
  * insert Label(coding[pathology-report], Pathologie-Befund Code, Spezifischer Code für Pathologie-Befunde)
  * insert Translation(coding[pathology-report] ^short, de-DE, Pathologie-Befund Code)
  * insert Translation(coding[pathology-report] ^short, en-US, Pathology report code)
  * insert Translation(coding[pathology-report] ^definition, de-DE, Spezifischer Code für Pathologie-Befunde)
  * insert Translation(coding[pathology-report] ^definition, en-US, Specific code for pathology report)
  * coding[pathology-report] from mii-vs-patho-report-code-loinc (extensible)
    * system 1.. MS
    * system = $LOINC (exactly)
    * code 1.. MS
// Referenz zu Patient:in
* subject 1.. MS
* insert Label(subject, Patient, Verweis auf den Patienten)
* insert Translation(subject ^short, de-DE, Patient)
* insert Translation(subject ^short, en-US, Subject)
* insert Translation(subject ^definition, de-DE, Verweis auf den Patienten)
* insert Translation(subject ^definition, en-US, Reference to the patient)
* subject only Reference(Patient)
// Referenz zu Fall 
* encounter MS
* insert Label(encounter, Fall, Verweis auf den Fall)
* insert Translation(encounter ^short, de-DE, Fall)
* insert Translation(encounter ^short, en-US, Encounter)
* insert Translation(encounter ^definition, de-DE, Verweis auf den Fall)
* insert Translation(encounter ^definition, en-US, Reference to the encounter)
// Dokumentationsdatum
* effective[x] only dateTime
* effectiveDateTime MS
* insert Label(effectiveDateTime, Dokumentationsdatum, Zeitpunkt der Befunderstellung)
* insert Translation(effectiveDateTime ^short, de-DE, Dokumentationsdatum)
* insert Translation(effectiveDateTime ^short, en-US, Effective date)
* insert Translation(effectiveDateTime ^definition, de-DE, Zeitpunkt der Befunderstellung)
* insert Translation(effectiveDateTime ^definition, en-US, Time of report creation)
// Autor 
* performer 1.. MS
* insert Label(performer, Autor, Ersteller des Befundes)
* insert Translation(performer ^short, de-DE, Autor)
* insert Translation(performer ^short, en-US, Performer)
* insert Translation(performer ^definition, de-DE, Ersteller des Befundes)
* insert Translation(performer ^definition, en-US, Creator of the report)
// Referenz zur Probe
* specimen 1.. MS
* insert Label(specimen, Probe, Verweis auf die untersuchte Probe)
* insert Translation(specimen ^short, de-DE, Probe)
* insert Translation(specimen ^short, en-US, Specimen)
* insert Translation(specimen ^definition, de-DE, Verweis auf die untersuchte Probe)
* insert Translation(specimen ^definition, en-US, Reference to the examined specimen)
// Beobachtungsabschnitte bzw. Beobachtungen
* result 1.. MS
* insert Label(result, Ergebnis, Referenz auf Beobachtungsberichtsabschnitte mit Einzelbeobachtungen)
* insert Translation(result ^short, de-DE, Ergebnis)
* insert Translation(result ^short, en-US, Result)
* insert Translation(result ^definition, de-DE, Referenz auf Beobachtungsberichtsabschnitte mit Einzelbeobachtungen)
* insert Translation(result ^definition, en-US, References to grouper with the findings)
// * result only Reference(PathologyGrouper)
* result ^slicing.discriminator[+].type = #value
* result ^slicing.discriminator[=].path = "resolve().code"
* result ^slicing.rules = #closed
* result ^slicing.ordered = true
* result contains intraoperative-observations 0..1 MS and macroscopic-observations 0..1 MS and microscopic-observations 0..1 MS and additional-observations 0..1 MS and diagnostic-conclusion 1..1 MS
* insert Label(result[intraoperative-observations], Intraoperative Beobachtungen, Verweis auf intraoperative Beobachtungen)
* insert Translation(result[intraoperative-observations] ^short, de-DE, Intraoperative Beobachtungen)
* insert Translation(result[intraoperative-observations] ^short, en-US, Intraoperative observations)
* insert Translation(result[intraoperative-observations] ^definition, de-DE, Verweis auf intraoperative Beobachtungen)
* insert Translation(result[intraoperative-observations] ^definition, en-US, Reference to intraoperative observations)
* insert Label(result[macroscopic-observations], Makroskopische Beobachtungen, Verweis auf makroskopische Beobachtungen)
* insert Translation(result[macroscopic-observations] ^short, de-DE, Makroskopische Beobachtungen)
* insert Translation(result[macroscopic-observations] ^short, en-US, Macroscopic observations)
* insert Translation(result[macroscopic-observations] ^definition, de-DE, Verweis auf makroskopische Beobachtungen)
* insert Translation(result[macroscopic-observations] ^definition, en-US, Reference to macroscopic observations)
* insert Label(result[microscopic-observations], Mikroskopische Beobachtungen, Verweis auf mikroskopische Beobachtungen)
* insert Translation(result[microscopic-observations] ^short, de-DE, Mikroskopische Beobachtungen)
* insert Translation(result[microscopic-observations] ^short, en-US, Microscopic observations)
* insert Translation(result[microscopic-observations] ^definition, de-DE, Verweis auf mikroskopische Beobachtungen)
* insert Translation(result[microscopic-observations] ^definition, en-US, Reference to microscopic observations)
* insert Label(result[additional-observations], Zusätzliche Beobachtungen, Verweis auf zusätzliche Beobachtungen)
* insert Translation(result[additional-observations] ^short, de-DE, Zusätzliche Beobachtungen)
* insert Translation(result[additional-observations] ^short, en-US, Additional observations)
* insert Translation(result[additional-observations] ^definition, de-DE, Verweis auf zusätzliche Beobachtungen)
* insert Translation(result[additional-observations] ^definition, en-US, Reference to additional observations)
* insert Label(result[diagnostic-conclusion], Diagnostische Schlussfolgerung, Verweis auf die diagnostische Schlussfolgerung)
* insert Translation(result[diagnostic-conclusion] ^short, de-DE, Diagnostische Schlussfolgerung)
* insert Translation(result[diagnostic-conclusion] ^short, en-US, Diagnostic conclusion)
* insert Translation(result[diagnostic-conclusion] ^definition, de-DE, Verweis auf die diagnostische Schlussfolgerung)
* insert Translation(result[diagnostic-conclusion] ^definition, en-US, Reference to the diagnostic conclusion)
* result[intraoperative-observations] only Reference(mii-pr-patho-intraoperative-grouper)
  * reference 1..1 MS
  * ^short = "Reference to intraoperative Observation grouper(s)"
* result[macroscopic-observations] only Reference(mii-pr-patho-macroscopic-grouper)
  * reference 1..1 MS
  * ^short = "Reference to macroscopic Observation grouper(s)"
* result[microscopic-observations] only Reference(mii-pr-patho-microscopic-grouper)
  * reference 1..1 MS
  * ^short = "Reference to microscopic Observation grouper(s)"
* result[additional-observations] only Reference(mii-pr-patho-additional-specified-grouper)     
  * reference 1..1 MS
  * ^short = "Reference to any additional Observation grouper(s)"
* result[diagnostic-conclusion] only Reference(mii-pr-patho-diagnostic-conclusion-grouper) 
  * reference 1..1 MS
  * ^short = "Reference to the 'Diagnostic Conclusion' grouper(s)"
// Referenz zu angehaengten Bildern inkl. Informationen dazu (Bsp. DICOM) 
* imagingStudy MS
* insert Label(imagingStudy, Bildinformationen, Verweis auf Bildinformationen)
* insert Translation(imagingStudy ^short, de-DE, Bildinformationen)
* insert Translation(imagingStudy ^short, en-US, Imaging study)
* insert Translation(imagingStudy ^definition, de-DE, Verweis auf Bildinformationen)
* insert Translation(imagingStudy ^definition, en-US, Reference to imaging studies)
// Referenz zu angehaengten Bildern
* media MS
* insert Label(media, Medien, Verweis auf angehängte Bilder)
* insert Translation(media ^short, de-DE, Medien)
* insert Translation(media ^short, en-US, Media)
* insert Translation(media ^definition, de-DE, Verweis auf angehängte Bilder)
* insert Translation(media ^definition, en-US, Reference to attached images)
* media ^short = "Reference to single attached images"
  * link MS
  * link only Reference(mii-pr-patho-attached-image)
// zugehoeriges Dokument
* presentedForm MS
* insert Label(presentedForm, Menschenlesbare Form, PDF-Dokument)
* insert Translation(presentedForm ^short, de-DE, Menschenlesbare Form)
* insert Translation(presentedForm ^short, en-US, Presented form)
* insert Translation(presentedForm ^definition, de-DE, PDF-Dokument)
* insert Translation(presentedForm ^definition, en-US, pdf document)
// Diagnostische Schlussfolgerung
* conclusionCode MS
* insert Label(conclusionCode, Schlussfolgerungscode, Kodierung für abschließende diagnostische Schlussfolgerung)
* insert Translation(conclusionCode ^short, de-DE, Schlussfolgerungscode)
* insert Translation(conclusionCode ^short, en-US, Conclusion code)
* insert Translation(conclusionCode ^definition, de-DE, Kodierung für abschließende diagnostische Schlussfolgerung)
* insert Translation(conclusionCode ^definition, en-US, Coded diagnostic conclusion)
// Slices je CodeSystem auf den Wiederholungen von conclusionCode (nicht auf coding):
// ICD-10-GM, ICD-O-3 und SNOMED CT kodieren nicht zwingend dasselbe Konzept
// und duerfen daher nicht als aequivalente Codings in einem CodeableConcept stehen.
// Discriminator value auf coding.system statt pattern auf $this: ein patternCodeableConcept nur mit
// system (ohne code) schickt der IG Publisher an den Terminologieserver, der es ablehnt.
* conclusionCode ^slicing.discriminator.type = #value
* conclusionCode ^slicing.discriminator.path = "coding.system"
* conclusionCode ^slicing.rules = #open
* conclusionCode ^slicing.description = "Je ein conclusionCode pro Kodiersystem; ein CodeableConcept traegt nur Codings eines Systems"
* conclusionCode contains icd10-gm 0..* MS and icd-o-3 0..* MS and sct 0..* MS
* insert Label(conclusionCode[icd10-gm], ICD-10-GM, Diagnose nach ICD-10-GM)
* insert Translation(conclusionCode[icd10-gm] ^short, de-DE, ICD-10-GM)
* insert Translation(conclusionCode[icd10-gm] ^short, en-US, ICD-10-GM)
* insert Translation(conclusionCode[icd10-gm] ^definition, de-DE, Diagnose nach ICD-10-GM)
* insert Translation(conclusionCode[icd10-gm] ^definition, en-US, Diagnosis coded in ICD-10-GM)
* conclusionCode[icd10-gm]
  * coding 1.. MS
    * system 1.. MS
    * system = "http://fhir.de/CodeSystem/bfarm/icd-10-gm" (exactly)
    * version 1.. MS
    * code 1.. MS
* insert Label(conclusionCode[icd-o-3], ICD-O-3, Morphologie oder Topographie nach ICD-O-3)
* insert Translation(conclusionCode[icd-o-3] ^short, de-DE, ICD-O-3)
* insert Translation(conclusionCode[icd-o-3] ^short, en-US, ICD-O-3)
* insert Translation(conclusionCode[icd-o-3] ^definition, de-DE, Morphologie oder Topographie nach ICD-O-3)
* insert Translation(conclusionCode[icd-o-3] ^definition, en-US, Morphology or topography coded in ICD-O-3)
* conclusionCode[icd-o-3] ^comment = "Morphologie (z.B. 8140/3) und Topographie (z.B. C61.9) teilen sich das CodeSystem und stehen jeweils in einem eigenen conclusionCode. Die Morphologie kann zusätzlich strukturiert als Finding mit LOINC 59847-4 im MII PR Patho Diagnostic Conclusion Grouper vorliegen."
* conclusionCode[icd-o-3]
  * coding 1.. MS
    * system 1.. MS
    * system = "http://terminology.hl7.org/CodeSystem/icd-o-3" (exactly)
    * version MS
    * code 1.. MS
* insert Label(conclusionCode[sct], SNOMED CT, Diagnostische Schlussfolgerung nach SNOMED CT)
* insert Translation(conclusionCode[sct] ^short, de-DE, SNOMED CT)
* insert Translation(conclusionCode[sct] ^short, en-US, SNOMED CT)
* insert Translation(conclusionCode[sct] ^definition, de-DE, Diagnostische Schlussfolgerung nach SNOMED CT)
* insert Translation(conclusionCode[sct] ^definition, en-US, Diagnostic conclusion coded in SNOMED CT)
* conclusionCode[sct]
  * coding 1.. MS
    * system 1.. MS
    * system = "http://snomed.info/sct" (exactly)
    * code 1.. MS

// -------------------------
// Composition
// -------------------------
Profile: MII_PR_Patho_Composition
Parent: $isik-basis-bericht-subsysteme
Id: mii-pr-patho-composition
Title: "MII PR Patho Composition"
Description: """
Dieses Profil erbt von [Profile - ISiK - BerichtSubsysteme](https://gemspec.gematik.de/ig/fhir/isik/basis/6.0.0/StructureDefinition-ISiKBerichtSubSysteme.html) aus der Spezifikation [ISiK - Stufe 6 (Basismodul 6.0.0)](https://gemspec.gematik.de/ig/fhir/isik/basis/6.0.0/index.html). 

Das Profil **MII PR Patho Composition** fasst als Profil einer Composition Ressource mit speziellen Constraints für ClinicalDocuments die Ressourcen für einen kompletten, textzentrierten Pathologiebefundbericht mit den Eigenschaften eines klinischen Dokuments zusammen. Ein vollständiges Beispiel einer Composition mit Narrativen findet sich im [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html). 
Dieses Profil ist das erste Entry in einem Bundle des `Bundle.type` “document”; Aufbau und Signatur des Bundles sind im Profil [MII PR Patho Bundle](StructureDefinition-mii-pr-patho-bundle.html) beschrieben.
Neben dem Diagnostischen Report (`patho-diagnostic-report`) und einem oder mehreren zusätzlichen kompletten Reports (`additional-diagnostic-report`) können die Beobachtungsberichtabschnitte optional auch direkt als eigene Sections der Composition geführt werden (Makroskopie, Mikroskopie, Intraoperativ, Diagnostische Schlussfolgerung, Zusätzliche Beobachtung); jede dieser Sections referenziert denselben Grouper wie `DiagnosticReport.result`. Composition und DiagnosticReport können zusätzlich über die Extension `composition-diagnosticReportReference` bzw. die R5-Cross-Version-Extension `DiagnosticReport.composition` wechselseitig aufeinander verweisen. Alle diese Ergänzungen sind optional. Die Section `patho-diagnostic-report` ist optional; die Composition muss aber mindestens diese Section oder die Section Diagnostische Schlussfolgerung enthalten (Invariante `mii-patho-comp-1`). Damit kann der DiagnosticReport wie im HL7 EU Laboratory Report allein über die Extension referenziert werden, während die Beobachtungsberichtabschnitte als Sections geführt werden.
"""
* insert PR_CS_VS_Version
* insert CRMIProfile
* insert Publisher
* insert Translation(^title, de-DE, MII PR Patho Zusammenstellung)
* insert Translation(^title, en-US, MII PR Patho Composition)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #en-US
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueString = """
This profile inherits from [Profile - ISiK - BerichtSubsysteme](https://gemspec.gematik.de/ig/fhir/isik/basis/6.0.0/StructureDefinition-ISiKBerichtSubSysteme.html) from the specification [ISiK - Stufe 6 (Basismodul 6.0.0)](https://gemspec.gematik.de/ig/fhir/isik/basis/6.0.0/index.html).

As a profile of a Composition resource with special constraints for ClinicalDocuments, the **MII PR Patho Composition** profile aggregates the resources for a complete, text-centered pathology report with the properties of a clinical document. A complete example of a Composition with narratives can be found in the [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html).
This profile is the first entry in a Bundle of `Bundle.type` "document"; the structure and signature of the Bundle are described in the [MII PR Patho Bundle](StructureDefinition-mii-pr-patho-bundle.html) profile.
In addition to the Diagnostic Report (`patho-diagnostic-report`) and one or more additional complete reports (`additional-diagnostic-report`), the observation report sections may optionally be carried directly as separate sections of the Composition (macroscopy, microscopy, intraoperative, diagnostic conclusion, additional observation); each of these sections references the same grouper as `DiagnosticReport.result`. Composition and DiagnosticReport may additionally reference each other via the extension `composition-diagnosticReportReference` and the R5 cross-version extension `DiagnosticReport.composition` respectively. All of these additions are optional. The `patho-diagnostic-report` section is optional; however, the Composition must contain at least this section or the Diagnostic Conclusion section (invariant `mii-patho-comp-1`). This allows the DiagnosticReport to be referenced solely via the extension, as in the HL7 EU Laboratory Report, while the observation report sections are carried as sections.
"""
* text ^short = "Header-Informationen"
* meta.lastUpdated MS
* meta.profile MS
* extension contains $fhir-version-number named document-version 0..1 MS
* insert Label(extension[document-version], Dokumentversion, Versionsnummer des Dokuments)
* insert Translation(extension[document-version] ^short, de-DE, Dokumentversion)
* insert Translation(extension[document-version] ^short, en-US, Document version)
* insert Translation(extension[document-version] ^definition, de-DE, Versionsnummer des Dokuments)
* insert Translation(extension[document-version] ^definition, en-US, Version number of the document)
// HL7-EU-Lab-Extension: Verweis auf den zugehoerigen DiagnosticReport (Angleichung an HL7 EU Lab Report).
// Optional (kein Breaking Change); die bestehende Verknuepfung ueber section[patho-diagnostic-report].entry bleibt.
* extension contains $eu-composition-diagnosticreport named diagnosticReport 0..1 MS
* insert Label(extension[diagnosticReport], Diagnostikbericht, Verweis auf den zugehoerigen DiagnosticReport)
* insert Translation(extension[diagnosticReport] ^short, de-DE, Diagnostikbericht)
* insert Translation(extension[diagnosticReport] ^short, en-US, Diagnostic report)
* insert Translation(extension[diagnosticReport] ^definition, de-DE, Verweis auf den zugehoerigen DiagnosticReport)
* insert Translation(extension[diagnosticReport] ^definition, en-US, Reference to the associated DiagnosticReport)
* identifier 1.. MS
  * type 1.. MS
  * type.coding = $v2-0203#ACSN "Accession ID"
* insert Label(identifier, Identifikator, Eindeutiger Identifikator)
* insert Translation(identifier ^short, de-DE, Identifikator)
* insert Translation(identifier ^short, en-US, Identifier)
* insert Translation(identifier ^definition, de-DE, Eindeutiger Identifikator)
* insert Translation(identifier ^definition, en-US, Unique identifier)


* type.coding contains sct 0..1 MS
* insert Label(type.coding[sct], SNOMED CT Typ, SNOMED CT Kodierung für Dokumenttyp)
* insert Translation(type.coding[sct] ^short, de-DE, SNOMED CT Typ)
* insert Translation(type.coding[sct] ^short, en-US, SNOMED CT type)
* insert Translation(type.coding[sct] ^definition, de-DE, SNOMED CT Kodierung für Dokumenttyp)
* insert Translation(type.coding[sct] ^definition, en-US, SNOMED CT coding for document type)

* type.coding[sct].system 1.. MS
* type.coding[sct] ^patternCoding.system = $sct-no-ver
* type.coding[sct].system = $sct-no-ver (exactly)
* type.coding[sct] from mii-vs-patho-composition-type-snomed-ct (extensible)
* type.coding[sct].code 1.. MS

// IHE Slice ist bereits vererbt, nur Code setzen
* type.coding[XDS].code = #PATH (exactly)

// KDL Slice  
* type.coding[KDL] from mii-vs-patho-composition-type-kdl (extensible)

* status ^comment = "Bereits in Subsysteme auf 1..1 & Fixed Value auf final"

// KORREKTE CATEGORY SLICING DEFINITION
* category.coding ^slicing.discriminator.type = #pattern
* category.coding ^slicing.discriminator.path = "$this" 
* category.coding ^slicing.rules = #open
* category.coding contains sct 0..1 MS
* insert Label(category.coding[sct], SNOMED CT Kategorie, SNOMED CT Kodierung für Dokumentkategorie)
* insert Translation(category.coding[sct] ^short, de-DE, SNOMED CT Kategorie)
* insert Translation(category.coding[sct] ^short, en-US, SNOMED CT category)
* insert Translation(category.coding[sct] ^definition, de-DE, SNOMED CT Kodierung für Dokumentkategorie)
* insert Translation(category.coding[sct] ^definition, en-US, SNOMED CT coding for document category)

// SCT Slice für Category
* category.coding[sct].system = $sct-no-ver (exactly)
* category.coding[sct] from mii-vs-patho-composition-type-snomed-ct (extensible)

// IHE Slice ist bereits vererbt, nur Code setzen  
* category.coding[IHE].code = #BEF (exactly)
* encounter 1..
* author only Reference($isik-person-im-gesundheitsberuf or Organization)
* author ^short = "Author can only be of type Practitioner or Organization"
* attester 1.. MS
* insert Label(attester, Bestätiger, Person die den Bericht bestätigt)
* insert Translation(attester ^short, de-DE, Bestätiger)
* insert Translation(attester ^short, en-US, Attester)
* insert Translation(attester ^definition, de-DE, Person die den Bericht bestätigt)
* insert Translation(attester ^definition, en-US, Person who attests the report)
* attester ^slicing.discriminator.type = #value
* attester ^slicing.discriminator.path = "$this.mode"
* attester ^slicing.rules = #open
* attester ^slicing.ordered = false
* attester contains legal 1.. MS and content-validator 0..* MS
* insert Label(attester[legal], Rechtlicher Bestätiger, Rechtliche Bestätigung des Berichts)
* insert Translation(attester[legal] ^short, de-DE, Rechtlicher Bestätiger)
* insert Translation(attester[legal] ^short, en-US, Legal attester)
* insert Translation(attester[legal] ^definition, de-DE, Rechtliche Bestätigung des Berichts)
* insert Translation(attester[legal] ^definition, en-US, Legal attestation of the report) 
  
* insert Label(attester[content-validator], Inhaltssprüfer, Inhaltliche Prüfung des Berichts)
* insert Translation(attester[content-validator] ^short, de-DE, Inhaltssprüfer)
* insert Translation(attester[content-validator] ^short, en-US, Content validator)
* insert Translation(attester[content-validator] ^definition, de-DE, Inhaltliche Prüfung des Berichts)
* insert Translation(attester[content-validator] ^definition, en-US, Content validation of the report)
* attester[legal]
  * mode = #legal (exactly)
  * party 1.. MS
  * insert Label(party, Partei, Bestätigende Person oder Organisation)
  * insert Translation(party ^short, de-DE, Partei)
  * insert Translation(party ^short, en-US, Party)
  * insert Translation(party ^definition, de-DE, Bestätigende Person oder Organisation)
  * insert Translation(party ^definition, en-US, Attesting person or organization)
  * party only Reference(Practitioner or Organization)
* attester[content-validator]
  * mode = #professional (exactly)
  * party 1.. MS
  * insert Label(party, Partei, Prüfende Person oder Organisation)
  * insert Translation(party ^short, de-DE, Partei)
  * insert Translation(party ^short, en-US, Party)
  * insert Translation(party ^definition, de-DE, Prüfende Person oder Organisation)
  * insert Translation(party ^definition, en-US, Validating person or organization)
  * party only Reference(Practitioner or Organization)
* custodian 1.. MS
* insert Label(custodian, Verwalter, Verwaltende Organisation)
* insert Translation(custodian ^short, de-DE, Verwalter)
* insert Translation(custodian ^short, en-US, Custodian)
* insert Translation(custodian ^definition, de-DE, Verwaltende Organisation)
* insert Translation(custodian ^definition, en-US, Managing organization)
* relatesTo MS
  * code MS
  * targetReference MS
  * targetIdentifier MS
* insert Label(relatesTo, Bezieht sich auf, Beziehung zu anderen Dokumenten z.B. Vor- Zusatz- und/oder Korrekturbefunde)
* insert Translation(relatesTo ^short, de-DE, Bezieht sich auf)
* insert Translation(relatesTo ^short, en-US, Relates to)
* insert Translation(relatesTo ^definition, de-DE, Beziehung zu anderen Dokumenten z.B. Vor- Zusatz- und/oder Korrekturbefunde)
* insert Translation(relatesTo ^definition, en-US, Relationship to other documents) 
* insert Label(relatesTo.targetIdentifier, Befundnummer des Bezugsdokuments, Identifikator des Bezugsdokuments wenn dieses nicht als FHIR-Ressource vorliegt z.B. Vorbefund aus einem anderen Haus oder Altsystem)
* insert Translation(relatesTo.targetIdentifier ^short, de-DE, Befundnummer des Bezugsdokuments)
* insert Translation(relatesTo.targetIdentifier ^short, en-US, Identifier of the related document)
* insert Translation(relatesTo.targetIdentifier ^definition, de-DE, Identifikator des Bezugsdokuments wenn dieses nicht als FHIR-Ressource vorliegt z.B. Vorbefund aus einem anderen Haus oder Altsystem)
* insert Translation(relatesTo.targetIdentifier ^definition, en-US, Identifier of the related document if it is not available as a FHIR resource e.g. a prior report from another institution or a legacy system)

* event 1.. MS
* insert Label(event, Ereignis, Dokumentiertes Pathologie-Ereignis - die Begutachtung bzw. Befundung auf die sich der Befundbericht bezieht)
* insert Translation(event ^short, de-DE, Ereignis)
* insert Translation(event ^short, en-US, Event)
* insert Translation(event ^definition, de-DE, Dokumentiertes Pathologie-Ereignis - die Begutachtung bzw. Befundung auf die sich der Befundbericht bezieht)
* insert Translation(event ^definition, en-US, Documented pathology event - the reporting act the report refers to)
// Entry referenziert nur auf MII_PR_Patho_Report
* section 
* obeys mii-patho-comp-1
* section.code 1.. MS
* section.code.coding 1.. MS
* section.code.coding from mii-vs-patho-all-loinc (required)
* section.entry 1.. MS
* section ^slicing.discriminator[0].type = #pattern
* section ^slicing.discriminator[0].path = "$this.code.coding"
* section ^slicing.rules = #open
// Der DiagnosticReport-zentrische Weg (patho-diagnostic-report) ist seit 2027 optional (0..*);
// Invariante mii-patho-comp-1 verlangt patho-diagnostic-report ODER diagnostische-schlussfolgerung.
// Zusaetzlich koennen die Beobachtungsberichtabschnitte optional direkt als Composition-Sections
// gefuehrt werden (Angleichung an HL7 EU Lab / US Pathology Composition). Jede Section referenziert
// denselben Grouper wie DiagnosticReport.result. Alle Section-Slices sind optional (kein Breaking Change).
* section contains patho-diagnostic-report 0..* MS
    and makroskopie 0..1 MS
    and mikroskopie 0..1 MS
    and intraoperativ 0..1 MS
    and diagnostische-schlussfolgerung 0..1 MS
    and zusaetzliche-beobachtung 0..1 MS
* insert Label(section[patho-diagnostic-report], Pathologie-Diagnostikbericht, Pathologie-Diagnostikbericht)
* insert Translation(section[patho-diagnostic-report] ^short, de-DE, Pathologie-Diagnostikbericht)
* insert Translation(section[patho-diagnostic-report] ^short, en-US, Pathology diagnostic report)
* insert Translation(section[patho-diagnostic-report] ^definition, de-DE, Pathologie-Diagnostikbericht)
* insert Translation(section[patho-diagnostic-report] ^definition, en-US, Pathology diagnostic report)
* insert Label(section[makroskopie], Makroskopie, Abschnitt der makroskopischen Beurteilung)
* insert Translation(section[makroskopie] ^short, de-DE, Makroskopie)
* insert Translation(section[makroskopie] ^short, en-US, Macroscopy)
* insert Translation(section[makroskopie] ^definition, de-DE, Abschnitt der makroskopischen Beurteilung)
* insert Translation(section[makroskopie] ^definition, en-US, Macroscopic assessment section)
* insert Label(section[mikroskopie], Mikroskopie, Abschnitt der mikroskopischen Beurteilung)
* insert Translation(section[mikroskopie] ^short, de-DE, Mikroskopie)
* insert Translation(section[mikroskopie] ^short, en-US, Microscopy)
* insert Translation(section[mikroskopie] ^definition, de-DE, Abschnitt der mikroskopischen Beurteilung)
* insert Translation(section[mikroskopie] ^definition, en-US, Microscopic assessment section)
* insert Label(section[intraoperativ], Intraoperative Beurteilung, Abschnitt der intraoperativen Beurteilung)
* insert Translation(section[intraoperativ] ^short, de-DE, Intraoperative Beurteilung)
* insert Translation(section[intraoperativ] ^short, en-US, Intraoperative assessment)
* insert Translation(section[intraoperativ] ^definition, de-DE, Abschnitt der intraoperativen Beurteilung)
* insert Translation(section[intraoperativ] ^definition, en-US, Intraoperative assessment section)
* insert Label(section[diagnostische-schlussfolgerung], Diagnostische Schlussfolgerung, Abschnitt der diagnostischen Schlussfolgerung)
* insert Translation(section[diagnostische-schlussfolgerung] ^short, de-DE, Diagnostische Schlussfolgerung)
* insert Translation(section[diagnostische-schlussfolgerung] ^short, en-US, Diagnostic conclusion)
* insert Translation(section[diagnostische-schlussfolgerung] ^definition, de-DE, Abschnitt der diagnostischen Schlussfolgerung)
* insert Translation(section[diagnostische-schlussfolgerung] ^definition, en-US, Diagnostic conclusion section)
* insert Label(section[zusaetzliche-beobachtung], Zusaetzliche Beobachtung, Abschnitt fuer zusaetzliche spezifizierte Beobachtungen)
* insert Translation(section[zusaetzliche-beobachtung] ^short, de-DE, Zusaetzliche Beobachtung)
* insert Translation(section[zusaetzliche-beobachtung] ^short, en-US, Additional observation)
* insert Translation(section[zusaetzliche-beobachtung] ^definition, de-DE, Abschnitt fuer zusaetzliche spezifizierte Beobachtungen)
* insert Translation(section[zusaetzliche-beobachtung] ^definition, en-US, Section for additional specified observations)
// and additional-diagnostic-report 0..* MS
* section[patho-diagnostic-report]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#60567-5
  * entry 1.. MS
  * entry only Reference (mii-pr-patho-report)
// Optionale Beobachtungsberichtabschnitte als Composition-Sections; die entry referenziert jeweils
// denselben Grouper wie DiagnosticReport.result. section.text (Narrativ) ist Pflicht (1..1, von ISiKBerichtSubSysteme geerbt).
* section[makroskopie]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#22634-0
  * entry 1..1 MS
  * entry only Reference(mii-pr-patho-macroscopic-grouper)
* section[mikroskopie]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#22635-7
  * entry 1..1 MS
  * entry only Reference(mii-pr-patho-microscopic-grouper)
* section[intraoperativ]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#83321-0
  * entry 1..1 MS
  * entry only Reference(mii-pr-patho-intraoperative-grouper)
* section[diagnostische-schlussfolgerung]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#22637-3
  * entry 1..1 MS
  * entry only Reference(mii-pr-patho-diagnostic-conclusion-grouper)
* section[zusaetzliche-beobachtung]
  * code 1.. MS
    * coding 1.. MS
    * coding = $LOINC#100969-5
  * entry 1..1 MS
  * entry only Reference(mii-pr-patho-additional-specified-grouper)


Invariant: mii-patho-comp-1
Description: "Die Composition muss mindestens eine Section Pathologie-Diagnostikbericht (LOINC 60567-5) oder eine Section Diagnostische Schlussfolgerung (LOINC 22637-3) enthalten."
Severity: #error
Expression: "section.code.coding.where(system = 'http://loinc.org' and (code = '60567-5' or code = '22637-3')).exists()"

//--------------------------------
// Example
//--------------------------------
/*
Instance: mii-exa-patho-report
InstanceOf: mii-pr-patho-report
Usage: #example
Title: "MII EXA Patho Report"
Description: "Example for MII_PR_Patho_Report"
* identifier[Set-ID].value = "E21.12345"
* identifier[Set-ID].system = "https://pathologie.klinikum-karlsruhe.de/fhir/fn/befundbericht"
* identifier[Set-ID].type = $v2-0203#ACSN "Accession ID"
* identifier[Set-ID].extension.url = $fhir-narrative-link
* identifier[Set-ID].extension.valueUrl = "#befund-eingangsnummer"
* basedOn = Reference(mii-exa-patho-request)
* status = #final
* code.coding[pathology-report] = $LOINC#60568-3 "Pathology Synoptic report"
* subject = Reference(Patient/mii-exa-patho-patient-12345)
* performer = Reference(Practitioner/mii-exa-patho-practitioner-2346545)
* specimen = Reference(mii-exa-patho-prostate-tru-cut-biopsy-sample)
* encounter = Reference(Encounter/mii-exa-patho-encounter-12345)
* result[macroscopic-observations] = Reference(mii-exa-patho-macro-grouper-a)
* result[macroscopic-observations] = Reference(mii-exa-patho-macro-grouper-b)
* result[microscopic-observations] = Reference(mii-exa-patho-micro-grouper-a)
* result[diagnostic-conclusion] = Reference(mii-exa-patho-diagnostic-conclusion-grouper)
* conclusion = "Mäßig differenziertes azinäres Adenokarzinom der Prostata, ISUP-Gradgruppe 2"
* conclusionCode = $sct-no-ver#399490008  
* effectiveDateTime = "2021-06-01"
// * issued = "2021-06-02T13:28:17.239+02:00"
* media.link = Reference(mii-exa-patho-attached-image)
* media.comment = "HE-Schnitt einer Prostatastanze, infiltriert durch Karzinomverbände, fotodokumentiert"
*/

Instance: mii-exa-patho-report
InstanceOf: mii-pr-patho-report
Usage: #example
Description: "Pathologie-Befundbericht einer Prostatastanzbiopsie: azinäres Adenokarzinom, ISUP-Gradgruppe 1"
* language = #de
* meta.profile[+] = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-report|2027.0.0"
* identifier[Set-ID].type = $v2-0203#ACSN "Accession ID"
* identifier[Set-ID].value = "E21.12345"
* identifier[Set-ID].system = "https://pathologie.klinikum-karlsruhe.de/fhir/fn/befundbericht"
//* identifier[Set-ID].extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* identifier[Set-ID].extension.valueUrl = "#befund-eingangsnummer"
* code.coding[pathology-report] = $LOINC#60568-3 "Pathology synoptic report"
* basedOn = Reference(ServiceRequest/mii-exa-patho-request)
* status = #final
* subject = Reference(Patient/mii-exa-patho-patient-12345)
* performer = Reference(Practitioner/mii-exa-patho-practitioner-2346545)
* specimen = Reference(Specimen/mii-exa-patho-prostate-tru-cut-biopsy-sample)
* encounter = Reference(Encounter/mii-exa-patho-encounter-12345)
* result[macroscopic-observations] = Reference(Observation/mii-exa-patho-macro-grouper-a)
* result[microscopic-observations] = Reference(Observation/mii-exa-patho-micro-grouper-a)
* result[diagnostic-conclusion] = Reference(Observation/mii-exa-patho-diagnostic-conclusion-grouper)
* conclusion = "Gut differenziertes azinäres Adenokarzinom der Prostata, ISUP-Gradgruppe 1"
* conclusionCode[sct] = $sct-no-ver#1525761000004109
* conclusionCode[icd10-gm] = $icd10gm|2021#C61 "Bösartige Neubildung der Prostata"
* conclusionCode[icd-o-3] = $icd-o-3|2019#8140/3 "Adenokarzinom o.n.A."
* effectiveDateTime = "2021-06-01"
* media.link = Reference(Media/mii-exa-patho-attached-image)
* media.comment = "HE-Schnitt einer Prostatastanze, infiltriert durch Karzinomverbände, fotodokumentiert"

/*
Instance: mii-exa-patho-composition
InstanceOf: mii-pr-patho-composition
Usage: #example
Title: "MII EXA Patho Composition"
Description: "Example for an MII_PR_Patho_Composition"
* text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
  <div id=\"befund-titel\">
    <b>Pathologisch-anatomisch Begutachtung</b>
  </div> 
  <table>
    <tr id=\"befund-identifikator\">
      <td>id</td>
      <td>E12345_21.1</td>
    </tr>
    <tr id=\"befund-eingangsnummer\">
      <td>Eingangsnummer</td>
      <td>E12345_21</td>
    </tr>
    <tr id=\"befund-status\">
      <td>Status</td>
      <td>final</td>
    </tr>
    <tr id=\"befund-patient\">
      <td>Patient</td>
      <td>Patient/mii-exa-patho-patient-12345</td>
    </tr>
    <tr id=\"befund-effective\">
      <td>Effective</td>
      <td>2021-06-01</td>
    </tr>
    <tr id=\"befund-issued\">
      <td>Issued</td>
      <td>2021-06-01</td>
    </tr>
    <tr id=\"befund-performer\">
      <td>Performer</td>
      <td>Practitioner/mii-exa-patho-practitioner-2346545</td>
    </tr>
  </table>
</div>"
* extension[document-version].valueString = "1"
* status = #final
* identifier.value = "E21.12345"
* identifier.system = "https://pathologie.klinikum-karlsruhe.de/fhir/fn/befundbericht"
* identifier.type = $v2-0203#ACSN "Accession ID"
* identifier.extension.url = $fhir-narrative-link
* identifier.extension.valueUrl = "#befund-eingangsnummer"
* type = $LOINC#11526-1 "Pathology study"
* type.text = "Pathologie-Befundbericht"
* subject = Reference(Patient/mii-exa-patho-patient-34545)
* encounter = Reference(Encounter/mii-exa-patho-encounter-34555)
* date = "2021-06-08"
* author[+] = Reference(Practitioner/mii-exa-patho-practitioner-2346545)
* author[=].display = "Dr. Name"
* title = "Pathologie Befundbericht"
* custodian = Reference(Organization/mii-exa-patho-organization-12345)
* attester[legal].mode = #legal
* attester[legal].party = Reference(Practitioner/mii-exa-patho-practitioner-765879)
* event.period.start = "2021-06-05"
* event.period.end = "2021-06-08"
* section[patho-diagnostic-report]
  * title = "Pathology Diagnostic Report"
  * code = $LOINC#60567-5 "Comprehensive pathology report panel"
  * text.status = #additional	
  * text.div = "
  <div xmlns=\"http://www.w3.org/1999/xhtml\">
    <div id=\"macro-a-title\"><b>Makroskopie A</b></div>
    <table>
      <tr id=\"macro-a-biosy-site\">
        <td id=\"macro-a-biosy-site-key\">Entnahmeort lt. klin. Angabe</td>
        <td id=\"macro-a-biosy-site-value\">Prostataseitenlappen rechts, lateral</td>
      </tr>
      <tr id=\"macro-a-tissue-length\">
        <td id=\"macro-a-tissue-length-key\">Stanzzylinderlänge</td>
        <td id=\"macro-a-tissue-length-value\">1,2 cm</td>
      </tr>
    </table>
  </div>"
  * entry = Reference(mii-exa-patho-report)
*/

Instance: mii-exa-patho-composition
InstanceOf: mii-pr-patho-composition
Usage: #example
Description: "Dokument (Composition) zum Prostata-Befundbericht mit Befundtext als Section"
* meta.profile[+] = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-composition|2027.0.0"
* text.div = "
<div xmlns=\"http://www.w3.org/1999/xhtml\">
  <div id=\"befund-titel\">
    <b>Pathologisch-anatomisch Begutachtung</b>
  </div> 
  <table>
    <tr id=\"befund-identifikator\">
      <td>id</td>
      <td>E12345_21.1</td>
    </tr>
    <tr id=\"befund-eingangsnummer\">
      <td>Eingangsnummer</td>
      <td>E12345_21</td>
    </tr>
    <tr id=\"befund-status\">
      <td>Status</td>
      <td>final</td>
    </tr>
    <tr id=\"befund-patient\">
      <td>Patient</td>
      <td>Patient/mii-exa-patho-patient-12345</td>
    </tr>
    <tr id=\"befund-effective\">
      <td>Effective</td>
      <td>2021-06-01</td>
    </tr>
    <tr id=\"befund-issued\">
      <td>Issued</td>
      <td>2021-06-01</td>
    </tr>
    <tr id=\"befund-performer\">
      <td>Performer</td>
      <td>Practitioner/mii-exa-patho-practitioner-2346545</td>
    </tr>
  </table>
</div>"
* extension[document-version].valueString = "1"
* status = #final
* type.coding[XDS].code = #PATH
* type.coding[sct] = $sct-no-ver#371528001 "Pathology report"
* attester[legal].mode = #legal
* attester[legal].party = Reference(Practitioner/mii-exa-patho-practitioner-765879)
* section[patho-diagnostic-report].code = $LOINC#60567-5 "Comprehensive pathology report panel"
* section[patho-diagnostic-report].title = "Pathology Diagnostic Report"
* section[patho-diagnostic-report].text.status = #additional
* section[patho-diagnostic-report].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Gesamter Textkörper des Befundberichts, z.B. beginnend mit Makroskopie:</b></p><div id=\"macro-a-title\"><b>Makroskopie A</b></div><table><tr id=\"macro-a-biosy-site\"><td id=\"macro-a-biosy-site-key\">Entnahmeort lt. klin. Angabe</td><td id=\"macro-a-biosy-site-value\">Prostataseitenlappen rechts, lateral</td></tr><tr id=\"macro-a-tissue-length\"><td id=\"macro-a-tissue-length-key\">Stanzzylinderlänge</td><td id=\"macro-a-tissue-length-value\">1,2 cm</td></tr></table></div>"
* section[patho-diagnostic-report].entry = Reference(DiagnosticReport/mii-exa-patho-report)
* identifier.value = "E21.12345"
* identifier.system = "https://pathologie.klinikum-karlsruhe.de/fhir/fn/befundbericht"
* identifier.type = $v2-0203#ACSN "Accession ID"
//* identifier.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* identifier.extension.valueUrl = "#befund-eingangsnummer"
* subject = Reference(Patient/mii-exa-patho-patient-34545)
* encounter = Reference(Encounter/mii-exa-patho-encounter-34555)
* date = "2021-06-08"
* author[+] = Reference(Practitioner/mii-exa-patho-practitioner-2346545)
* author[=].display = "Dr. Name"
* title = "Pathologie Befundbericht"
* custodian = Reference(Organization/mii-exa-patho-organization-123456)
* event.period.start = "2021-06-05"
* event.period.end = "2021-06-08"