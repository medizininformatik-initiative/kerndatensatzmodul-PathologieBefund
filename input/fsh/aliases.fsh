Alias: $LOINC = http://loinc.org
Alias: $LOINC-VS = http://loinc.org/vs
// Alias: $LOINC-VS = https://fhir.loinc.org/ValueSet
// SNOMED CT: $sct pins the edition bound to this MII CalVer line and is used in
// ValueSet definitions, so that expansions are reproducible. $sct-no-ver is the
// plain system URI for profile patterns and instance codings. v2027.* uses the
// German Edition 2026-11-15, see the Terminology Version Policy:
// https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy
Alias: $sct = http://snomed.info/sct|http://snomed.info/sct/11000274103/version/20261115
Alias: $sct-no-ver = http://snomed.info/sct
Alias: $DICOM = http://dicom.nema.org/resources/ontology/DCM
Alias: $UCUM = http://unitsofmeasure.org
// HL7 Terminology
Alias: $cs-obs-category = http://terminology.hl7.org/CodeSystem/observation-category
Alias: $vs-obs-category = http://terminology.hl7.org/ValueSet/observation-category
Alias: $v2-0203 = http://terminology.hl7.org/CodeSystem/v2-0203
Alias: $v2-0916 = http://terminology.hl7.org/ValueSet/v2-0916
Alias: $v2-0074 = http://terminology.hl7.org/CodeSystem/v2-0074
Alias: $icd-o-3 = http://terminology.hl7.org/CodeSystem/icd-o-3
Alias: $icd10gm = http://fhir.de/CodeSystem/bfarm/icd-10-gm
Alias: $media-type = http://terminology.hl7.org/CodeSystem/media-type 
Alias: $cs-hl7-condition-category = http://terminology.hl7.org/CodeSystem/condition-category
// Biobank Terminologien
Alias: $bio-probenart = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/probenart
Alias: $bio-bodystructure = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/mii-vs-biobank-body-structures-sct
Alias: $bio-icd-o-3 = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/icd-o-3-topography
Alias: $bio-sct-additive = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/ValueSet/additive
Alias: $substance-category = http://terminology.hl7.org/CodeSystem/substance-category
// Profile Canonicals
Alias: $mii-bio-specimencore = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/SpecimenCore
Alias: $mii-bio-additive = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/Substance
Alias: $mii-diag-condition = https://www.medizininformatik-initiative.de/fhir/core/modul-diagnose/StructureDefinition/Diagnose
Alias: $isik-basis-bericht-subsysteme = https://gematik.de/fhir/isik/StructureDefinition/ISiKBerichtSubSysteme
Alias: $isik-person-im-gesundheitsberuf = https://gematik.de/fhir/isik/StructureDefinition/ISiKPersonImGesundheitsberuf
Alias: $isik-basis-bericht-bundle = https://gematik.de/fhir/isik/StructureDefinition/ISiKBerichtBundle
// Extensions
Alias: $bio-entnahmeprozedur = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/Entnahmeprozedur
Alias: $bio-temperaturbedingungen = https://www.medizininformatik-initiative.de/fhir/ext/modul-biobank/StructureDefinition/Temperaturbedingungen
Alias: $fhir-original-text = http://hl7.org/fhir/StructureDefinition/originalText
Alias: $fhir-narrative-link = http://hl7.org/fhir/StructureDefinition/narrativeLink
Alias: $fhir-version-number = http://hl7.org/fhir/StructureDefinition/composition-clinicaldocument-versionNumber
Alias: $fhir-data-absent-reason = http://hl7.org/fhir/StructureDefinition/data-absent-reason
Alias: $fhir-capabilitystatement-expectation = http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation
Alias: $fhir-workflow-related-artifact = http://hl7.org/fhir/StructureDefinition/workflow-relatedArtifact
// Cross-Version-Extension R5: Specimen.collection.bodySite als Reference(BodyStructure)
Alias: $r5-specimen-collection-bodysite = http://hl7.org/fhir/5.0/StructureDefinition/extension-Specimen.collection.bodySite
Alias: $r5-observation-bodystructure = http://hl7.org/fhir/5.0/StructureDefinition/extension-Observation.bodyStructure
// DiagnosticReport <-> Composition Verknuepfung (Angleichung an HL7 EU Lab Report)
Alias: $r5-diagnosticreport-composition = http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition
Alias: $eu-composition-diagnosticreport = http://hl7.eu/fhir/extensions/StructureDefinition/composition-diagnosticReportReference