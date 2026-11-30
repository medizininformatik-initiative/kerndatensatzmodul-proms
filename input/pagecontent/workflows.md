- [Capabilities](#capabilities)
- [Workflow Patterns](#workflow-patterns)
    - [Standard Workflow](#standard-workflow)
    - [Direct Collection with Real-Time Calculation](#workflow-pattern-1-direct-collection-with-real-time-calculation)
    - [Mobile Collection with Server-Side Calculation](#workflow-pattern-2-mobile-collection-with-server-side-calculation)
    - [Historical Recalculation](#workflow-pattern-3-historical-recalculation)
    - [Clinical Results View](#workflow-pattern-4-clinical-results-view)
    - [Pure Data Collection](#workflow-pattern-5-pure-data-collection)
- [Score Representation](#score-representation)
- [Implementation Patterns](#implementation-patterns)
    - [Calculated Expressions](#calculated-expressions)
    - [Initial Expressions for Populatable](#initial-expressions-for-populatable)
    - [Extraction to Observations](#extraction-to-observations)
- [Best Practices](#best-practices)
    - [Capability Selection](#capability-selection)
    - [Performance Considerations](#performance-considerations)
    - [Error Handling](#error-handling)

---

Based on the use case scenarios and the requirements derived therein (see [Use Cases](use-cases.html)), implementation approaches can be identified. In the following, these implementation approaches are presented in the form of abstracted *workflows* that serve as reference solutions. The foundation for defining a workflow is formed by so-called *capabilities*.

### Capabilities

The use case scenarios make it clear that questionnaires can be collected, processed, and displayed in various ways and used for different purposes.

The module must therefore meet the overarching requirement of providing questionnaires as flexibly as possible for different purposes, while maintaining semantic consistency across different use cases. To meet this requirement, in addition to defining a standardized questionnaire, it must be specified for what purpose it should be used -- more precisely, which capabilities need to be supported to fulfill the intended purpose.

Therefore, the following capabilities, which can be applied to the definition of a questionnaire and are freely combinable, have been established:

- `collectable`: How data is **entered** by users
- `populatable`: How existing data is **loaded**
- `calculatable`: How scores are **calculated** from data
- `displayable`: How data/results are **presented**
- `extractable`: How data is **transferred** from the questionnaire format into other FHIR resources

### Workflow Patterns

#### Standard Workflow

The standard workflow follows the FHIR core specification and the designated FHIR resources for defining questionnaires, representing response forms, and extracting collected answers as processable values.

**Process**:

1. Typically, a patient completes a questionnaire that is defined as a FHIR Questionnaire (Q) and displayed via a user interface (UI)
2. The entered answers are then saved as a FHIR QuestionnaireResponse (QR), and a score is determined if applicable

<div style="text-align: center;">
<img src="Workflow_Standard.svg" alt="MII PRO Workflow Pattern: Standard" width="40%"/>
</div>

**Capabilities used**: displayable, collectable

**Example**: Assessment of symptom severity with EORTC-QLQ questionnaires accompanying and following radiotherapy/systemic therapy treatment in oncology

---

#### Workflow Pattern 1: Direct Collection with Real-Time Calculation

This workflow pattern focuses on direct, i.e., non-delayed, completion of a questionnaire via a user interface (UI) and score calculation after the answers have been entered.

**Process**:

1. A patient completes a questionnaire via a UI by answering the contained questions
2. Based on the answers and the defined score calculation rules, the score is calculated in real time
3. Optionally, the answers and the calculated score are stored on a server, e.g., a FHIR server, for further processing
4. The calculated score is immediately displayed to the patient in the UI

<div style="text-align: center;">
<img src="Workflow_Capability-Echtzeit.svg" alt="MII PRO Workflow Pattern: Capability-Based Variant, Real-Time Calculation" width="40%"/>
</div>

**Capabilities used:** `[collectable, calculatable, displayable, extractable]`

**Example**: DiGA smartphone app with in-app score calculation

---

#### Workflow Pattern 2: Mobile Collection with Server-Side Calculation

This workflow pattern focuses on the sole completion of a questionnaire via a user interface on the client side and subsequent score calculation and storage on the server side.

**Process**:

1. A patient completes a questionnaire, e.g., via a mobile app, by answering the contained questions
2. Subsequently, the answers and, if applicable, information about the completed questionnaire are sent to the server
3. The server calculates the score based on the defined score calculation rules and, where applicable, extracts relevant answers as independent data
4. The calculated and extracted data are stored, e.g., on a FHIR server

<div style="text-align: center;">
<img src="Workflow_Capability-Server.svg" alt="MII PRO Workflow Pattern: Capability-Based Variant, Server-Side Calculation" width="50%"/>
</div>

**Capabilities used:**

- Client (Mobile App): `[collectable]`
- Server: `[populatable, calculatable, extractable]`

**Example**: Lightweight mobile PRO app

---

#### Workflow Pattern 3: Historical Recalculation

This workflow pattern describes the renewed, potentially automated, score calculation without further user interaction.

**Process**:

1. Previously collected answers to a questionnaire are provided to a service
2. The service loads the underlying questionnaire and the score calculation rules
3. The service calculates the score based on the new score calculation rules
4. The calculated and extracted data are stored, e.g., on a FHIR server

<div style="text-align: center;">
<img src="Workflow_Capability-Historisch.svg" alt="MII PRO Workflow Pattern: Capability-Based Variant, Historical Recalculation" width="40%"/>
</div>

**Capabilities used:** `[populatable, calculatable, extractable]`

**Example**: Migration to new scoring algorithms or data harmonization

---

#### Workflow Pattern 4: Clinical Results View

In the context of patient care or cohort data analysis, individual or aggregated datasets are viewed without recalculation.

**Process**:

1. An authorized user with read access selects data
2. The existing data, consisting of answers and associated stored scores, is displayed

**Capabilities used**: `[populatable, displayable]`

**Example**: Physician dashboard in the HIS

---

#### Workflow Pattern 5: Pure Data Collection

In the context of patient care, pure data collection without calculations takes place, e.g., retrospective transcription.

**Process**:

1. An authorized user (e.g., healthcare professional) captures the answers to a questionnaire
2. Answers are stored in a FHIR-conformant target structure, e.g., as a FHIR QuestionnaireResponse
3. Optionally, downstream scoring is performed, e.g., by external services

**Capabilities used**: `[collectable, extractable]`

**Example**: Paper-to-digital capture

---

### Score Representation

The various workflow patterns demonstrate that different forms of representation exist for displaying a score.

<div style="text-align: center;">
<img src="Workflow_Score_Repraesentation.svg" alt="MII PRO Workflow Pattern: Score Representation Layers" width="60%"/>
</div>

The fundamental representation form for a calculated score is its mapping as an independent item in a FHIR QuestionnaireResponse. If only the score and not the actual answers are relevant for further analyses, the calculated score can be extracted from the FHIR QuestionnaireResponse and represented as a FHIR Observation. A score extracted and stored in this way can, provided empirically validated rules for mapping to a domain-specific T-score exist and have been defined, be mapped to the domain-specific T-score.

<div style="text-align: center;">
<img src="Workflow_Domain_Mapping.svg" alt="MII PRO Domain Mapping Patterns" width="30%"/>
</div>

In this way, an instrument-independent evaluation and a domain-specific comparison of the collected data can be performed.

---

### Collection Context

A QuestionnaireResponse or score Observation on its own does not say *when in the
course of care or of a study* it was collected. Change scores, MCID/MID, trend
displays and register analyses need exactly that: the PHQ-9 at admission, at
discharge and three months later form a measurement series only if each
instance carries its position. The
[Collection Context](StructureDefinition-mii-ex-pro-collection-context.html)
extension (ballot comment HDB-1030) records it on the QuestionnaireResponse and
on every score Observation derived from it.

| Sub-extension | Content | Mode |
|---|---|---|
| `triggerType` | [Trigger event type](ValueSet-mii-vs-pro-trigger-event-type.html): baseline, pre-/post-intervention, discharge, follow-up, clinician- or patient-initiated … | routine |
| `triggerDate` | Date of the triggering event (surgery, discharge), **not** the completion date; follow-ups refer to the reference event | routine |
| `purpose` | [Collection purpose](ValueSet-mii-vs-pro-collection-purpose.html): screening, diagnostic assessment, monitoring, study endpoint | routine, optional |
| `protocol` | Canonical of the study or care-pathway protocol (PlanDefinition) | protocol |
| `protocolPosition` | Position in that protocol, e.g. visit code `FU-3M` | protocol |

At least `triggerType`, `purpose` or `protocol` is required (invariant `mii-pro-cc-1`); both
modes can be combined, e.g. when discharge is also the reference event of a study.
Event and purpose are independent: a PHQ-9 at admission is `baseline` with purpose
`screening`, the same instrument at discharge `discharge` with purpose `monitoring`.
Measurement series are formed on the event; the purpose explains why it was collected.

Rules:

* The form filler or the ordering system sets the context from the launch context
  or from `QuestionnaireResponse.basedOn` (CarePlan / ServiceRequest), never the
  patient. It is not the recall period inside an instrument ("over the last two weeks").
* Score Observations copy the value of the QuestionnaireResponse they are derived from
  (`derivedFrom`), so a series can be queried on Observations alone.
* `encounter` binds the collection to the treatment episode, `basedOn` to the
  collection plan; both are must-support on both profiles.
* A measurement series is subject + score code + collection context. The
  [PHQ-9 examples](Observation-mii-exa-pro-phq-9-observation.html) show baseline,
  [discharge](Observation-mii-exa-pro-phq-9-observation-discharge.html) and
  [3-month follow-up](Observation-mii-exa-pro-phq-9-observation-follow-up-3m.html).

The trigger event types extend the NHS Wales PROMs Trigger Event Type by
measurement-series positions, purpose concepts and study endpoints; the property
`axis` assigns each concept to event or purpose, and two value sets select them for
`triggerType` and `purpose`. The
[ConceptMap](ConceptMap-mii-cm-pro-trigger-event-type-to-wales.html) maps the events to Wales.
A fully modelled study example (protocol as PlanDefinition, participant plan as
CarePlan) is in the repository under `docs/discussion/hdb-1030-erhebungskontext/`.

---

### Implementation Patterns

#### Calculated Expressions

Scores are calculated using FHIRPath expressions:

```
// Simple sum
%resource.item.answer.value.weight().sum()

// Weighted sum with selection
%resource.item.where(linkId.matches('^item-[1-9]$')).answer.value.weight().sum()

// With variables for complex calculations
%rawScore = %resource.item.answer.value.weight().sum()
iif(%rawScore < 5, 'minimal', iif(%rawScore < 10, 'mild', 'moderate'))
```

#### Initial Expressions for Populatable

Pre-population from existing data:

```
// Single item
iif(%sourceResponse.exists(), %sourceResponse.item.where(linkId='q1').answer.value, {})

// With fallback
%sourceResponse.item.where(linkId='q1').answer.value | {}
```

#### Extraction to Observations

Transformation is performed via SDC extraction extensions or server-side logic:

```
* item.extension[observationExtract] = true
* item.code = $LNC#44261-6 "PHQ-9 total score"
```

---

### Best Practices

#### Capability Selection

The selection of capabilities should be guided by the use case:

- **Patient portals**: `[collectable, calculatable, displayable]`
- **Mobile apps**: Only `[collectable]` (minimal footprint)
- **Server systems**: `[populatable, calculatable, extractable]`
- **Reporting systems**: Only `[displayable]`

#### Performance Considerations

- UI-side calculations only for small questionnaires
- Server-side calculation for complex scores
- Caching of ObservationDefinitions
- Batch processing for historical data

#### Error Handling

- Validate all mandatory fields before score calculation
- Clear error messages for invalid values
- Fallback strategies for missing capabilities
- Logging of mapping errors
