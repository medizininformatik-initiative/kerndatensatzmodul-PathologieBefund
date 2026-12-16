// -----------------------------------------------------------------------------
// Externe Hilfs-Beispielressourcen
// Werden aus den Patho-Beispielen referenziert (subject/performer/encounter/...).
// Ohne diese Instanzen laufen die Referenzen ins Leere und der IG-Publisher-
// Narrative-Renderer bricht ab (NPE in DiagnosticReportRenderer.populateSubjectSummary).
// -----------------------------------------------------------------------------

// ---------- Patient ----------
Instance: mii-exa-patho-patient-12345
InstanceOf: Patient
Usage: #example
Description: "Fiktiver Patient (Max Mustermann, geb. 1959), Subjekt der Prostata-Beispiele"
* name.family = "Mustermann"
* name.given = "Max"
* gender = #male
* birthDate = "1959-08-24"

Instance: mii-exa-patho-patient-34545
InstanceOf: Patient
Usage: #example
Description: "Fiktive Patientin (Erika Musterfrau, geb. 1962), Subjekt des Mamma-Beispiels und der Beispiel-Composition"
* name.family = "Musterfrau"
* name.given = "Erika"
* gender = #female
* birthDate = "1962-03-11"

// ---------- Practitioner ----------
Instance: mii-exa-patho-practitioner-2346545
InstanceOf: Practitioner
Usage: #example
Description: "Befundende Pathologin: Performer des Befundberichts, Autorin der Composition"
* name.family = "Schnitt"
* name.given = "Sabine"

Instance: mii-exa-patho-practitioner-765879
InstanceOf: Practitioner
Usage: #example
Description: "Pathologe als rechtlich verantwortlicher Attester der Composition"
* name.family = "Färber"
* name.given = "Frank"

Instance: mii-exa-patho-practitioner-34456
InstanceOf: Practitioner
Usage: #example
Description: "Einsendender Urologe, Auftraggeber (requester) des Untersuchungsauftrags"
* name.family = "Urban"
* name.given = "Ulrich"

Instance: mii-exa-patho-practitioner-21234
InstanceOf: Practitioner
Usage: #example
Description: "Pathologe beim Zuschnitt, erstellt den Gewebeblock"
* name.family = "Makro"
* name.given = "Martin"

Instance: mii-exa-patho-practitioner-1234
InstanceOf: Practitioner
Usage: #example
Description: "MTL im Labor, fertigt den p63-Immunschnitt an"
* name.family = "Labor"
* name.given = "Lena"

// ---------- Encounter ----------
Instance: mii-exa-patho-encounter-12345
InstanceOf: Encounter
Usage: #example
Description: "Stationärer Fall, in dem der Prostata-Befundbericht erstellt wurde"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#IMP "inpatient encounter"
* subject = Reference(Patient/mii-exa-patho-patient-12345)

Instance: mii-exa-patho-encounter-34555
InstanceOf: Encounter
Usage: #example
Description: "Ambulanter Fall der Beispiel-Composition"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#AMB "ambulatory"
* subject = Reference(Patient/mii-exa-patho-patient-34545)

Instance: mii-exa-patho-encounter-87687
InstanceOf: Encounter
Usage: #example
Description: "Stationärer Fall, aus dem der Untersuchungsauftrag gestellt wurde"
* status = #finished
* class = http://terminology.hl7.org/CodeSystem/v3-ActCode#IMP "inpatient encounter"
* subject = Reference(Patient/mii-exa-patho-patient-12345)

// ---------- Organization ----------
Instance: mii-exa-patho-organization-12345
InstanceOf: Organization
Usage: #example
Description: "Institut für Pathologie als befundende Einrichtung"
* name = "Institut für Pathologie"

Instance: mii-exa-patho-organization-123456
InstanceOf: Organization
Usage: #example
Description: "Klinikum Musterstadt, verwahrende Einrichtung (custodian) der Composition"
* name = "Klinikum Musterstadt"
