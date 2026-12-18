//-------------------------------------------
// MII_PR_Patho_Finding
//-------------------------------------------
Profile: MII_PR_Patho_Finding
Parent: mii-pr-patho-base-observation
Id: mii-pr-patho-finding
Title: "MII PR Patho Finding"
Description: """
Das Profil **MII PR Patho Finding** der Ressource Observation bildet als `hasMember`- oder `derivedFrom`-Referenz für ein Profil vom Typ [MII PR Patho Section Grouper](StructureDefinition-mii-pr-patho-section-grouper.html) atomare kodierte Untersuchungsergebnisse ab. Dieses Profil kann verschachtelte Konstrukte bilden, um „Child Observations“ zu erfassen, die eine einzelne Observation weiter spezifizieren. PathoFindings können vom Pathologie-Informationssystem über Questionnaire- / QuestionnaireResponse-Resourcen (siehe [HL7-Implementation Guide Structured Data Capture](http://hl7.org/fhir/uv/sdc/)) bereitgestellt werden, bzw. werden QuestionnaireResponse Ressourcen referenziert. Jedes **MII PR Patho Finding** sollte die Probe referenzieren, an der die Beobachtung vorgenommen wurde.

**Sonderfall:**

- Im Falle eines **Befundupdates** dient ein **MII PR Patho Finding** mit dem LOINC-Code [90004-3 - Clinical significance of updated information](https://loinc.org/90004-3/) als Organizer für die Update-Informationen, die im [MII PR Patho Diagnostic Conclusion Grouper](StructureDefinition-mii-pr-patho-diagnostic-conclusion-grouper.html) abgebildet werden. Hierzu wird die focus-Referenz genutzt, um auf den betroffenen **MII PR Patho Grouper** (Beobachtungsabschnitt) hinzuweisen. Der `Observation.value` wird durch einen ValueSet "ClinicalSignificance" (z.B. LOINC LL4770-5) dargestellt.

Für spezifische Observation-Konstrukte, speziell aus dem Bereich des onkologischen Basisdatensatzes oBDS (TNM, Histologischer Tumortyp, etc.), kann auch auf Observation-Profile des [MII Erweiterungsmoduls Onkologie](https://medizininformatik-initiative.github.io/kerndatensatzmodul-onkologie/) zurückgegriffen werden. Für Beobachtungen an immunhistochemischen Färbungen, in-situ-Hybridisierungen, PCR-Tests, Methylierungs-Tests und NGS-Untersuchungen sollten Observation-Profile des [MII Erweiterungsmoduls Molekulares Tumorboard](https://medizininformatik-initiative.github.io/kerndatensatzmodul-molekulares-tumorboard/) bzw. des [MII Erweiterungsmoduls Molekulargenetischer Befundbericht](https://medizininformatik-initiative.github.io/kerndatensatzmodul-GenetischeTests/) genutzt werden.
"""
* insert PR_CS_VS_Version
* insert CRMIProfile
* insert Publisher
* insert Translation(^title, de-DE, MII PR Patho Befund)
* insert Translation(^title, en-US, MII PR Patho Finding)
* ^description.extension[+].url = "http://hl7.org/fhir/StructureDefinition/translation"
* ^description.extension[=].extension[+].url = "lang"
* ^description.extension[=].extension[=].valueCode = #en-US
* ^description.extension[=].extension[+].url = "content"
* ^description.extension[=].extension[=].valueString = """
The **MII PR Patho Finding** profile of the Observation resource represents atomic coded examination results as a `hasMember` or `derivedFrom` reference for a profile of type [MII PR Patho Section Grouper](StructureDefinition-mii-pr-patho-section-grouper.html). This profile can form nested constructs to capture "child observations" that further specify a single observation. PathoFindings may be provided by the pathology information system via Questionnaire / QuestionnaireResponse resources (see [HL7 Implementation Guide Structured Data Capture](http://hl7.org/fhir/uv/sdc/)), or QuestionnaireResponse resources are referenced. Each **MII PR Patho Finding** should reference the specimen on which the observation was made.

**Special case:**

- In the case of a **report update**, a **MII PR Patho Finding** with the LOINC code [90004-3 - Clinical significance of updated information](https://loinc.org/90004-3/) serves as an organizer for the update information represented in the [MII PR Patho Diagnostic Conclusion Grouper](StructureDefinition-mii-pr-patho-diagnostic-conclusion-grouper.html). The focus reference is used to point to the affected **MII PR Patho Grouper** (observation section). The `Observation.value` is represented by a "ClinicalSignificance" value set (e.g. LOINC LL4770-5).

For specific observation constructs, especially from the oncology basic data set (oBDS) (TNM, histological tumor type, etc.), observation profiles of the [MII Oncology extension module](https://medizininformatik-initiative.github.io/kerndatensatzmodul-onkologie/) may also be used. For observations on immunohistochemical stains, in-situ hybridizations, PCR tests, methylation tests and NGS examinations, observation profiles of the [MII Molecular Tumor Board extension module](https://medizininformatik-initiative.github.io/kerndatensatzmodul-molekulares-tumorboard/) or the [MII Molecular Genetic Report extension module](https://medizininformatik-initiative.github.io/kerndatensatzmodul-GenetischeTests/) should be used.
"""
* insert Label(identifier, Identifikator, Eindeutiger Identifikator)
* insert Translation(identifier ^short, de-DE, Identifikator)
* insert Translation(identifier ^short, en-US, Identifier)
* insert Translation(identifier ^definition, de-DE, Eindeutiger Identifikator)
* insert Translation(identifier ^definition, en-US, Unique identifier)
* insert Label(basedOn, Untersuchungsauftrag, Verweis auf den Untersuchungsauftrag)
* insert Translation(basedOn ^short, de-DE, Untersuchungsauftrag)
* insert Translation(basedOn ^short, en-US, Request)
* insert Translation(basedOn ^definition, de-DE, Verweis auf den Untersuchungsauftrag)
* insert Translation(basedOn ^definition, en-US, Reference to the request)
* insert Label(status, Status, Status der Einzelbeobachtung)
* insert Translation(status ^short, de-DE, Status)
* insert Translation(status ^short, en-US, Status)
* insert Translation(status ^definition, de-DE, Status der Einzelbeobachtung)
* insert Translation(status ^definition, en-US, Status of the observation)
* insert Label(category, Kategorie, Klassifikation der Art der Einzelbeobachtung)
* insert Translation(category ^short, de-DE, Kategorie)
* insert Translation(category ^short, en-US, Category)
* insert Translation(category ^definition, de-DE, Klassifikation der Art der Einzelbeobachtung)
* insert Translation(category ^definition, en-US, Classification of type of observation)
* insert Label(code, Code, Art der durchgeführten Einzelbeobachtung)
* insert Translation(code ^short, de-DE, Code)
* insert Translation(code ^short, en-US, Code)
* insert Translation(code ^definition, de-DE, Art der durchgeführten Einzelbeobachtung)
* insert Translation(code ^definition, en-US, Type of observation)
* insert Label(subject, Patient, Referenz auf zugehöhrigen Patient)
* insert Translation(subject ^short, de-DE, Patient)
* insert Translation(subject ^short, en-US, Subject)
* insert Translation(subject ^definition, de-DE, Referenz auf zugehöhrigen Patient)
* insert Translation(subject ^definition, en-US, Reference to associated patient)
* insert Label(effectiveDateTime, Befundzeit, Zeitpunkt der Einzelbeobachtung)
* insert Translation(effectiveDateTime ^short, de-DE, Befundzeit)
* insert Translation(effectiveDateTime ^short, en-US, Effective time)
* insert Translation(effectiveDateTime ^definition, de-DE, Zeitpunkt der Einzelbeobachtung)
* insert Translation(effectiveDateTime ^definition, en-US, Time of observation)
* insert Label(bodySite, Körperstelle, Anatomische Stelle der Einzelbeobachtung)
* insert Translation(bodySite ^short, de-DE, Körperstelle)
* insert Translation(bodySite ^short, en-US, Body site)
* insert Translation(bodySite ^definition, de-DE, Anatomische Stelle der Einzelbeobachtung)
* insert Translation(bodySite ^definition, en-US, Anatomical site of observation)
* insert Label(method, Methode, Untersuchungs- oder Bearbeitungsmethode)
* insert Translation(method ^short, de-DE, Methode)
* insert Translation(method ^short, en-US, Method)
* insert Translation(method ^definition, de-DE, Untersuchungs- oder Bearbeitungsmethode)
* insert Translation(method ^definition, en-US, Examination method)
* insert Label(specimen, Probe, Referenz zur untersuchten Probe)
* insert Translation(specimen ^short, de-DE, Probe)
* insert Translation(specimen ^short, en-US, Specimen)
* insert Translation(specimen ^definition, de-DE, Referenz zur untersuchten Probe)
* insert Translation(specimen ^definition, en-US, Reference to examined specimen)
* insert Label(hasMember, Zugehöhrige Einzelbeobachtung, Zum Untersuchungs-/Beobachtungspanel zugehörige Beobachtung / QuestionnaireResponse)
* insert Translation(hasMember ^short, de-DE, Zugehöhrige Einzelbeobachtung)
* insert Translation(hasMember ^short, en-US, Has member)
* insert Translation(hasMember ^definition, de-DE, Zum Untersuchungs-/Beobachtungspanel zugehörige Beobachtung / QuestionnaireResponse)
* insert Translation(hasMember ^definition, en-US, Observation / QuestionnaireResponse belonging to the examination/observation panel)
* insert Label(derivedFrom, Abgeleitet von, Referenz auf eine Messung / ein Bild / eine QuestionnaireResponse / ein Dokument von dem die Beobachtung abgeleitet wurde)
* insert Translation(derivedFrom ^short, de-DE, Abgeleitet von)
* insert Translation(derivedFrom ^short, en-US, Derived from)
* insert Translation(derivedFrom ^definition, de-DE, Referenz auf eine Messung / ein Bild / eine QuestionnaireResponse / ein Dokument von dem die Beobachtung abgeleitet wurde)
* insert Translation(derivedFrom ^definition, en-US, Reference to a measurement / image / QuestionnaireResponse / document from which the observation was derived)

