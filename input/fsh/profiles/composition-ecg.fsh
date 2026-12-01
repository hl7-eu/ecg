// ===================================================================
// Composition: ECG Report
// Document-level part of the EHDSECGReport logical model (header),
// following the pattern of the HL7 Europe Laboratory Report.
// The structured content is in DiagnosticReportEcgEu.
// ===================================================================

Profile: CompositionEcgEu
Parent: CompositionEuCore
Id: composition-eu-ecg
Title: "Composition: ECG Report (EU)"
Description: "Clinical document used to represent an Electrocardiogram (ECG) Report for the purpose of this guide. It realises the document header of the EHDSECGReport logical model."
* insert SetFmmAndStatusRule ( 0, draft )
* . ^short = "ECG Report composition"

* extension[diagnosticReport] 1..1 MS
* extension[diagnosticReport] ^short = "The ECG Report DiagnosticReport"
* extension[diagnosticReport].valueReference only Reference(DiagnosticReportEcgEu)
* extension[diagnosticReport].valueReference 1..1

* identifier MS
* identifier ^short = "Report identifier (EHDSECGReport.header.identifier). SHALL be equal to one of the DiagnosticReport identifiers"
* status MS
* type MS
* type from ECGDocumentTypeVS (preferred)
* type ^short = "Type of ECG report (EHDSECGReport.header.documentType)"
* subject MS
* subject only Reference(PatientEuCore)
* date MS
* date ^short = "Date of the report (EHDSECGReport.header.date)"
* author MS
* author ^short = "Author(s) of the report (EHDSECGReport.header.author[x]). A device-only author means an unconfirmed machine report"
* title MS
* title ^short = "ECG Report (EHDSECGReport.header.documentTitle)"
* attester MS
* attester ^short = "Attestation and legal authentication (EHDSECGReport.header.attestation, .legalAuthentication)"
* custodian MS
* custodian ^short = "Custodian (EHDSECGReport.header.custodian)"
* event MS
* event.code from ECGExaminationKindVS (extensible)
* event.code ^short = "Examination kind(s) covered, for search (EHDSECGReport.header.eventType)"
* event.period ^short = "Period covered (EHDSECGReport.header.period)"


Mapping: CompositionEcgEu-to-EHDSECGReport
Source: CompositionEcgEu
Target: "http://hl7.eu/fhir/ecg/StructureDefinition/EHDSECGReport"
Id: EHDSECGReport-composition
Title: "ECG report model (EHDSECGReport)"
Description: "Mapping of the Composition: ECG Report (EU) profile to the EHDSECGReport logical model. The structured content is mapped in DiagnosticReportEcgEu."
* -> "EHDSECGReport.header"
* identifier -> "header.identifier"
* status -> "header.status"
* type -> "header.documentType"
* subject -> "header.subject"
* date -> "header.date"
* author -> "header.author[x]"
* title -> "header.documentTitle"
* attester -> "header.attestation, header.legalAuthentication"
* custodian -> "header.custodian"
* event.code -> "header.eventType"
* event.period -> "header.period"
* language -> "header.language"
* extension[version] -> "header.version"
