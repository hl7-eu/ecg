// Annex A.5 and A.6 of the ESC EHDS ECG Standard working draft v0.6.

Logical: EHDSECGDerivedResult
Parent: EHDSObservation
Id: EHDSECGDerivedResult
Title: "ECG derived result model"
Description: "One envelope for measurements, diagnostic statements, AI inferences and other derived biomarkers. The meaning of a non-standard result lives in a versioned definition (EHDSECGBiomarkerDefinition). Typical Core uses: the global measurement set (type measurement-set, one component per LOINC measurement) and the diagnostic statement set (type statement-set, one component per SNOMED CT finding)."
Characteristics: #can-be-target
* obeys ecg-id-1 and ecg-fsh-1 and ecg-dr-1 and ecg-dr-2 and ecg-dr-3 and ecg-dr-4 and ecg-dr-5 and ecg-dr-6 and ecg-dr-7 and ecg-dr-8 and ecg-dr-9 and ecg-dr-10 and ecg-dr-11 and ecg-dr-12 and ecg-dr-13 and ecg-dr-14 and ecg-dr-15 and ecg-dr-16 and ecg-dr-17 and ecg-dr-18 and ecg-dr-19 and ecg-dr-20 and ecg-dr-21

// Inherited elements, constrained
* header.identifier 1..*
* header.identifier ^short = "[C] Needed for links"
// header.status: inherited. preliminary, final, amended, cancelled, entered-in-error
* type 1..1
* type from ECGDerivedResultTypeVS (extensible)
* type ^short = "[C] What is reported: LOINC measurement, SNOMED CT finding, or a code of the ESC registry"
* observationDate[x] 1..1
* observationDate[x] only dateTime or Period
* observationDate[x] ^short = "[C] Date of the ECG the result applies to (not of the computation)"
* result.value[x] only Quantity or CodeableConcept or Range or Ratio or string
* result.value[x] ^short = "[C] Constrained to the types the definition allows (ecg-dr-2). Probabilities: Quantity with UCUM 1 or %"
* result.dataAbsentReason from ECGDataAbsentReasonVS (extensible)
* result.dataAbsentReason ^short = "[C] Adds out-of-validated-domain, insufficient-signal-quality, missing-input"
// result.uncertainty: inherited [A]. Use only when a dispersion value is available
* method ^short = "[C] E.g. QTc correction formula or measurement method (ecg-dr-7, ecg-dr-8)"
// component: inherited. Several results of one run: measurement set, statement set, multi-label classification

