// ===================================================================
// STARTER EXAMPLES - placeholders to bootstrap the IG build.
// ===================================================================

Instance: patient-example-ecg
InstanceOf: $patient-eu-core
Title: "Patient: Example"
Description: "Example of a patient."
Usage: #example
* identifier.system = "http://example.org/fhir/sid/patient-id"
* identifier.value = "ECG-PAT-0001"
* name.family = "Rossi"
* name.given = "Maria"
* gender = #female
* birthDate = "1965-04-12"

Instance: diagnosticreport-example-ecg
InstanceOf: DiagnosticReportEcgEu
Title: "DiagnosticReport: ECG Report, normal sinus rhythm"
Description: "Example of a resting 12-lead ECG report."
Usage: #example
* status = #final
* code = $loinc#11524-6 "EKG study"
* subject = Reference(patient-example-ecg)
* effectiveDateTime = "2026-10-20T09:30:00+01:00"
* issued = "2026-10-20T10:15:00+01:00"
* conclusion = "Normal sinus rhythm. Normal ECG."