* category contains section-type 1..1 MS
* insert Label(category[section-type], Beobachtungsberichtsabschnitt, Typ des Beobachtungsberichtsabschnitts)
* insert Translation(category[section-type] ^short, de-DE, Beobachtungsberichtsabschnitt)
* insert Translation(category[section-type] ^short, en-US, Section type)
* insert Translation(category[section-type] ^definition, de-DE, Typ des Beobachtungsberichtsabschnitts)
* insert Translation(category[section-type] ^definition, en-US, Type of observation report section)
* category[section-type] from mii-vs-patho-section-types-loinc (required)
* value[x] MS
* insert Label(value[x], Wert, Wert der Beobachtung)
* insert Translation(value[x] ^short, de-DE, Wert)
* insert Translation(value[x] ^short, en-US, Value)
* insert Translation(value[x] ^definition, de-DE, Wert der Beobachtung)
* insert Translation(value[x] ^definition, en-US, Value of the observation)
* value[x] only string or Quantity or CodeableConcept or Ratio or Range

//---------------------------------
// Example(s)
//---------------------------------
// Macroscopic Report
//---------------------------------
// Macro Specimen A
/*
Instance: mii-exa-patho-biopsy-site-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Biopsy Site A"
Description: "Biopsy site of Specimen A (1st punch)"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0 
* code.coding = $LOINC#94738-2 "Biopsy site [Anatomy]"
* code.extension.url = $fhir-narrative-link
* code.extension.valueUrl = "#macro-a-biopsy-site-key"
* valueCodeableConcept = $sct-no-ver#716917000 "Right lateral middle peripheral zone of prostate"
* valueCodeableConcept.extension.url = $fhir-narrative-link
* valueCodeableConcept.extension.valueUrl = "#macro-a-biopsy-site-value"
* derivedFrom[+] = Reference(mii-exa-patho-attached-image)
* specimen = Reference(mii-exa-patho-he-stained-slide-prostate)

Instance: mii-exa-patho-tissue-length-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Tissue Length A"
Description: "Tissue length of Specimen A (1st punch)"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0 
* code.coding = $LOINC#44619-5 "Length of tissue core(s)"
* code.extension.url = $fhir-narrative-link
* code.extension.valueUrl = "#macro-a-tissue-length-key"
* valueQuantity.value = 1.2
* valueQuantity.unit = "cm"
* valueQuantity.system = $UCUM 
* valueQuantity.code = #cm
* valueQuantity.extension.url = $fhir-narrative-link
* valueQuantity.extension.valueUrl = "#macro-a-tissue-length-value"
* derivedFrom[+] = Reference(mii-exa-patho-attached-image)
* specimen = Reference(mii-exa-patho-he-stained-slide-prostate)

// Macro Specimen B
Instance: mii-exa-patho-biopsy-site-b
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Biopsy Site B"
Description: "Biopsy site of Specimen B (2nd punch)"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0
* code.coding = $LOINC#94738-2 "Biopsy site [Anatomy]"
* valueCodeableConcept = $sct-no-ver#716934008 "Right apical peripheral zone of prostate"
* derivedFrom[+] = Reference(mii-exa-patho-attached-image)

Instance: mii-exa-patho-tissue-length-b
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Tissue Length B"
Description: "Tissue length of Specimen B (2nd punch)"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0 
* code.coding = $LOINC#44619-5 "Length of tissue core(s)"
* valueQuantity.value = 1.5
* valueQuantity.unit = "cm"
* valueQuantity.system = $UCUM
* valueQuantity.code = #cm 
* derivedFrom[+] = Reference(mii-exa-patho-attached-image)
*/
Instance: mii-exa-patho-tissue-length-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Makroskopie: Länge des Stanzzylinders A (1,2 cm)"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0 
* status = #final
* code.coding = $LOINC#44619-5 "Length of tissue core(s)"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#macro-a-tissue-length-key"
* valueQuantity.value = 1.2
* valueQuantity.unit = "cm"
* valueQuantity.system = $UCUM
* valueQuantity.code = #cm 
//* valueQuantity.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* valueQuantity.extension.valueUrl = "#macro-a-tissue-length-value"
* specimen = Reference(Specimen/mii-exa-patho-prostate-tru-cut-biopsy-sample)
* derivedFrom[+] = Reference(mii-exa-patho-attached-image)

