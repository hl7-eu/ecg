// ===================================================================
// STARTER PROFILE - placeholder to bootstrap the IG build.
// Replace / extend with the profiles agreed by the ECG Report project.
// ===================================================================

Profile: DiagnosticReportEcgEu
Parent: DiagnosticReport
Id: diagnosticreport-eu-ecg
Title: "DiagnosticReport: ECG Report (EU)"
Description: "This profile defines how to represent an Electrocardiogram (ECG) Report in HL7 FHIR for the purpose of this guide."
* insert SetFmmAndStatusRule ( 0, draft )
* status MS
* code MS
* code = $loinc#11524-6 // "EKG study"
* subject 1.. MS
* subject only Reference($patient-eu-core)
* effective[x] MS
* issued MS
* performer MS
* result MS
* conclusion MS
* conclusionCode MS
* presentedForm MS
