// Annex A.7 of the ESC EHDS ECG Standard working draft v0.6.

Logical: EHDSECGAlgorithm
Parent: EHDSDevice
Id: EHDSECGAlgorithm
Title: "ECG algorithm model"
Description: "An algorithm that produces ECG derived results, with the performance of this version of the algorithm."
Characteristics: #can-be-target

// Inherited elements, constrained
* name 1..*
* manufacturer 1..1
* version ^short = "SHALL be populated when known; when absent, consumers SHALL display 'version not stated'"
* udi ^short = "MDR UDI-DI when the software is a medical device"

// New elements
* regulatoryStatus 0..* Base "Regulatory status per jurisdiction" "Regulatory status per jurisdiction."
* regulatoryStatus.framework 1..1 CodeableConcept "Framework" "EU MDR, EU IVDR, EU AI Act, FDA, other."
* regulatoryStatus.classification[x] 0..1 CodeableConcept or string "Classification" "E.g. MDR class IIa; AI Act high-risk."
* regulatoryStatus.certificate 0..1 Identifier "Certificate or registration number" "Certificate or registration number."
* regulatoryStatus.intendedUse 0..1 string "Declared intended use" "Declared intended use."
* method 0..1 CodeableConcept "Method" "rule-based, classical machine learning, deep learning, foundation model, large language model."
* modelCard 0..1 EHDSAttachment "Model card" "Training data, performance, limitations."
* implementsDefinition 0..* canonical "Definitions implemented" "Results this algorithm can produce (versioned canonical)."
// implementsDefinition: canonical of an EHDSECGBiomarkerDefinition (a logical model cannot be a canonical targetProfile)
* inputRequirement 0..* Base "Input requirements" "What the algorithm needs as input. Same structure as in EHDSECGBiomarkerDefinition."
* inputRequirement.role 1..1 CodeableConcept "Role" "index-ecg, comparison-ecg, clinical-covariate..."
* inputRequirement.role from ECGInputRoleVS (extensible)
* inputRequirement.leadSystem 0..1 CodeableConcept "Lead system" "E.g. standard 12-lead, single lead."
* inputRequirement.leadSystem from ECGLeadSystemVS (extensible)
* inputRequirement.requiredLead 0..* CodeableConcept "Required leads" "Leads that must be present."
* inputRequirement.requiredLead from ECGLeadVS (extensible)
* inputRequirement.minimumSamplingFrequency 0..1 Quantity "Minimum sampling frequency" "UCUM Hz."
* inputRequirement.minimumDuration 0..1 Quantity "Minimum duration" "UCUM s."
* inputRequirement.covariate 0..1 CodeableConcept "Covariate" "For a clinical covariate: what it is (age, sex...)."
* inputRequirement.note 0..1 string "Other requirements" "E.g. excluded populations."
* performance 0..* Base "Performance of this version" "Performance of this version of the algorithm for one definition. Operating points and calibration depend on the algorithm version, so they are described here rather than in the shared definition."
* performance.definition 1..1 canonical "Definition (versioned)" "Definition the performance refers to."
// performance.definition: canonical of an EHDSECGBiomarkerDefinition (a logical model cannot be a canonical targetProfile)
* performance.operatingPoint 0..1 CodeableConcept "Operating point" "E.g. high-sensitivity."
* performance.threshold 0..1 Quantity "Threshold" "Threshold used by this algorithm version at that operating point."
* performance.metric 1..* Base "Performance metric" "One performance metric."
* performance.metric.type 1..1 CodeableConcept "Metric type" "sensitivity, specificity, PPV, NPV, AUC, calibration slope, calibration intercept, Brier score..."
* performance.metric.type from ECGPerformanceMetricVS (extensible)
* performance.metric.value 1..1 decimal "Value" "Value."
* performance.metric.interval 0..1 Range "Confidence interval" "Confidence interval."
* performance.validationPopulation 1..1 string "Validation population" "Population and setting of the validation."
* performance.evidence 0..* uri "Evidence" "Publications or reports (DOI)."


Logical: EHDSECGBiomarkerDefinition
Parent: Base
Id: EHDSECGBiomarkerDefinition
Title: "ECG biomarker definition model"
Description: "Registry entry for a derived or AI biomarker, equivalent to FHIR R5 ObservationDefinition. Describes what the biomarker is; the algorithms that compute it and their performance are described in EHDSECGAlgorithm."
Characteristics: #can-be-target
* obeys ecg-def-1 and ecg-def-2 and ecg-def-3