Instance: mii-exa-patho-biopsy-site-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Makroskopie: Entnahmeort der Stanze A (rechte laterale mittlere periphere Zone der Prostata)"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22634-0 
* status = #final
* code.coding = $LOINC#94738-2 "Biopsy site [Anatomy]"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#macro-a-biopsy-site-key"
* valueCodeableConcept = $sct-no-ver#716917000 "Right lateral middle peripheral zone of prostate"
//* valueCodeableConcept.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* valueCodeableConcept.extension.valueUrl = "#macro-a-biopsy-site-value"
* specimen = Reference(Specimen/mii-exa-patho-prostate-tru-cut-biopsy-sample)
// Warum nicht specimen.bodysite?? Bei Pool-specimen fehlt die .bodysite!!

//-------------------------------
// Microscopic Report
//-------------------------------
/*
// Micro Specimen A
Instance: mii-exa-patho-histologic-type-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Histologic Type A"
Description: "[Microscopic Finding] Histologic type of Specimen A"
* status = #final 
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22635-7
* code = $sct-no-ver#371441004 "Histologic type"
* valueCodeableConcept = $sct-no-ver#45410002 "Acinar adenocarcinoma"
* specimen = Reference(mii-exa-patho-he-stained-slide-prostate)

Instance: mii-exa-patho-gleason-pattern-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Gleason Pattern A"
Description: "[Microscopic Finding] Gleason pattern.primary in prostate tumor for Specimen A"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22635-7
* code = $LOINC#44641-9 "Gleason pattern.primary in prostate tumor"
* valueCodeableConcept = $sct-no-ver#369772003 "Gleason Pattern 3"
* specimen = Reference(mii-exa-patho-he-stained-slide-prostate)
*/
Instance: mii-exa-patho-p63-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Mikroskopie: p63-Immunhistochemie an Stanze A, Tumorzellen negativ"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22635-7
* status = #final
* code = $LOINC#101548-6 //"P63 protein [Interpretation] in Blood or Tissue Qualitative"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#micro-a-p63-key"
* valueCodeableConcept = $LOINC#LA11883-8 ///"Not detected"
* valueCodeableConcept.text = "Die Tumorzellen sind negativ für p63"
* specimen = Reference(Specimen/mii-exa-patho-prostate-biopsy-schnitt-p63)

