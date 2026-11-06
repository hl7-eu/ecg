# Alignment review: ECG Report profiles vs. the EHDSECGReport logical model

| | |
|---|---|
| **IG** | `hl7.fhir.eu.ecg` 0.1.0-ci-build (Proof of Concept) |
| **Logical model** | `EHDSECGReport` ([input/fsh/models/EHDSECGReport.fsh](../input/fsh/models/EHDSECGReport.fsh)), from Annex A.2 of the ESC *"An ECG Standard for the European Health Data Space"* Working Draft v0.6 |
| **Profiles reviewed** | `DiagnosticReportEcgEu` ([diagnosticReport-ecg.fsh](../input/fsh/profiles/diagnosticReport-ecg.fsh)), `CompositionEcgEu` ([composition-ecg.fsh](../input/fsh/profiles/composition-ecg.fsh)) |
| **Date** | 2026-11-06 |
| **Build status** | SUSHI: 0 errors, 0 warnings. IG Publisher: 1 error (Jira specification file, expected), 39 warnings, 0 broken links |

## 1. Summary

The first version of `DiagnosticReportEcgEu` was a starter profile, written before the logical models were added. It covered about a third of `EHDSECGReport`, contradicted the model on the report type, and left six required elements optional.

The profile has been reworked, and a Composition profile added, following the pattern of the HL7 Europe Laboratory Report: the ECG report is a document made of a **Composition** (document header) and a **DiagnosticReport** (structured content), which reference each other. Both profiles now derive from EU Core and carry a FHIR `mapping` to `EHDSECGReport`, shown on their *Mappings* tab and summarised on the [Logical Model Mappings](../input/pagecontent/modelmap.md) page.

