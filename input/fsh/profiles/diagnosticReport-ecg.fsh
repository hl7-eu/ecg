// ===================================================================
// DiagnosticReport: ECG Report
// Realises the EHDSECGReport logical model (header and body), following
// the pattern of the HL7 Europe Laboratory Report: the report is a
// document Bundle with a Composition (CompositionEcgEu) and this
// DiagnosticReport, linked to each other.
// Document-level elements with no DiagnosticReport equivalent
// (title, attestation, legal authentication, custodian, event) are in
// CompositionEcgEu.
// ===================================================================

Profile: DiagnosticReportEcgEu
Parent: DiagnosticReportEuCore
Id: diagnosticreport-eu-ecg
Title: "DiagnosticReport: ECG Report (EU)"
Description: "This profile defines how to represent an Electrocardiogram (ECG) Report in HL7 FHIR for the purpose of this guide. It realises the EHDSECGReport logical model."
* insert SetFmmAndStatusRule ( 0, draft )
* obeys eu-ecg-dr-1
* . ^short = "ECG Report DiagnosticReport"

// --- Link to the Composition (EU Core R5 cross-version extension)
* extension[DiagnosticReportCompositionR5] MS
* extension[DiagnosticReportCompositionR5] ^short = "Associated ECG Report Composition"
* extension[DiagnosticReportCompositionR5].valueReference only Reference(CompositionEcgEu)

// --- Header
* identifier 1..* MS
* identifier ^short = "Report identifier (EHDSECGReport.header.identifier)"
* status MS
* category MS
* category ^slicing.discriminator.type = #pattern
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category contains serviceSection 0..1 MS
* category[serviceSection] = $v2-0074#EC
* category[serviceSection] ^short = "Diagnostic service section: Electrocardiac"
* code MS
* code from ECGDocumentTypeVS (preferred)
* code ^short = "Type of ECG report. Preferred: LOINC 11524-6 EKG study; 98857-6 for stress tests (EHDSECGReport.header.documentType)"
* subject 1..1 MS
* subject only Reference(PatientEuCore)
* effective[x] MS
* effective[x] ^short = "Clinically relevant time of the ECG (date of the examination(s))"
* issued 1..1 MS
* issued ^short = "Date of the report (EHDSECGReport.header.date)"
* performer MS
* performer ^short = "Responsible for the report (EHDSECGReport.header.author[x]). A device-only author is conveyed by Composition.author"
* resultsInterpreter MS
* resultsInterpreter ^short = "Physician who over-read and confirmed the report (EHDSECGReport.header.attestation)"

// --- Body: order information
* basedOn MS
* basedOn only Reference(ServiceRequest)
* basedOn ^short = "Order the report responds to (EHDSECGReport.body.orderInformation)"

// --- Body: supporting information (clinical context)
* extension contains $workflow-supportingInfo named supportingInformation 0..* MS
* extension[supportingInformation] ^short = "Clinical context relevant to the interpretation (EHDSECGReport.body.supportingInformation)"
* extension[supportingInformation] ^definition = "Symptoms, relevant conditions, medications affecting the ECG, implanted cardiac devices, vital signs at the time of recording, and other supporting information."

// --- Body: examinations
* result 1..* MS
* result only Reference(Observation)
* result ^short = "ECG examination(s) reported (EHDSECGReport.body.examination)"
* result ^comment = "To be restricted to the ECG Examination Observation profile, when available."

// --- Body: conclusion
* conclusion 1..1 MS
* conclusion ^short = "Narrative conclusion (EHDSECGReport.body.conclusion.text)"
* conclusionCode MS
* conclusionCode from ECGFindingVS (extensible)
* conclusionCode ^short = "Overall conclusion and coded diagnostic statements (EHDSECGReport.body.conclusion.overall and .finding)"
* conclusionCode ^binding.extension[0].url = "http://hl7.org/fhir/tools/StructureDefinition/additional-binding"
* conclusionCode ^binding.extension[=].extension[0].url = "key"
* conclusionCode ^binding.extension[=].extension[=].valueId = "overall-conclusion"
* conclusionCode ^binding.extension[=].extension[+].url = "purpose"
* conclusionCode ^binding.extension[=].extension[=].valueCode = #extensible
* conclusionCode ^binding.extension[=].extension[+].url = "valueSet"
* conclusionCode ^binding.extension[=].extension[=].valueCanonical = Canonical(ECGOverallConclusionVS)
* conclusionCode ^binding.extension[=].extension[+].url = "documentation"
* conclusionCode ^binding.extension[=].extension[=].valueMarkdown = "The overall conclusion of the report (normal, otherwise normal, borderline, abnormal, non-diagnostic) is conveyed as one of the conclusion codes."
* extension contains EcgComparisonWithPrior named comparisonWithPrior 0..1 MS
* extension[comparisonWithPrior] ^short = "Comparison with a previous ECG (EHDSECGReport.body.conclusion.comparisonWithPrior)"
* extension contains EcgRecommendation named recommendation 0..1 MS
* extension[recommendation] ^short = "Recommendations (EHDSECGReport.body.conclusion.recommendation)"

// --- Renderings and attachments
* presentedForm 1..* MS
* presentedForm ^short = "Human-readable rendering of the full report including the tracing (PDF/A recommended) (EHDSECGReport.presentedForm)"
* media MS
* media ^short = "Other attached documents (EHDSECGReport.attachments)"

// --- Not used for an ECG report
* specimen 0..0
* imagingStudy ^comment = "May reference the DICOM study holding the ECG waveform, when the signal is exchanged through the imaging infrastructure."


Invariant: eu-ecg-dr-1
Description: "Each rendering of the report carries its content, as data or a URL (realises ecg-rep-4)."
Severity: #error
Expression: "presentedForm.all(data.exists() or url.exists())"


Mapping: DiagnosticReportEcgEu-to-EHDSECGReport
Source: DiagnosticReportEcgEu
Target: "http://hl7.eu/fhir/ecg/StructureDefinition/EHDSECGReport"
Id: EHDSECGReport-diagnosticreport
Title: "ECG report model (EHDSECGReport)"
Description: "Mapping of the DiagnosticReport: ECG Report (EU) profile to the EHDSECGReport logical model. Document-level elements are mapped in CompositionEcgEu."
* -> "EHDSECGReport"
* identifier -> "header.identifier"
* status -> "header.status"
* code -> "header.documentType"
* subject -> "header.subject"
* issued -> "header.date"
* performer -> "header.author[x]"
* resultsInterpreter -> "header.attestation.attester[x]"
* language -> "header.language"
* basedOn -> "body.orderInformation"
* extension[supportingInformation] -> "body.supportingInformation"
* result -> "body.examination"
* conclusion -> "body.conclusion.text"
* conclusionCode -> "body.conclusion.overall, body.conclusion.finding"
* extension[comparisonWithPrior] -> "body.conclusion.comparisonWithPrior"
* extension[recommendation] -> "body.conclusion.recommendation"
* presentedForm -> "presentedForm"
* media -> "attachments"
