// ===================================================================
// EXAMPLES - resting 12-lead ECG report, normal sinus rhythm.
// ===================================================================

Instance: patient-example-ecg
InstanceOf: PatientEuCore
Title: "Patient: Example"
Description: "Example of a patient."
Usage: #example
* identifier.system = "http://example.org/fhir/sid/patient-id"
* identifier.value = "ECG-PAT-0001"
* name.family = "Rossi"
* name.given = "Maria"
* gender = #female
* birthDate = "1965-04-12"

Instance: practitioner-example-ecg
InstanceOf: PractitionerEuCore
Title: "Practitioner: Cardiologist"
Description: "Example of a cardiologist reading the ECG."
Usage: #example
* identifier.system = "http://example.org/fhir/sid/practitioner-id"
* identifier.value = "CARD-0042"
* name.family = "Bianchi"
* name.given = "Luca"
* name.prefix = "Dr."

Instance: observation-example-ecg-examination
InstanceOf: Observation
Title: "Observation: Resting 12-lead ECG examination"
Description: "Example of an ECG examination (placeholder, waiting for the ECG Examination Observation profile)."
Usage: #example
* identifier.system = "http://example.org/fhir/sid/ecg-examination"
* identifier.value = "EX-2026-000123"
* status = #final
* category = $observation-category#procedure
* code = $loinc#11524-6 "EKG study"
* subject = Reference(patient-example-ecg)
* effectiveDateTime = "2026-10-20T09:30:00+01:00"
* performer = Reference(practitioner-example-ecg)
* valueString = "Normal ECG"

Instance: diagnosticreport-example-ecg
InstanceOf: DiagnosticReportEcgEu
Title: "DiagnosticReport: ECG Report, normal sinus rhythm"
Description: "Example of a resting 12-lead ECG report."
Usage: #example
* extension[DiagnosticReportCompositionR5].valueReference = Reference(composition-example-ecg)
* identifier.system = "http://example.org/fhir/sid/ecg-report"
* identifier.value = "RPT-2026-000123"
* status = #final
* category[serviceSection] = $v2-0074#EC
* code = $loinc#11524-6 "EKG study"
* subject = Reference(patient-example-ecg)
* effectiveDateTime = "2026-10-20T09:30:00+01:00"
* issued = "2026-10-20T10:15:00+01:00"
* performer = Reference(practitioner-example-ecg)
* resultsInterpreter = Reference(practitioner-example-ecg)
* result = Reference(observation-example-ecg-examination)
* conclusion = "Normal sinus rhythm. Normal ECG."
* extension[comparisonWithPrior].extension[prior].valueIdentifier.system = "http://example.org/fhir/sid/ecg-examination"
* extension[comparisonWithPrior].extension[prior].valueIdentifier.value = "EX-2025-000871"
* extension[comparisonWithPrior].extension[change].valueString = "Unchanged compared with the ECG of 2025-09-14."
* extension[recommendation].valueString = "No further cardiological tests needed."
* presentedForm.contentType = #application/pdf
* presentedForm.url = "http://example.org/ecg/reports/RPT-2026-000123.pdf"
* presentedForm.title = "ECG report (PDF)"

Instance: composition-example-ecg
InstanceOf: CompositionEcgEu
Title: "Composition: ECG Report, normal sinus rhythm"
Description: "Example of the Composition of a resting 12-lead ECG report."
Usage: #example
* extension[diagnosticReport].valueReference = Reference(diagnosticreport-example-ecg)
* identifier.system = "http://example.org/fhir/sid/ecg-report"
* identifier.value = "RPT-2026-000123"
* status = #final
* type = $loinc#11524-6 "EKG study"
* subject = Reference(patient-example-ecg)
* date = "2026-10-20T10:15:00+01:00"
* author = Reference(practitioner-example-ecg)
* title = "ECG Report"
* attester[legalAuthenticator].mode = #legal
* attester[legalAuthenticator].time = "2026-10-20T10:15:00+01:00"
* attester[legalAuthenticator].party = Reference(practitioner-example-ecg)
* section.title = "ECG Report"
* section.code = $loinc#11524-6 "EKG study"
* section.text.status = #additional
* section.text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Normal sinus rhythm. Normal ECG.</p></div>"
* section.entry = Reference(diagnosticreport-example-ecg)
