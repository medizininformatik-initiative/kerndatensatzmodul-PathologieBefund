# Changelog - MII IG Modul Patho v2027.0.0

## Changelog

This page includes translations from the original source language in which the guide was authored. Information on these translations and instructions on how to provide feedback on the translations can be found [here](translationinfo.md).

### 2027.0.0

* `feature` Base Observation (inherited by Section Grouper and Finding): R5 extension `Observation.bodyStructure` as a reference to BodyStructure (#271)
* `feature` DiagnosticReport.conclusionCode: slices per code system (ICD-10-GM, ICD-O-3, SNOMED CT)
* `changed` Composition.section:patho-diagnostic-report 1..* → 0..*; new invariant `mii-patho-comp-1`: section Pathology Diagnostic Report or Diagnostic Conclusion is mandatory
* `changed` Composition.relatesTo.targetIdentifier as Must Support (e.g. prior report from a legacy system)
* `changed` Dependency ISiK 5.1.2 → 6.0.0 (parent of Composition, Bundle and Composition.author)
* `documentation` Finding: link to the HL7 IG Structured Data Capture made version-independent
* `fix` Logical model `mii-lm-patho-logical-model` derives from `Element` instead of `Base`. `Base` exists from FHIR R5 on; dependent modules could not generate a snapshot for the model.
* `documentation` Terminologies: section Staining results added (Finding with specimen reference, IHC/ISH following the module Molecular Tumor Board, signal counts for ISH) (#273)
* `changed` Dependencies Meta and Base module raised to 2027.0.0; Specimen now inherits the profile Bioprobe - Core from the Base module, the dependency on the Biobank module is dropped
* `fix` Examples: SNOMED CT displays changed to the German designations (Gewebeblock-Probe, Gewebeschnitt, Immunhistologische Färbung, Neutral gepuffertes Formalin, Paraffinwachs)
* `changed` ValueSets: SNOMED CT codes are pinned to the German Edition 2026-11-15 (`http://snomed.info/sct/11000274103/version/20261115`), following the [Terminology Version Policy](https://github.com/medizininformatik-initiative/kerndatensatz-meta/wiki/Terminology-Version-Policy) of the core data set; expansions are reproducible. Profiles and instances keep the system URI without a version.
* `fix` Examples: instances with German designations carry `language = de`; ICD-O-3 codings state revision 2019

### 2027.0.0-ballot.rc1

* `documentation` References to the [Prostate Cancer Spec IG](https://bih-cei.github.io/ProstateCancerSpec/index.html) added as a reference example
* `documentation` References to originalText/narrativeLink removed from the section grouper description
* `documentation` Text "one grouper per preparation" removed from all grouper profile pages (#249)
* `documentation` Relationship between examination request, specimen and case added (#250)
* `documentation` Search parameters adjusted for finding/grouper (#248)
* `feature` DiagnosticReport.code: new ValueSet MII_VS_Patho_Report_Code_LOINC, extensible binding (#166)
* `documentation` Examination request: requisition as order group/case (#253)
* `documentation` Specimen: referencing logic of the specimens added (#255)
* `documentation` Grouper: derivedFrom note added (#257)
* `changed` Composition.event corrected (#258)
* `documentation` Scenarios: SDC passage made more precise (#256)
* `documentation` Module description extended: design decisions, synoptic structured reports (#261)
* `documentation` Life-cycle tables brought in line with the updated report-form matrix (#247)
* `feature` Specimen.collection.bodySite: R5 BodyStructure extension (mCode dropped) including prostatectomy and breast example (#259)
* `feature` EU Lab alignment: DiagnosticReport↔Composition extensions and optional Composition section slices (#262, #263)
* `changed` From this version on, the IG is built with the HL7 IG Publisher (previously Simplifier)

### 2026.0.1

* Recommendations on the life cycle of the document "pathology report" added to the page Hierarchy and workflow aspects

### 2026.0.0-ballot

* Grouper cardinality reduced to ..1. Only one grouper of each kind is therefore to be used within one report 
* Corresponding change within the grouper profiles and the DiagnosticReport
 
* Profile PathoBundle added
* VS MII_VS_Patho_Service_Request_Code renamed, extended by LOINC codes and the binding changed from preferred to extensible
* Composition.type and Composition.category - own slices switched to SNOMED CT codes and renamed accordingly 
* MII_VS_Patho_Composition_Type_KDL added for the KDL slice
 
* Update of the IG 
* Names of the profile pages in the IG adjusted
* New page for Patho Bundle
* New page for hierarchies
* English translation of the IG
 
* Update of the example data (among others Specimen)
* Two incorrect codes (substances) removed from the VS MII_VS_Patho_Container_Type_SNOMED_CT
* Update of the MII dependencies
* Update of the external dependencies (e.g. ISiK)
* Specimen.identifier slices (PLAC & FILL) added and .accessionIdentifier cardinality changed from 1.. to 0..
* PathoFinding.value[x] extended by Range

