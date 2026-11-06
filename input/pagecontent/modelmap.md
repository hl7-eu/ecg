{% include variables.html %}
### Logical Models -> FHIR Profiles

This page shows how the [logical models](logicalmodels.html) used by this guide are realised by the HL7 FHIR profiles defined, or reused, by this Implementation Guide.

Each table shows:

- the logical model
- the FHIR profile(s) used in this IG
- a link to the detailed element-by-element mapping

#### ECG Report

Following the pattern of the HL7 Europe Laboratory Report, the ECG report is realised by a Composition, which carries the document header, and a DiagnosticReport, which carries the structured content. The two resources reference each other.

| **Logical Model** | **FHIR Profile(s)** | **Mapping** |
| --- | --- | --- |
| [EHDSECGReport](StructureDefinition-EHDSECGReport.html) | [Composition: ECG Report (EU)](StructureDefinition-composition-eu-ecg.html) | [Mapping](StructureDefinition-composition-eu-ecg-mappings.html) |
| | [DiagnosticReport: ECG Report (EU)](StructureDefinition-diagnosticreport-eu-ecg.html) | [Mapping](StructureDefinition-diagnosticreport-eu-ecg-mappings.html) |
{:.grid}

#### Models not yet realised

The following models have no FHIR profile yet:

| **Logical Model** | **Expected FHIR resource(s)** |
| --- | --- |
| [EHDSECGExamination](StructureDefinition-EHDSECGExamination.html) | Observation |
| [EHDSECGRecording](StructureDefinition-EHDSECGRecording.html) | Observation (SampledData), Binary / DocumentReference, ImagingStudy |
| [EHDSECGDerivedResult](StructureDefinition-EHDSECGDerivedResult.html) | Observation |
| [EHDSECGAnnotationSet](StructureDefinition-EHDSECGAnnotationSet.html) | To be defined |
| [EHDSECGResultDocument](StructureDefinition-EHDSECGResultDocument.html) | Composition, DiagnosticReport |
| [EHDSECGAlgorithm](StructureDefinition-EHDSECGAlgorithm.html) | Device |
| [EHDSECGBiomarkerDefinition](StructureDefinition-EHDSECGBiomarkerDefinition.html) | ObservationDefinition (R5) |
| [EHDSECGResearchRecord](StructureDefinition-EHDSECGResearchRecord.html), [EHDSECGResearchDataset](StructureDefinition-EHDSECGResearchDataset.html) | To be defined |
{:.grid}
