// Annex A.2, A.2.1 and A.2.2 of the ESC EHDS ECG Standard working draft v0.6.
// Conformance level of each element (C = Core, A = Advanced) is given in the short description.

Logical: EHDSECGReport
Parent: EHDSDocument
Id: EHDSECGReport
Title: "ECG report model"
Description: "The exchangeable unit for the EHDS priority category medical test results (Regulation (EU) 2025/327, art. 14(1)(e)). Sibling of EHDSLaboratoryReport."
Characteristics: #can-be-target
* obeys ecg-rep-1 and ecg-rep-2 and ecg-rep-3 and ecg-rep-4

// Inherited elements, constrained
* header.documentType from ECGDocumentTypeVS (preferred)
* header.documentType ^short = "[C] Type of ECG document. Preferred: LOINC 11524-6 EKG study; 98857-6 for stress tests. Final binding open"
* header.eventType from ECGExaminationKindVS (extensible)
* header.eventType ^short = "[C] Examination kind(s) covered, for search"
// header.author[x]: inherited. A device-only author means an unconfirmed machine report
// header.attestation: inherited. Physician over-reading and confirmation of the report
* presentedForm 1..*
* presentedForm ^short = "[C] Human-readable rendering of the full report including the tracing (PDF/A recommended). Each rendering carries its content, as data or a URL (ecg-rep-4)"

// Body
* body 1..1 Base "[C] Structured content" "Structured content of the ECG report."
* body.orderInformation 0..* Base "[C] Order information" "Same structure as EHDSLaboratoryReport.body.orderInformation."
* body.orderInformation.orderId 0..* Identifier "Order identifier" "Identifier of the order."
* body.orderInformation.orderDateAndTime 0..1 dateTime "Order date and time" "Date and time of the order."
* body.orderInformation.orderPlacer[x] 0..1 EHDSHealthProfessional or EHDSOrganisation "Order placer" "Who placed the order."
* body.orderInformation.orderReason[x] 0..* EHDSCondition or CodeableConcept "Order reason" "Reason for the order."
* body.orderInformation.clinicalQuestion 0..1 string "Clinical question" "Clinical question of the requester."
* body.supportingInformation 0..1 Base "[C] Clinical context relevant to interpretation" "Clinical context relevant to the interpretation of the ECG."
* body.supportingInformation.symptom[x] 0..* EHDSObservation or CodeableConcept "[C] Symptoms at the time of recording" "Palpitations, chest pain, syncope..."
* body.supportingInformation.condition 0..* EHDSCondition "[C] Relevant conditions" "Relevant conditions."
* body.supportingInformation.medication[x] 0..* EHDSMedicationAdministration or CodeableConcept "[C] Medications affecting the ECG" "Antiarrhythmics, QT-prolonging drugs, digoxin. ATC allowed."
* body.supportingInformation.implantedDevice 0..* EHDSDevice "[C] Implanted cardiac device" "Pacemaker, ICD, CRT, ILR."
* body.supportingInformation.pacingMode 0..1 CodeableConcept "[C] Programmed pacing mode" "NBG/NASPE-BPEG code, e.g. DDD."
* body.supportingInformation.vitalSign 0..* EHDSObservation "[C] Vital signs at the time of recording" "Height, weight, blood pressure at the time of recording."
* body.supportingInformation.sexForClinicalUse 0..1 CodeableConcept "[C] Sex for clinical use" "As in EHDSLaboratoryReport (sex-specific reference ranges, e.g. QTc)."
* body.supportingInformation.other 0..* Resource "[A] Other supporting information" "Any other supporting information."
* body.examination 1..* EHDSECGExamination "[C] ECG examination(s) reported" "The ECG examination(s) reported."
* body.conclusion 1..1 Base "[C] Report-level conclusion" "Report-level conclusion."
* body.conclusion.text 1..1 string "[C] Narrative conclusion" "Narrative conclusion as signed by the reporting physician (or as produced by the device if unconfirmed)."
* body.conclusion.overall 0..1 CodeableConcept "[C] Overall conclusion" "normal, otherwise normal, borderline, abnormal, non-diagnostic."
* body.conclusion.overall from ECGOverallConclusionVS (extensible)
* body.conclusion.finding 0..* CodeableConcept "[C] Coded diagnostic statements" "Coded diagnostic statements."
* body.conclusion.finding from ECGFindingVS (extensible)
* body.conclusion.comparisonWithPrior 0..1 Base "[C] Comparison with a previous ECG" "Comparison with a previous ECG."
* body.conclusion.comparisonWithPrior.prior 0..1 Identifier "[C] Previous examination (link)" "Identifier of the previous examination. Always an external link."
* body.conclusion.comparisonWithPrior.change[x] 1..1 CodeableConcept or string "[C] Change" "unchanged, changed (+ description)."
* body.conclusion.recommendation 0..1 string "[C] Recommendations" "Recommendations (further tests, follow-up)."
* attachments 0..* EHDSAttachment "[C] Other attached documents" "Other attached documents."