* url 1..1 uri "Canonical URL" "Canonical URL."
* version 1..1 string "Version" "Version."
* status 1..1 code "Status" "draft, active, retired."
* status from http://hl7.org/fhir/ValueSet/publication-status (required)
* governanceTier 1..1 CodeableConcept "Recognition of the definition" "Who vouches for its meaning: local, accredited-centre, esc-registry, other-recognised-authority. Only local restricts the use of the results, to research (ecg-dr-9)."
* governanceTier from ECGDefinitionTierVS (required)
* recognisedBy 0..1 EHDSOrganisation "Body that reviewed the definition" "Required for other-recognised-authority (ecg-def-3)."
* code 1..1 CodeableConcept "Registry code" "Registry code, plus LOINC / SNOMED CT / MDC equivalents once available."
* title 1..1 string "Title" "Title."
* description 1..1 markdown "Clinical definition" "Clinical definition."
* outputKind 1..1 CodeableConcept "Output kind" "detection-probability, risk-at-horizon, continuous-estimate, classification, measurement, annotation, signal, embedding, text."
* outputKind from ECGOutputKindVS (extensible)
* targetCondition 0..1 CodeableConcept "Target condition" "SNOMED CT condition targeted."
* referenceStandard 0..1 string "Reference standard" "Ground truth, e.g. LVEF <= 40 % by echocardiography within 30 days."
* horizon 0..1 Duration "Horizon" "Required when outputKind = risk-at-horizon, absent otherwise (ecg-def-1)."
* horizon.code from ECGDurationUnitVS (required)
* representation 0..1 Base "Representation" "For embeddings: what the vector means. Required when outputKind = embedding (ecg-def-2)."
* representation.sourceModel 1..1 string "Source model" "Model that produces the representation, with its version."
* representation.dimension 1..1 integer "Dimension" "Number of values."
* representation.encoding 1..1 CodeableConcept "Encoding" "Encoding of the values, e.g. little-endian float32."
* representation.space 0..1 string "Representation space" "Description of the representation space and of how it may be used (distance, normalisation)."
* permittedDataType 1..* code "Allowed result types" "FHIR data type names, e.g. Quantity, CodeableConcept, SampledData. Value set to be defined."
* unit 0..1 Coding "Unit" "UCUM unit."
* plausibleRange 0..1 Range "Plausible range" "Physically possible range."
* answerValueSet 0..1 canonical "Answer value set" "Allowed values for classifications."
* answerValueSet ^type[0].targetProfile = "http://hl7.org/fhir/StructureDefinition/ValueSet"
* threshold 0..* Base "Clinically meaningful cut-offs" "Cut-offs that define the categories of the biomarker. Operating points and performance of a given algorithm are described with the algorithm."
* threshold.operatingPoint 1..1 CodeableConcept "Name of the cut-off" "Name of the cut-off."
* threshold.value 1..1 Quantity "Cut-off value" "Cut-off value."
* inputRequirement 0..* Base "Input requirements" "Inputs the biomarker needs. Shared structure with EHDSECGAlgorithm."
* inputRequirement.role 1..1 CodeableConcept "Role" "index-ecg, comparison-ecg, clinical-covariate..."
* inputRequirement.role from ECGInputRoleVS (extensible)
* inputRequirement.leadSystem 0..1 CodeableConcept "Lead system" "E.g. standard 12-lead, single lead."
* inputRequirement.leadSystem from ECGLeadSystemVS (extensible)
* inputRequirement.requiredLead 0..* CodeableConcept "Required leads" "Leads that must be present."
* inputRequirement.requiredLead from ECGLeadVS (extensible)
* inputRequirement.minimumSamplingFrequency 0..1 Quantity "Minimum sampling frequency" "UCUM Hz."
* inputRequirement.minimumDuration 0..1 Quantity "Minimum duration" "UCUM s."
* inputRequirement.covariate 0..1 CodeableConcept "Covariate" "For a clinical covariate: what it is (age, sex...)."
* inputRequirement.note 0..1 string "Other requirements" "E.g. excluded populations."
* comparability 1..1 code "Comparability" "algorithm-specific, harmonised."
* comparability from ECGComparabilityVS (required)
* evidence 0..* uri "Evidence" "Validation publications (DOI)."
* steward 1..1 EHDSOrganisation "Steward" "Responsible organisation: the research team, the accredited centre or the ESC."
