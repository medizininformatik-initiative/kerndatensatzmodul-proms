# Profiles - MII IG PRO v2027.0.0-ballot.2

## Profiles

### Base Profiles

The MII PRO module defines four generic base profiles that apply to every PRO instrument. They are regular, directly usable profiles (`abstract = false`): a questionnaire, a completed questionnaire or a score declares the base profile in `meta.profile` and is validated against it. No instrument-specific profile is needed to use them. The two profiles for Questionnaire and QuestionnaireResponse derive from the SDC specification, the two score profiles for Observation and ObservationDefinition derive directly from the FHIR specification.

### Overview

| | | | |
| :--- | :--- | :--- | :--- |
| [MII_PR_PRO_Questionnaire](StructureDefinition-mii-pr-pro-questionnaire.md) | Questionnaire | SDC Questionnaire | Basis for all PRO questionnaires |
| [MII_PR_PRO_QuestionnaireResponse](StructureDefinition-mii-pr-pro-questionnaire-response.md) | QuestionnaireResponse | SDC QuestionnaireResponse | Structure of completed questionnaires |
| [MII_PR_PRO_Score_Blueprint](StructureDefinition-mii-pr-pro-score-blueprint.md) | ObservationDefinition | FHIR R4 | Templates for PRO score definitions |
| [MII_PR_PRO_Score_Instance](StructureDefinition-mii-pr-pro-score-instance.md) | Observation | FHIR R4 | Concrete score observations |

### How the Profiles Are Used

* **Questionnaire**: every questionnaire of the module is an instance of `MII_PR_PRO_Questionnaire`. There are no instrument-specific Questionnaire profiles; the instrument is identified by the canonical URL and `code` of the Questionnaire resource.
* **QuestionnaireResponse**: every completed questionnaire is an instance of `MII_PR_PRO_QuestionnaireResponse` and names its questionnaire in `QuestionnaireResponse.questionnaire`.
* **ObservationDefinition**: every score definition is an instance of `MII_PR_PRO_Score_Blueprint`.
* **Observation**: a score is an instance of `MII_PR_PRO_Score_Instance`. For some instruments the module additionally defines instrument-specific score profiles that derive from it and fix the score code and value range (for example the PHQ-9 total score or the PROMIS-29 domain T-scores). Where such a profile exists, a score Observation should declare it; otherwise it declares the base profile.

### Validation

A resource is validated against the profile it declares in `meta.profile`; a validator can also be given the profile explicitly. Whether a QuestionnaireResponse matches its questionnaire (linkIds, allowed answers) is checked through `QuestionnaireResponse.questionnaire`, not through the profile.

### Benefits

* **Consistency**: all PRO implementations follow the same base structure
* **Low entry barrier**: a new instrument needs a Questionnaire resource, not a new set of profiles
* **Maintainability**: changes to shared structures happen centrally in the base profiles
* **Interoperability**: generic processing is possible because every instrument uses the same profiles