Logical: EHDSECGResultDocument
Parent: EHDSDocument
Id: EHDSECGResultDocument
Title: "ECG result document model"
Description: "Transports annotations and derived results produced after the ECG was first exchanged (for example an AI analysis of an archived ECG or a later re-reading), without rebuilding the original report. The objects it carries link to the examination and recordings by their durable identifiers (external links)."
Characteristics: #can-be-target
* obeys ecg-rep-1 and ecg-rep-2 and ecg-rep-3 and ecg-rdoc-1 and ecg-rdoc-2 and ecg-rdoc-3

* header.documentType from ECGDocumentTypeVS (extensible)
* header.documentType ^short = "[A] Draft code ecg-result-document"
* presentedForm ^short = "[A] Optional human-readable rendering of the new results"
* body 1..1 Base "[A] Structured content" "Structured content of the result document."
* body.orderInformation 0..* Base "[A] Request for the later analysis or re-reading" "Identifies who requested it. Same structure as EHDSECGReport.body.orderInformation."
* body.orderInformation.orderId 0..* Identifier "Order identifier" "Identifier of the order."
* body.orderInformation.orderDateAndTime 0..1 dateTime "Order date and time" "Date and time of the order."
* body.orderInformation.orderPlacer[x] 0..1 EHDSHealthProfessional or EHDSOrganisation "Order placer" "Who placed the order."
* body.orderInformation.orderReason[x] 0..* EHDSCondition or CodeableConcept "Order reason" "Reason for the order."
* body.orderInformation.clinicalQuestion 0..1 string "Clinical question" "Clinical question of the requester."
* body.basedOn 1..* Base "[A] Examination(s) the results refer to" "The examination(s) the results refer to."
* body.basedOn.examination 1..1 Identifier "[A] Durable identifier of the examination" "External link to the examination."
* body.basedOn.sourceDocument 0..1 Identifier "[A] Document where the examination can be retrieved" "Identifier of a document where the examination can be retrieved."
* body.annotationSet 0..* EHDSECGAnnotationSet "[A] New annotation sets" "Their recording links are external."
* body.result 1..* EHDSECGDerivedResult "[A] New derived results" "Their anchor and input links may be external (ecg-rdoc-1)."


Logical: EHDSECGResearchRecord
Parent: Base
Id: EHDSECGResearchRecord
Title: "ECG research record model"
Description: "Research extraction profile for EHDS secondary use (chapter IV of the Regulation): one record per pseudonymised subject. Shares the semantic core of the care profile, does not require a PDF rendering, and documents what a training or evaluation set needs."
Characteristics: #can-be-target
* obeys ecg-rep-1 and ecg-rep-2 and ecg-res-1

