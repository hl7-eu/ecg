# ECG logical models (FSH)

The logical information model in Annex A of the *EHDS ECG Standard — Working Draft v0.6* (ESC Task Force on Digital ECG), written as FHIR Shorthand. It can be copied into `input/fsh` of the HL7 Europe ECG IG.

| File | Content (Annex A section) |
|---|---|
| `EHDSECGReport.fsh` | `EHDSECGReport` (A.2), `EHDSECGResultDocument` (A.2.1), `EHDSECGResearchRecord` and `EHDSECGResearchDataset` (A.2.2) |
| `EHDSECGExamination.fsh` | `EHDSECGExamination` (A.3), `EHDSECGRecording` (A.4) |
| `EHDSECGDerivedResult.fsh` | `EHDSECGDerivedResult` (A.5), `EHDSECGAnnotationSet` (A.6) |
| `EHDSECGAlgorithm.fsh` | `EHDSECGAlgorithm` (A.7.1), `EHDSECGBiomarkerDefinition` (A.7.2) |
| `ECGTerminologyDraft.fsh` | Draft code systems and their value sets (A.8) |
| `ECGTerminologyExternal.fsh` | Value sets on LOINC, SNOMED CT, MDC, UCUM and HL7 data-absent-reason (A.8) |
| `ECGInvariants.fsh` | The 56 invariants of A.9, attached to the models with `obeys` |

## Conventions

- The models specialise the Xt-EHR EHDS logical models (`xtehr.eu.ehds.models#1.0.0`, FHIR R5 logical models). That package must be a dependency in `sushi-config.yaml`.
- Each element's short description starts with its conformance level: `[C]` Core, `[A]` Advanced.
- Following the draft, inherited elements are listed only when constrained; inherited elements that the draft only describes are kept as `//` comments.
- Not in this extract: the change log (A.11), the obligations (A.10) and the capabilities (A.10.1). The capabilities are available as `ECGCapabilityCS` / `ECGCapabilityVS`.

## To check before use

1. **Not compiled against Xt-EHR.** The files parse with SUSHI 3.21. A full build was not possible because the Xt-EHR and FHIR core packages could not be downloaded here. Run SUSHI in the IG project and check in particular:
    - which elements are inherited from the Xt-EHR parents and which are new. The draft does not say for `body`, `attachments` (report), `category` (derived result) and the `component.*` sub-elements; here they are declared as new;
    - `hasMember[x]` and `specimen` on `EHDSObservation`.
2. **`orderInformation` structure.** The draft says "same structure as `EHDSLaboratoryReport.body.orderInformation`" and lists only the element names. The types used for `orderPlacer[x]` and `orderReason[x]` are assumptions; align them with the Xt-EHR laboratory model.
3. **MDC lead codes.** The codes in `ECGLeadVS` must be verified on tx.fhir.org, especially V8, V9 and V2R–V4R. The licence for MDC codes is an open question.
4. **Invariants have no FHIRPath yet.** The draft says FHIRPath expressions exist in the ESC FSH project, but they are not in the document. Each description ends with the check type: F (FHIRPath possible) or R (needs resolution of another object).
5. **Draft code systems.** Codes have no definitions, and the displays are the codes themselves. Canonicals come from the IG canonical.
6. **`ECGAnnotationVS`** includes the whole ISO/IEEE 11073-10102 system as a placeholder.