// New elements
* category 1..* CodeableConcept "[C] Category" "measurement, interpretation-statement, ai-inference, signal-quality, serial-comparison, aggregate, explanation, latent-representation, generated-text."
* category from ECGDerivedResultCategoryVS (extensible)
* definition 0..1 canonical "[A] Versioned definition" "Required for ai-inference, latent-representation and generated-text (ecg-dr-1). Always versioned url|version (ecg-dr-10)."
// definition: canonical of an EHDSECGBiomarkerDefinition (a logical model cannot be a canonical targetProfile)
* result.extendedValue[x] 0..1 boolean or integer or SampledData or EHDSAttachment "[C] Extended value" "Result types that EHDSObservation does not allow (signals, embeddings, attachments). Mutually exclusive with result.value[x] (ecg-fsh-1). To be merged into result.value[x] if Xt-EHR widens the inherited choice."
* result.confidenceInterval 0..1 Base "[A] Confidence or prediction interval" "Without requiring a dispersion value."
* result.confidenceInterval.interval 1..1 Range "[A] Lower and upper bounds" "Lower and upper bounds."
* result.confidenceInterval.level 1..1 decimal "[A] Level of the interval" "Strictly between 0 and 1, e.g. 0.95 (ecg-dr-17)."
* decision 0..* Base "[A] Thresholded decision" "For probabilistic outputs."
* decision.value 1..1 CodeableConcept "[A] Decision" "E.g. screen-positive / screen-negative, or the target condition."
* decision.threshold 1..1 Quantity "[A] Threshold applied" "Threshold applied."
* decision.operatingPoint 0..1 CodeableConcept "[A] Operating point" "E.g. high-sensitivity, high-specificity, as declared in the definition."
* horizon 0..1 Duration "[A] Prediction horizon" "Present if and only if the definition's outputKind is risk-at-horizon, and equal to the definition's horizon (ecg-dr-4)."
* horizon.code from ECGDurationUnitVS (required)
* anchor 0..1 Base "[C] Part of the signal the result applies to" "Absent = whole examination."
* anchor.recording 1..1 Identifier "[C] Link to the recording" "Link to the recording."
* anchor.interval[x] 0..1 Range or Period "[C] Interval" "Relative interval from the recording start (Range in UCUM ms), or absolute period; within the linked recording (ecg-dr-16)."
* anchor.lead 0..* CodeableConcept "[C] Lead" "Lead."
* anchor.lead from ECGLeadVS (extensible)
* anchor.beat[x] 0..1 CodeableConcept or integer "[C] Beat" "Representative beat, or beat index."
* input 0..* Base "[A] Inputs of the computation" "Refines derivedFrom[x]."
* input.role 1..1 CodeableConcept "[A] Role" "index-ecg, comparison-ecg, annotation-set, clinical-covariate, upstream-result, image-source."
* input.role from ECGInputRoleVS (extensible)
* input.reference 0..1 Identifier "[A] Link to the input used" "Examination, recording, annotation set, derived result, clinical observation or the patient. Exactly one of reference and attachment (ecg-dr-12)."
* input.datum 0..1 CodeableConcept "[A] Element of the target used" "When the target holds several (e.g. LOINC 30525-0 age)."
* input.attachment 0..1 EHDSAttachment "[A] Input that is a file" "E.g. the image a signal was reconstructed from."
* input.contentHash 0..1 string "[A] SHA-256 of the input processed" "SHA-256 of the input actually processed."
* algorithm 0..1 EHDSECGAlgorithm "[C] Algorithm that produced the result" "Required, with its version, for ai-inference, latent-representation and generated-text (ecg-dr-1); when available for any other machine-generated result. With useTier = clinical-regulated, regulatoryStatus is required (ecg-dr-11)."
* executedAt 0..1 dateTime "[A] Date of computation" "Required with algorithm for ai-inference."
* executionContext 0..1 CodeableConcept "[A] Execution context" "on-device, on-premises, cloud, secure-processing-environment."
* executionContext from ECGExecutionContextVS (extensible)
* executionManifest 0..1 Base "[A] Execution manifest" "Versioned description of the complete execution: pre-processing, model and weights, calibration, post-processing, and for generative models the instructions and context used. Aligned with HL7 AI Transparency on FHIR."
* executionManifest.attachment 1..1 EHDSAttachment "[A] The manifest" "With its content as data or a URL (ecg-dr-19)."
* executionManifest.contentHash 0..1 string "[A] SHA-256 of the manifest" "Recommended; required to match inline content (ecg-dr-21)."
* applicability 0..1 Base "[A] Run-time applicability check" "Run-time applicability check."
* applicability.status 1..1 CodeableConcept "[A] Applicability status" "in-domain, out-of-domain, not-evaluated, indeterminate."
* applicability.status from ECGApplicabilityStatusVS (required)
* applicability.signalQuality 0..1 Identifier "[A] Link to a signal-quality result" "Link to a signal-quality result."
* applicability.sourceIsDigitizedImage 0..1 boolean "[A] Signal reconstructed from paper or PDF" "Input signal reconstructed from paper or PDF."
* useTier 0..1 CodeableConcept "[C] Intended use of the result" "clinical-regulated, clinical-non-device, investigational, research-only. Required whenever the result or a component refers to a definition (ecg-dr-9), and for ai-inference. Does not grant any right to access or reuse data."
* useTier from ECGUseTierVS (extensible)
* review 0..* Base "[C] Human oversight" "The automatic output is not overwritten; a correction is a new result."
* review.status 1..1 CodeableConcept "[C] Review status" "not-reviewed, accepted, modified, rejected."
* review.status from ECGReviewStatusVS (extensible)
* review.reviewer 0..1 EHDSHealthProfessional "[C] Reviewer" "Required when status is not not-reviewed (ecg-dr-13)."
* review.datetime 0..1 dateTime "[C] Date of review" "Required when status is not not-reviewed, unless datetimeAbsentReason is given (ecg-dr-13)."
* review.datetimeAbsentReason 0..1 CodeableConcept "[C] Why the review date is unknown" "E.g. not provided by a historical or research source."
* review.datetimeAbsentReason from ECGDataAbsentReasonVS (extensible)
* review.replacement 0..1 Identifier "[C] Link to the corrected result" "When status = modified; a different object from the reviewed one (ecg-dr-6)."
* review.comment 0..1 string "[C] Comment" "Comment."
* explanation[x] 0..* Identifier or SampledData or EHDSAttachment "[A] Explainability output" "E.g. saliency per lead, or link to an annotation set."
* component.lead 0..* CodeableConcept "[C] Lead the component applies to" "Per-lead measurements."
* component.lead from ECGLeadVS (extensible)
* component.method 0..1 CodeableConcept "[C] Method" "E.g. QTc formula."
* component.method from ECGQTcFormulaVS (extensible)
* component.measurementBasis 0..1 CodeableConcept "[C] Measurement basis" "Representative (median) beat, mean over the recording, single beat."
* component.measurementBasis from ECGMeasurementBasisVS (extensible)
* component.definition 0..1 canonical "[A] Per-component definition, versioned" "Checked as a result is checked against its own definition (ecg-dr-2, -3, -4, -10); its governance tier constrains useTier (ecg-dr-9)."
// component.definition: canonical of an EHDSECGBiomarkerDefinition (a logical model cannot be a canonical targetProfile)
* component.decision 0..* Base "[A] Per-component thresholded decision" "Same structure as decision."
* component.decision.value 1..1 CodeableConcept "[A] Decision" "E.g. screen-positive / screen-negative."
* component.decision.threshold 1..1 Quantity "[A] Threshold applied" "Threshold applied."
* component.decision.operatingPoint 0..1 CodeableConcept "[A] Operating point" "As declared in the definition."
* component.horizon 0..1 Duration "[A] Per-component prediction horizon" "Same rule and unit binding as horizon (ecg-dr-4)."
* component.horizon.code from ECGDurationUnitVS (required)
* labelProvenance 0..1 CodeableConcept "[C] Label provenance" "When the result serves as a label for research: automatic, physician reading, over-reading, second reading, adjudicated, outcome-derived."
* labelProvenance from ECGLabelProvenanceVS (extensible)
* component.labelProvenance 0..1 CodeableConcept "[C] Label provenance per component" "Same, per component."
* component.labelProvenance from ECGLabelProvenanceVS (extensible)
* component.certainty 0..1 decimal "[C] Certainty" "Certainty stated by the author for this component, between 0 and 1 (ecg-dr-14)."


