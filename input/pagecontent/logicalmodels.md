{% include variables.html %}
### Logical Models

This page lists the logical models (information models) that this Implementation Guide realises with HL7 FHIR profiles.

The **ECG specific models** are defined by this Implementation Guide. They build on the common [Xt-EHR EHDS Logical Information Models]({{ xtehr_models }}) (patient, health professional, organisation, device, document, observation...), which are reused as they are.

<div class="model-map-block">
      <div class="callout-wrapper">
      <div class="callout-box">
        <strong>Not part of the EHDS logical models:</strong>
            The ECG models listed in <a href="#ecg-logical-models-specified-by-this-guide">ECG Logical Models (specified by this guide)</a> are <span style="font-weight:bold">specified by this Implementation Guide</span>. They are <span style="font-weight:bold">not</span> part of the Xt-EHR EHDS Logical Information Models, nor of the EHDS logical information models referred to in Article 15 of the EHDS Regulation, even if their names use the <code>EHDS</code> prefix and they derive from Xt-EHR base models.
            They are based on the ESC EHDS ECG Standard (working draft v0.6), and are proposed as input for the future EHDS models covering ECG reports.
      </div>
      </div>
</div>

---

### ECG Logical Models (specified by this guide)

#### Documents

| **Model** | **Based on (Xt-EHR)** | **Description** |
| --- | --- | --- |
| [EHDSECGReport](StructureDefinition-EHDSECGReport.html) | [EHDSDocument]({{ xtehr_models }}StructureDefinition-EHDSDocument.html) | The exchangeable unit for the EHDS priority category medical test results (Regulation (EU) 2025/327, art. 14(1)(e)). Sibling of EHDSLaboratoryReport. |
| [EHDSECGResultDocument](StructureDefinition-EHDSECGResultDocument.html) | [EHDSDocument]({{ xtehr_models }}StructureDefinition-EHDSDocument.html) | Transports annotations and derived results produced after the ECG was first exchanged (for example an AI analysis of an archived ECG or a later re-reading), without rebuilding the original report. |
{:.grid}

#### Examination, Recording and Results

| **Model** | **Based on (Xt-EHR)** | **Description** |
| --- | --- | --- |
| [EHDSECGExamination](StructureDefinition-EHDSECGExamination.html) | [EHDSObservation]({{ xtehr_models }}StructureDefinition-EHDSObservation.html) | One acquisition session (a resting 12-lead ECG, a stress test, a Holter recording...). It groups the signal, the annotations and every result derived from it. |
| [EHDSECGRecording](StructureDefinition-EHDSECGRecording.html) | [EHDSDataSet]({{ xtehr_models }}StructureDefinition-EHDSDataSet.html) | The waveform and its acquisition metadata, which the Xt-EHR models do not provide. |
| [EHDSECGDerivedResult](StructureDefinition-EHDSECGDerivedResult.html) | [EHDSObservation]({{ xtehr_models }}StructureDefinition-EHDSObservation.html) | One envelope for measurements, diagnostic statements, AI inferences and other derived biomarkers. |
| [EHDSECGAnnotationSet](StructureDefinition-EHDSECGAnnotationSet.html) | [EHDSDataSet]({{ xtehr_models }}StructureDefinition-EHDSDataSet.html) | Time-anchored annotations. One set = one author (algorithm or person) at one time. |
{:.grid}

#### Algorithms and Biomarkers

| **Model** | **Based on (Xt-EHR)** | **Description** |
| --- | --- | --- |
| [EHDSECGAlgorithm](StructureDefinition-EHDSECGAlgorithm.html) | [EHDSDevice]({{ xtehr_models }}StructureDefinition-EHDSDevice.html) | An algorithm that produces ECG derived results, with the performance of this version of the algorithm. |
| [EHDSECGBiomarkerDefinition](StructureDefinition-EHDSECGBiomarkerDefinition.html) | – | Registry entry for a derived or AI biomarker, equivalent to FHIR R5 ObservationDefinition. |
{:.grid}

#### Secondary Use

| **Model** | **Based on (Xt-EHR)** | **Description** |
| --- | --- | --- |
| [EHDSECGResearchRecord](StructureDefinition-EHDSECGResearchRecord.html) | – | Research extraction profile for EHDS secondary use (chapter IV of the Regulation): one record per pseudonymised subject. |
| [EHDSECGResearchDataset](StructureDefinition-EHDSECGResearchDataset.html) | – | Description of a research dataset, i.e. a set of EHDSECGResearchRecord. Also described in the health data catalogue with HealthDCAT-AP. |
{:.grid}

---

### Xt-EHR Logical Models used by the ECG Report

The following models are part of the [Xt-EHR EHDS Logical Information Models]({{ xtehr_models }}) and are reused by this guide.

| **Model** | **Description** |
| --- | --- |
| [EHDSDocument]({{ xtehr_models }}StructureDefinition-EHDSDocument.html) | EHDS refined base model for a document |
| [EHDSObservation]({{ xtehr_models }}StructureDefinition-EHDSObservation.html) | EHDS refined base model for medical test results and other clinical observations |
| [EHDSDataSet]({{ xtehr_models }}StructureDefinition-EHDSDataSet.html) | EHDS base model for a data set |
| [EHDSDevice]({{ xtehr_models }}StructureDefinition-EHDSDevice.html) | EHDS refined base model for Device information |
| [EHDSPatient]({{ xtehr_models }}StructureDefinition-EHDSPatient.html) | EHDS refined base model for Patient (subject of care) |
| [EHDSHealthProfessional]({{ xtehr_models }}StructureDefinition-EHDSHealthProfessional.html) | EHDS refined base model for Health Professional |
| [EHDSOrganisation]({{ xtehr_models }}StructureDefinition-EHDSOrganisation.html) | EHDS refined base model for healthcare organisations and providers |
| [EHDSAttachment]({{ xtehr_models }}StructureDefinition-EHDSAttachment.html) | EHDS refined base model for containing or referencing attachments |
{:.grid}