Instance: mii-exa-patho-gleason-pattern-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Mikroskopie: primäres Gleason-Muster 3 in Stanze A"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22635-7
* status = #final
* code = $LOINC#44641-9 //"Gleason pattern.primary in Prostate tumor"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#micro-a-gleason-pattern-key"
* valueCodeableConcept = $sct-no-ver#369772003 //"Gleason Pattern 3"
* specimen = Reference(Specimen/mii-exa-patho-prostate-biopsy-schnitt-HE)

// hier fehlt secondary Gleason Pattern - kann sein dass es bei drei redundant ist


Instance: mii-exa-patho-histologic-type-a
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Mikroskopie: histologischer Typ azinäres Adenokarzinom in Stanze A"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22635-7
* status = #final
* code = $sct-no-ver#371441004 //"Histologic type" // z.B. LOINC Code "presence of Acinar adenocarcinoma"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#micro-a-histologic-type-key"
* valueCodeableConcept = $sct-no-ver#45410002 //"Acinar adenocarcinoma" // hier icd-0-3 morphology?
* specimen = Reference(Specimen/mii-exa-patho-prostate-biopsy-schnitt-HE)

// Negativbesipiel von unauffälliger Stanze!

//-------------------------------
// Diagnostic Conclusion
//-------------------------------
/* Instance: mii-exa-patho-diagnostic-conclusion-1
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Diagnostic Conclusion 1"
Description: "Example for a diagnostic conclusion"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3
* code = $LOINC#59847-4 "Histology and Behavior ICD-O-3 Cancer"
* valueCodeableConcept = $icd-o-3#8140/3 "Adenokarzinom (azinär)"

Instance: mii-exa-patho-diagnostic-conclusion-2
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Diagnostic Conclusion 2"
Description: "Example for diagnostic conclusion"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3 
* code = $LOINC#35266-6 "Gleason score in Specimen Qualitative"
* valueCodeableConcept = $sct-no-ver#57403001 "Gleason grade score 7"

Instance: mii-exa-patho-diagnostic-conclusion-3
InstanceOf: mii-pr-patho-finding
Usage: #example
Title: "MII EXA Patho Diagnostic Conclusion 3"
Description: "Example for diagnostic conclusion"
* status = #final
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3 
* code = $LOINC#94734-1 "Prostate cancer grade group [Score] in Prostate tumor Qualitative"
* valueCodeableConcept = $LOINC#LA9630-0 "Grade 2"
*/
Instance: mii-exa-patho-diagnostic-conclusion-1
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Diagnostische Schlussfolgerung: Morphologie nach ICD-O-3 (8140/3 Adenokarzinom o.n.A.)"
* language = #de
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3
* status = #final
* code = $LOINC#59847-4 //"Histology and Behavior ICD-O-3 Cancer"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink" 
//* code.extension.valueUrl = "#diagnostic-conclusion-icdo-3-key"
* valueCodeableConcept = $icd-o-3|2019#8140/3 "Adenokarzinom o.n.A."
* valueCodeableConcept.text = "Adenokarzinom o.n.A."