All the elements of `EHDSECGReport` now have a FHIR representation. The open points are listed in [section 4](#4-open-issues).

## 2. Changes made

| # | Change | Reason |
|---|---|---|
| 1 | Parent changed from `DiagnosticReport` to `DiagnosticReportEuCore` | Consistency with the other HL7 Europe guides (EPS, Laboratory). EU Core already provides the R5 `composition` extension and the `resultsInterpreter` profiling. |
| 2 | `code`: fixed value LOINC 11524-6 replaced by a *preferred* binding to `ECGDocumentTypeVS` | The fixed code rejected stress-test reports (98857-6) and any other document type allowed by the model. |
| 3 | `identifier` 1..*, `issued` 1..1, `result` 1..*, `conclusion` 1..1, `presentedForm` 1..* | Required in the model (`header.identifier`, `header.date`, `body.examination`, `body.conclusion.text`, `presentedForm`). |
| 4 | New invariant `eu-ecg-dr-1`: each `presentedForm` has `data` or `url` | Realises the model invariant ecg-rep-4. |
| 5 | `category` slice `serviceSection` = v2-0074 `EC` (Electrocardiac) | Allows searching the reports by diagnostic service section. Not required by the model. |
| 6 | `resultsInterpreter` Must Support | Realises `header.attestation` (physician over-reading and confirmation). |
| 7 | `basedOn` only Reference(ServiceRequest) | Realises `body.orderInformation`. |
| 8 | Extension `workflow-supportingInfo` (`supportingInformation`, 0..*) | Realises `body.supportingInformation`. R4 DiagnosticReport has no equivalent element. |
| 9 | `conclusionCode` bound to `ECGFindingVS` (extensible), with an additional binding to `ECGOverallConclusionVS` | Realises `body.conclusion.finding` and `body.conclusion.overall`. |
| 10 | New extensions `ecg-comparison-with-prior` and `ecg-recommendation` | Realise `body.conclusion.comparisonWithPrior` and `body.conclusion.recommendation`, which have no R4 equivalent. |
| 11 | `media` Must Support | Realises `attachments`. |
| 12 | `specimen` 0..0 | Not applicable to an ECG report. |
| 13 | New profile `CompositionEcgEu` (parent `CompositionEuCore`) | Carries the document-level header elements with no DiagnosticReport equivalent: `documentTitle`, `attestation`, `legalAuthentication`, `custodian`, `eventType`, `period`, `version`, and a device author. |
| 14 | Examples updated: Practitioner, examination Observation, DiagnosticReport and Composition | Conformance with the new constraints. |

## 3. Element-by-element alignment

Legend: ✅ aligned · ⚠️ aligned with a note (see [section 4](#4-open-issues)) · ❌ not aligned.

| EHDSECGReport element | Card. | FHIR element | Status |
|---|---|---|---|
| `header.subject` | 1..1 | `DiagnosticReport.subject` 1..1 (PatientEuCore); `Composition.subject` | ✅ |
| `header.identifier` | 1..* | `DiagnosticReport.identifier` 1..*; `Composition.identifier` 1..1 | ✅ |
| `header.author[x]` | 1..* | `Composition.author` 1..*; `DiagnosticReport.performer` 0..* | ⚠️ 4.3 |
| `header.date` | 1..1 | `DiagnosticReport.issued` 1..1; `Composition.date` 1..1 | ✅ |
| `header.status` | 1..1 | `DiagnosticReport.status`; `Composition.status` | ⚠️ 4.8 |
| `header.language` | 0..1 | `language` | ✅ |
| `header.documentType` | 1..1 | `DiagnosticReport.code`; `Composition.type` (preferred `ECGDocumentTypeVS`) | ⚠️ 4.1 |
| `header.documentTitle` | 1..1 | `Composition.title` 1..1 | ✅ |
| `header.period` | 0..1 | `Composition.event.period` | ✅ |
| `header.version` | 0..1 | `Composition.extension[version]` (EU Core) | ✅ |
| `header.attestation` | 0..* | `DiagnosticReport.resultsInterpreter`; `Composition.attester` | ⚠️ 4.3 |
| `header.legalAuthentication` | 0..* | `Composition.attester[legalAuthenticator]` (EU Core) | ✅ |
| `header.eventType` | 0..* | `Composition.event.code` (extensible `ECGExaminationKindVS`) | ✅ |
| `header.serviceSpecialty` | 0..* | not mapped | ⚠️ 4.9 |
| `header.custodian` | 0..1 | `Composition.custodian` | ✅ |
| `presentedForm` | 1..* | `DiagnosticReport.presentedForm` 1..* + `eu-ecg-dr-1` | ✅ |
| `body.orderInformation` | 0..* | `DiagnosticReport.basedOn` (ServiceRequest) | ⚠️ 4.5 |
| `body.supportingInformation` | 0..1 | extension `workflow-supportingInfo` | ⚠️ 4.6 |
| `body.examination` | 1..* | `DiagnosticReport.result` 1..* (Observation) | ⚠️ 4.2 |
| `body.conclusion.text` | 1..1 | `DiagnosticReport.conclusion` 1..1 | ✅ |
| `body.conclusion.overall` | 0..1 | `DiagnosticReport.conclusionCode` (additional binding) | ⚠️ 4.4 |
| `body.conclusion.finding` | 0..* | `DiagnosticReport.conclusionCode` (extensible `ECGFindingVS`) | ⚠️ 4.4 |
| `body.conclusion.comparisonWithPrior` | 0..1 | extension `ecg-comparison-with-prior` | ✅ |
| `body.conclusion.recommendation` | 0..1 | extension `ecg-recommendation` | ⚠️ 4.7 |
| `attachments` | 0..* | `DiagnosticReport.media` | ⚠️ 4.10 |
| invariants `ecg-rep-1` to `ecg-rep-3` | | not realised | ❌ 4.11 |

## 4. Open issues

### 4.1 Value sets are placeholders
`ECGDocumentTypeVS`, `ECGExaminationKindVS`, `ECGFindingVS` and `ECGOverallConclusionVS` (and the other 30 `ECG*VS`) are empty placeholders ([placeholder-valuesets.fsh](../input/fsh/terminologies/placeholder-valuesets.fsh)), because the terminology files of the ESC extract (`ECGTerminologyDraft.fsh`, `ECGTerminologyExternal.fsh`, listed in [input/fsh/models/README.md](../input/fsh/models/README.md)) are not in the IG. The bindings are therefore not testable; the examples raise *information* messages that their codes are not in the value sets. The model also states that the final `documentType` binding is open.

### 4.2 No profile for the ECG examination
`DiagnosticReport.result` is restricted to `Observation` only. It must be restricted to an **ECG Examination Observation** profile, realising `EHDSECGExamination`, which does not exist yet. The same applies to the recording, derived result and annotation set models (see the *Models not yet realised* table on the Logical Model Mappings page). Until then, the report cannot be checked end to end against the model (e.g. invariant ecg-ex-3: at least one measurement set).

### 4.3 Device authors and attesters
The model allows a **device** as `header.author[x]` (an unconfirmed machine report) and as `header.attestation.attester[x]`. In FHIR R4:
- `DiagnosticReport.performer` and `resultsInterpreter` do not allow Device. A device author is only conveyed by `Composition.author`, which allows Device. For this reason `DiagnosticReport.performer` stays 0..*, while the model's 1..* is enforced on `Composition.author`.
- `Composition.attester.party` does not allow Device. A device attestation cannot be represented; it is also questionable whether it is meaningful.

To be confirmed with the ESC Task Force.

### 4.4 Overall conclusion vs. findings
`body.conclusion.overall` (0..1) and `body.conclusion.finding` (0..*) are both mapped to `DiagnosticReport.conclusionCode`, distinguished only by their value sets. The 0..1 cardinality of `overall` is therefore not enforced. Options, once the value sets have content:
- slice `conclusionCode` (e.g. by value set membership, if the codes are disjoint);
- or convey the overall conclusion only per examination (`EHDSECGExamination.result.value[x]`, where the model already requires it) and keep the report-level one in `conclusionCode`.

### 4.5 Order information
`body.orderInformation` is mapped to `basedOn` → ServiceRequest, but no ServiceRequest profile exists. Its sub-elements (`orderId`, `orderDateAndTime`, `orderPlacer[x]`, `orderReason[x]`, `clinicalQuestion`) would map to `ServiceRequest.identifier`, `authoredOn`, `requester`, `reasonCode`/`reasonReference` and `note` (or `reasonCode.text`). The model itself flags the structure of `orderInformation` as an assumption to be aligned with the Xt-EHR laboratory model.

### 4.6 Supporting information
`workflow-supportingInfo` is a reference to any resource. Two limits:
- the **kind** of each item (symptom, condition, medication, implanted device, vital sign...) is not stated explicitly; it is implied by the referenced resource;
- the model allows **coded values without a resource** (`symptom[x]`, `medication[x]` as CodeableConcept, `pacingMode`, `sexForClinicalUse`). These need a resource (e.g. an Observation) to be referenced. `pacingMode` and `sexForClinicalUse` have no obvious target.

The R5 cross-version extension `DiagnosticReport.supportingInfo` (which has a `type`) was considered but rejected: it only allows Procedure, Observation, DiagnosticReport and Citation targets, not Condition, MedicationStatement or Device.

### 4.7 Recommendation
`ecg-recommendation` is a plain string extension. An alternative is the EU Core `note` extension (R5 `DiagnosticReport.note`) with an annotation type. To be decided, possibly aligned with the Laboratory Report.

### 4.8 Status value sets
The model types `header.status` as CodeableConcept (Xt-EHR), while `DiagnosticReport.status` and `Composition.status` are codes with different required value sets. The mapping of the model status values to both resources is not defined.

### 4.9 Service specialty
`header.serviceSpecialty` is not mapped. Candidates: `Composition.category` or a second `DiagnosticReport.category` slice.

### 4.10 Attachments
`attachments` is mapped to `DiagnosticReport.media`, which references R4 Media resources. The Laboratory Report uses a DocumentReference through a cross-version extension on `media.link` instead. To be aligned.

### 4.11 Model invariants
`ecg-rep-1`, `ecg-rep-2` and `ecg-rep-3` are placeholders (expression `true`) in [placeholder-invariants.fsh](../input/fsh/invariants/placeholder-invariants.fsh), as are the other 52 model invariants. Their meaning is not available in the IG, so they could not be realised in the profiles. Only ecg-rep-4 is realised, by `eu-ecg-dr-1`, based on the element description.

### 4.12 Document Bundle
There is no Bundle profile. The report's document Bundle (Composition + DiagnosticReport + referenced resources), and the invariant that `Composition.identifier` equals one of the `DiagnosticReport.identifier`s (as in the Laboratory Report), are still to be defined.

## 5. Notes

- **Model element types.** The Xt-EHR models are FHIR R5 logical models, while the IG is FHIR R4. The R4/R5 mismatch message is suppressed in [ignoreWarnings.txt](../input/ignoreWarnings.txt), as in the EU DR and HDR guides.
- **Canonical references in the models.** Four elements of `EHDSECGAlgorithm` and `EHDSECGDerivedResult` were declared as `canonical(EHDSECGBiomarkerDefinition)`. FHIR does not allow a canonical to target a logical model, so they are plain `canonical`, with the intended target in an FSH comment. The FHIR realisation should target an `ObservationDefinition` (R5) or equivalent.
- **Mappings.** The current IG Publisher shows all the mappings of a profile in one table, without an anchor per mapping. The Logical Model Mappings page therefore links to the *Mappings* tab of each profile.
- **Remaining build warnings.** 34 are "no OID assigned" on the placeholder value sets; 5 are "multiple different potential matches" for core extension and value set URLs inherited from EU Core (the same kind of message EPS suppresses with `TYPE_SPECIFIC_CHECKS_DT_CANONICAL_MULTIPLE_POSSIBLE_VERSIONS`). The remaining *information* messages concern the placeholder value sets and the pattern discriminator (deprecated in R5).
