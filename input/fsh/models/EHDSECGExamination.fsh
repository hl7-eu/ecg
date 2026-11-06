// Annex A.3 and A.4 of the ESC EHDS ECG Standard working draft v0.6.

Alias: $loinc = http://loinc.org

Logical: EHDSECGExamination
Parent: EHDSObservation
Id: EHDSECGExamination
Title: "ECG examination model"
Description: "One acquisition session (a resting 12-lead ECG, a stress test, a Holter recording...). It groups the signal, the annotations and every result derived from it."
Characteristics: #can-be-target
* obeys ecg-id-1 and ecg-ex-1 and ecg-ex-2 and ecg-ex-3 and ecg-ex-4

// Inherited elements, constrained
* header.identifier 1..*
* header.identifier ^short = "[C] Durable, globally unique identifier (ecg-id-1)"
* type 1..1
* type = $loinc#11524-6
* type ^short = "[C] LOINC 11524-6 EKG study. Additional codings allowed (e.g. SNOMED CT 268400002 12 lead ECG)"
* observationDate[x] 1..1
* observationDate[x] only dateTime or Period
* observationDate[x] ^short = "[C] dateTime for short recordings; Period for long-term recordings. Time-zone offset required with a time of day"
// performer[x]: inherited. Technician or nurse who recorded the ECG
* result 1..1
* result.value[x] only CodeableConcept
* result.value[x] from ECGOverallConclusionVS (extensible)
* result.value[x] ^short = "[C] Overall conclusion category for this examination"
// result.dataAbsentReason: inherited. E.g. technically inadequate recording
// interpretation: inherited. Normal / abnormal flags
* hasMember[x] only EHDSECGDerivedResult
* hasMember[x] ^short = "[C] Measurement sets, statement sets, AI and biomarker results derived from this examination. At least one measurement set with the minimum measurements for the examination kind (ecg-ex-3)"
* specimen 0..0

// New elements
* examinationKind 1..1 CodeableConcept "[C] Examination kind" "resting, exercise stress, pharmacological stress, ambulatory long-term (Holter), event / loop recorder, patch, consumer single-lead device, in-hospital monitoring strip."
* examinationKind from ECGExaminationKindVS (extensible)
* ageAtExamination 0..1 Quantity "[C] Age of the patient at the examination" "For de-identified data or when the date of birth is not shared. ECG criteria are age-dependent."
* ageAtExamination.code from ECGAgeUnitVS (required)
* leadSystem 0..1 CodeableConcept "[C] Lead system" "Standard 12-lead, Mason-Likar, Frank XYZ, EASI, reduced lead set, single lead (cf. DICOM CID 3263)."
* leadSystem from ECGLeadSystemVS (extensible)
* acquisitionDevice 0..1 EHDSDevice "[C] Electrocardiograph or recorder" "Manufacturer, model, serial number, firmware. Always at Core level, here or on each recording (ecg-ex-4)."
* patientState 0..* CodeableConcept "[C] Position and state" "Supine, sitting, standing, exercise, recovery, during symptoms (cf. DICOM CID 3262)."
* stressTest 0..1 Base "[A] Stress-test context" "Detailed model deferred to a later version."
* stressTest.protocol 0..1 CodeableConcept "[A] Protocol" "Bruce, modified Bruce, ramp, cycle ergometer..."
* stressTest.maximumWorkload 0..1 Quantity "[A] Maximum workload" "W or METs."
* stressTest.exerciseDuration 0..1 Quantity "[A] Exercise duration" "Duration."
* stressTest.terminationReason 0..* CodeableConcept "[A] Reasons for stopping" "Reasons for stopping."
* recording 0..* EHDSECGRecording "[C] The signal" "Required at Core level, with at least one rhythm recording (ecg-ex-1); absent only in Legacy."
* legacyReason 0..1 CodeableConcept "[C] Why the signal is absent (Legacy)" "historical record, device without digital signal export, signal not retained, reconstructed from paper only, other. Required when there is no recording (ecg-ex-1)."
* legacyReason from ECGLegacyReasonVS (extensible)
* annotationSet 0..* EHDSECGAnnotationSet "[A] Time-anchored annotations" "Time-anchored annotations on the recordings."