Logical: EHDSECGAnnotationSet
Parent: EHDSDataSet
Id: EHDSECGAnnotationSet
Title: "ECG annotation set model"
Description: "Time-anchored annotations. One set = one author (algorithm or person) at one time, as in the HL7 aECG annotationSet, SCP-ECG section 18 and the DICOM Waveform Annotation SR."
Characteristics: #can-be-target
* obeys ecg-id-1 and ecg-dr-13 and ecg-dr-19 and ecg-dr-20 and ecg-dr-21 and ecg-ann-1 and ecg-ann-2 and ecg-ann-3 and ecg-ann-4 and ecg-ann-5 and ecg-ann-6

* header.identifier 1..*
* header.identifier ^short = "[A] Needed for links"
* header.author[x] 1..1
* header.author[x] only EHDSHealthProfessional or EHDSDevice
* header.author[x] ^short = "[A] One set = one author"
* header.date 1..1
* header.date ^short = "[A] Date of creation of the set"

* recording 1..1 Identifier "[A] Link to the annotated recording" "Link to the annotated recording."
* algorithm 0..1 EHDSECGAlgorithm "[A] Algorithm that produced the set" "With its version. Required when the author is a device (ecg-ann-6)."
* executionManifest 0..1 Base "[A] Execution manifest" "As in EHDSECGDerivedResult."
* executionManifest.attachment 1..1 EHDSAttachment "[A] The manifest" "With its content as data or a URL (ecg-dr-19)."
* executionManifest.contentHash 0..1 string "[A] SHA-256 of the manifest" "Required to match inline content (ecg-dr-21)."
* useTier 0..1 CodeableConcept "[A] Intended use" "As in EHDSECGDerivedResult."
* useTier from ECGUseTierVS (extensible)
* review 0..* Base "[A] Human oversight" "Same structure and rules as EHDSECGDerivedResult.review; review.replacement links to a corrected annotation set (ecg-ann-1)."
* review.status 1..1 CodeableConcept "[A] Review status" "not-reviewed, accepted, modified, rejected."
* review.status from ECGReviewStatusVS (extensible)
* review.reviewer 0..1 EHDSHealthProfessional "[A] Reviewer" "Required when status is not not-reviewed (ecg-dr-13)."
* review.datetime 0..1 dateTime "[A] Date of review" "Required when status is not not-reviewed, unless datetimeAbsentReason is given."
* review.datetimeAbsentReason 0..1 CodeableConcept "[A] Why the review date is unknown" "Why the review date is unknown."
* review.datetimeAbsentReason from ECGDataAbsentReasonVS (extensible)
* review.replacement 0..1 Identifier "[A] Link to the corrected annotation set" "When status = modified (ecg-ann-1)."
* review.comment 0..1 string "[A] Comment" "Comment."
* annotation 0..* Base "[A] Inline events" "Inline events (short recordings)."
* annotation.code 1..1 CodeableConcept "[A] Annotation code" "Wave boundary, beat class, episode, artefact."
* annotation.code from ECGAnnotationVS (extensible)
* annotation.onset[x] 1..1 decimal or dateTime "[A] Onset" "ms from recording start (>= 0), or absolute time. Within the recording (ecg-ann-5)."
* annotation.end[x] 0..1 decimal or dateTime "[A] End" "Absent for a fiducial point. Same type as onset[x], not before it (ecg-ann-2), within the recording (ecg-ann-5)."
* annotation.lead 0..* CodeableConcept "[A] Lead" "Absent = all leads."
* annotation.lead from ECGLeadVS (extensible)
* annotation.value[x] 0..1 Quantity or CodeableConcept "[A] Value" "Optional value."
* annotation.confidence 0..1 decimal "[A] Confidence" "Between 0 and 1 (ecg-ann-4)."
* annotation.localId 0..1 string "[A] Local id" "Unique within the set (ecg-ann-3)."
* annotation.parent 0..1 string "[A] Parent annotation" "localId of an existing annotation of the same set: wave -> beat -> episode (ecg-ann-3)."
* bulkPayload 0..1 EHDSAttachment "[A] Annotations in an external format" "Long recordings: DICOM Waveform Annotation SR, WFDB annotations, or a tabular format to be specified."
* bulkPayloadContentHash 0..1 string "[A] SHA-256 of bulkPayload" "SHA-256 of bulkPayload."
* summary 0..* Identifier "[A] Links to aggregates" "Links to the aggregates computed from the set (AF burden, event counts), which are derived results of the examination."