* dataset 1..1 Identifier "Research dataset" "The research dataset the record belongs to."
* subjectPseudonym 1..1 Identifier "Pseudonym of the subject" "Stable within the scope of the data permit, so that successive ECGs of the same person stay linked; the system is specific to that scope."
* sex 0..1 CodeableConcept "Sex" "Sex, when part of the permitted data."
* ageAtFirstExamination 0..1 Quantity "Age at first examination" "UCUM a."
* examination 1..* EHDSECGExamination "Examinations of the subject" "With recordings, annotations and results. presentedForm is not required. header.subject carries the pseudonym (ecg-res-1)."
* covariate 0..* EHDSObservation "Clinical covariates" "Height, weight, blood pressure, conditions, each with a header.identifier so that results can reference them as inputs."
* linkedData 0..* Base "Other linked data" "Other data linked for the analysis (echocardiography, laboratory, outcome events), published elsewhere."
* linkedData.type 1..1 CodeableConcept "What the linked datum is" "A linked datum may be cited as a clinical covariate or an upstream result, and as a comparison ECG when it is an ECG."
* linkedData.type from ECGLinkedDataTypeVS (extensible)
* linkedData.reference 1..1 Identifier "External identifier of the linked object" "Global system. Results of the record may cite it as an input. When resolved, its target suits linkedData.type (ecg-rep-2)."
* linkedData.relativeTime 0..1 Quantity "Time from the first examination" "Time from the first examination of the record, UCUM time unit."
* transformation 0..* Base "Record-level transformations" "Transformations applied to this record beyond the dataset-level ones."
* transformation.type 1..1 CodeableConcept "Transformation type" "Type of transformation."
* transformation.type from ECGTransformationTypeVS (extensible)
* transformation.description 0..1 string "What was done" "What was done."
* transformation.tool 0..1 EHDSDevice "Tool and version" "Tool and version."
* transformation.parameters 0..1 string "Parameters" "Parameters, when they do not compromise pseudonymisation."


Logical: EHDSECGResearchDataset
Parent: Base
Id: EHDSECGResearchDataset
Title: "ECG research dataset model"
Description: "Description of a research dataset, i.e. a set of EHDSECGResearchRecord. The dataset is also described in the health data catalogue with HealthDCAT-AP."
Characteristics: #can-be-target

* identifier 1..1 Identifier "Dataset identifier" "Dataset identifier."
* title 1..1 string "Title" "Title."
* catalogueRecord 0..1 uri "HealthDCAT-AP record" "HealthDCAT-AP record of the dataset in the national or EU health data catalogue."
* dataPermit 0..1 Identifier "Data permit" "Data permit or approval under which the dataset is made available. A use tier does not grant access to data: access is governed by the permit."
* cohortDefinition 1..1 string "Cohort definition" "Which subjects and which examinations constitute the cohort."
* linkageScope 1..1 string "Linkage scope" "Within which scope pseudonyms are stable and records are linked."
* exclusion 0..* Base "Exclusions" "Excluded examinations or subjects."
* exclusion.reason 1..1 CodeableConcept "Reason for exclusion" "Reason for exclusion."
* exclusion.count 1..1 integer "Number excluded" "Number excluded for that reason."
* missingness 0..* Base "Missing values" "Missing values per element."
* missingness.element 1..1 string "Element concerned" "Element concerned."
* missingness.proportion 1..1 decimal "Proportion missing" "Proportion missing, between 0 and 1."
* labelSource 0..* CodeableConcept "Origins of the labels present" "Origins of the labels present."
* labelSource from ECGLabelProvenanceVS (extensible)
* transformation 0..* Base "Transformations applied" "Transformations applied to the dataset."
* transformation.type 1..1 CodeableConcept "Transformation type" "de-identification, date shift, identifier pseudonymisation, resampling, filtering, cropping, lead reconstruction."
* transformation.type from ECGTransformationTypeVS (extensible)
* transformation.description 0..1 string "What was done" "What was done."
* transformation.tool 0..1 EHDSDevice "Tool and version" "Tool and version."
* transformation.parameters 0..1 string "Parameters" "Parameters, when they do not compromise pseudonymisation."
* recordCount 1..1 integer "Number of research records" "Number of research records."
