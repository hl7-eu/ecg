// ===================================================================
// Extensions for the elements of EHDSECGReport.body.conclusion
// that have no FHIR R4 DiagnosticReport equivalent.
// ===================================================================

Extension: EcgComparisonWithPrior
Id: ecg-comparison-with-prior
Title: "ECG Comparison with Prior"
Description: "Comparison of the reported ECG with a previous ECG examination. Realises EHDSECGReport.body.conclusion.comparisonWithPrior."
Context: DiagnosticReport
* insert SetFmmAndStatusRule ( 0, draft )
* extension contains
    prior 0..1 and
    change 1..1
* extension[prior] ^short = "Previous examination (link)"
* extension[prior] ^definition = "Identifier of the previous ECG examination. Always an external link."
* extension[prior].value[x] only Identifier
* extension[change] ^short = "Change"
* extension[change] ^definition = "unchanged, changed (+ description)."
* extension[change].value[x] only CodeableConcept or string


Extension: EcgRecommendation
Id: ecg-recommendation
Title: "ECG Recommendation"
Description: "Recommendations of the reporting physician (further tests, follow-up). Realises EHDSECGReport.body.conclusion.recommendation."
Context: DiagnosticReport
* insert SetFmmAndStatusRule ( 0, draft )
* value[x] only string