Logical: EHDSECGRecording
Parent: EHDSDataSet
Id: EHDSECGRecording
Title: "ECG recording model"
Description: "The waveform and its acquisition metadata, which the Xt-EHR models do not provide. The metadata are always structured; the samples are carried inline (FHIR SampledData, required for short recordings) or by reference to a native object (long recordings). The time of sample i of a channel, from acquisitionStart, is startOffset + skew + i / samplingFrequency."
Characteristics: #can-be-target
* obeys ecg-id-1 and ecg-rec-1 and ecg-rec-2 and ecg-rec-3 and ecg-rec-4 and ecg-rec-5 and ecg-rec-6 and ecg-rec-7 and ecg-rec-8 and ecg-rec-9 and ecg-rec-10 and ecg-rec-11 and ecg-rec-12

* header.identifier 1..*
* header.identifier ^short = "[C] E.g. DICOM SOP Instance UID, vendor recording id"

* recordingKind 1..1 CodeableConcept "[C] Recording kind" "rhythm (continuous strip), representative (median) beat, selected episode, reconstructed signal."
* recordingKind from ECGRecordingKindVS (extensible)
* acquisitionStart 1..1 dateTime "[C] Start of the recording" "Time-zone offset required."
* duration 1..1 Quantity "[C] Duration" "UCUM s."
* acquisitionDevice 0..1 EHDSDevice "[C] Acquisition device" "Device that acquired this signal, if different from the examination's device."
* signalProvenance 1..* Base "[C] How this signal came to exist" "Ordered chain of steps, from the acquisition to this representation (e.g. vendor format -> WFDB -> EHDS)."
* signalProvenance.origin 1..1 CodeableConcept "[C] Origin" "native-digital, converted-lossless, converted-lossy, losslessness-not-documented, computed-from-recording, reconstructed-from-image, reconstructed-from-reduced-leads, synthetic."
* signalProvenance.origin from ECGSignalOriginVS (extensible)
* signalProvenance.sourceFormat 0..1 CodeableConcept "[C] Source format" "Format the signal was converted from."
* signalProvenance.sourceFormat from ECGFileFormatVS (extensible)
* signalProvenance.conversionTool 0..1 EHDSDevice "[C] Conversion tool" "Converter, digitiser or signal-processing algorithm, and its version."
* signalProvenance.derivedFrom 0..* Identifier "[C] Source recording(s)" "Link to the source recording(s), e.g. the rhythm strip a median beat was computed from."
* powerlineFrequency 0..1 Quantity "[C] Powerline frequency" "50 or 60 Hz."
* display 0..1 Base "[C] Display recommended by the source" "Does not change the samples; the PDF rendering remains the reference display."
* display.speed 0..1 Quantity "[C] Paper speed" "UCUM mm/s (DICOM Waveform Data Display Scale)."
* display.gain 0..1 Quantity "[C] Gain" "UCUM mm/mV, stated only when the displayed channels share the same gain. From DICOM: Absolute Channel Display Scale (003A,0248) divided by Channel Sensitivity (003A,0210)."
* display.layout 0..1 CodeableConcept "[C] Layout" "3 x 4, 3 x 4 with rhythm strip, 6 x 2, 12 x 1, other."
* display.layout from ECGDisplayLayoutVS (extensible)
* channelGroup 1..* Base "[C] Channels sharing one time base" "DICOM multiplex group, aECG sequenceSet."
* channelGroup.label 0..1 string "[C] Label" "E.g. rhythm, median beat."
* channelGroup.samplingFrequency 1..1 Quantity "[C] Sampling frequency" "UCUM Hz; > 0 (ecg-rec-9)."
* channelGroup.numberOfSamples 1..1 integer "[C] Samples per channel" ">= 1. Equals the number of values in each channel's samples.data (ecg-rec-6)."
* channelGroup.startOffset 0..1 Quantity "[C] Offset from acquisitionStart" "UCUM ms; >= 0; absent means 0. Supports non-simultaneous acquisition (e.g. 3 x 4 leads). The group ends within the recording (ecg-rec-2)."
* channelGroup.bitsPerSample 0..1 integer "[C] ADC resolution" "ADC resolution."
* channelGroup.filter 0..* Base "[C] Filters applied before storage" "Applied to every channel of the group that does not state its own."
* channelGroup.filter.type 1..1 CodeableConcept "[C] Filter type" "high-pass, low-pass, notch, other."
* channelGroup.filter.type from ECGFilterTypeVS (extensible)
* channelGroup.filter.frequency 1..1 Quantity "[C] Cut-off or notch frequency" "UCUM Hz."
* channelGroup.filter.description 0..1 string "[C] Filter description" "Order, slope, bandwidth, algorithm."
* channelGroup.channel 1..* Base "[C] One lead" "One lead."
* channelGroup.channel.lead 1..1 CodeableConcept "[C] Lead" "MDC MDC_ECG_ELEC_POTL_* codes; required within the set it covers, extensible for non-standard leads."
* channelGroup.channel.lead from ECGLeadVS (extensible)
* channelGroup.channel.derived 0..1 boolean "[C] Derived lead" "True if computed from other leads (III, aVR, aVL, aVF usually are)."
* channelGroup.channel.derivation 0..1 string "[C] Derivation" "Formula or method of derivation."
* channelGroup.channel.unit 1..1 Coding "[C] UCUM unit of the physical values" "channel.origin and samples.origin use the same unit (ecg-rec-8)."
* channelGroup.channel.unit from ECGAmplitudeUnitVS (required)
* channelGroup.channel.origin 1..1 Quantity "[C] Baseline offset" "In unit. Always present, also when samples are carried by reference."
* channelGroup.channel.factor 1..1 decimal "[C] Amplitude resolution" "Multiplier from stored integer to physical value in unit (e.g. 4.88 uV per LSB). Always present."
* channelGroup.channel.status 0..* CodeableConcept "[C] Channel status" "ok, disconnected, noisy, saturated, lead-reversal-suspected, questionable, invalid, uncalibrated, unzeroed, test-data."
* channelGroup.channel.status from ECGChannelStatusVS (extensible)
* channelGroup.channel.skew 0..1 Quantity "[C] Channel skew" "Offset of the first sample of this channel from the start of the channel group, UCUM ms (DICOM Channel Time Skew or Channel Sample Skew). 0 = simultaneous; absent = not documented, counted as 0."
* channelGroup.channel.filter 0..* Base "[C] Channel filters" "Filters of this channel, when they differ from those of the group; they replace channelGroup.filter for this channel."
* channelGroup.channel.filter.type 1..1 CodeableConcept "[C] Filter type" "high-pass, low-pass, notch, other."
* channelGroup.channel.filter.type from ECGFilterTypeVS (extensible)
* channelGroup.channel.filter.frequency 1..1 Quantity "[C] Cut-off or notch frequency" "UCUM Hz."
* channelGroup.channel.filter.description 0..1 string "[C] Filter description" "Order, slope, bandwidth, algorithm."
* channelGroup.channel.samples 0..1 SampledData "[C] Inline samples" "FHIR R5 SampledData. Required for short recordings (ecg-rec-3). data present with numberOfSamples values; dimensions = 1; interval equals 1 / samplingFrequency; origin and factor equal the channel's (ecg-rec-4 to ecg-rec-7)."
* nativeObject 0..* Base "[C] Original object in its native format" "Optional, in addition to the inline samples for short recordings; the way to carry the samples of long recordings."
* nativeObject.format 1..1 CodeableConcept "[C] Format" "The object must be retrievable (ecg-rec-10)."
* nativeObject.format from ECGFileFormatVS (extensible)
* nativeObject.file 0..* Base "[C] File(s) making up the object" "E.g. WFDB .hea + .dat."
* nativeObject.file.attachment 1..1 EHDSAttachment "[C] The file or its URL" "The file itself or its URL."
* nativeObject.file.contentHash 0..1 string "[C] SHA-256 of the file" "SHA-256 of the file."
* nativeObject.imagingStudy 0..1 EHDSImagingStudy "[C] DICOM study holding the ECG" "12-Lead ECG, General ECG, General 32-bit ECG or Ambulatory ECG SOP instance, retrievable through the imaging infrastructure (IHE MADO)."
* nativeObject.endpoint 0..1 EHDSEndpoint "[C] Endpoint" "Where the object can be retrieved, e.g. for long-term recordings."