Instance: mii-exa-patho-diagnostic-conclusion-2
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Diagnostische Schlussfolgerung: Gleason-Score 6 (3+3)"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3
* status = #final
* code = $LOINC#35266-6 //"Gleason score in Specimen Qualitative"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#diagnostic-conclusion-gleason-score-key"
* valueCodeableConcept = $sct-no-ver#84556003 // "Gleason grade score 6 out of 10 (finding)"

Instance: mii-exa-patho-diagnostic-conclusion-3
InstanceOf: mii-pr-patho-finding
Usage: #example
Description: "Diagnostische Schlussfolgerung: ISUP-Gradgruppe 1"
* meta.profile = "https://www.medizininformatik-initiative.de/fhir/ext/modul-patho/StructureDefinition/mii-pr-patho-finding|2027.0.0"
* category[laboratory-category].coding = $cs-obs-category#laboratory
* category[section-type].coding = $LOINC#22637-3
* status = #final
* code = $LOINC#94734-1 //"Prostate cancer grade group [Score] in Prostate tumor Qualitative"
//* code.extension.url = "http://hl7.org/fhir/StructureDefinition/narrativeLink"
//* code.extension.valueUrl = "#diagnostic-conclusion-isup-grade-group-key"
* valueCodeableConcept = $LOINC#LA30794-4 "ISUP Grade (Grade Group) 1 (Gleason score <=6)"