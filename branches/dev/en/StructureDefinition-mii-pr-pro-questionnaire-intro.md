The Questionnaire profile is the basis for all PRO questionnaires. It inherits from the [SDC Questionnaire](https://hl7.org/fhir/uv/sdc/STU3/StructureDefinition-sdc-questionnaire.html) profile and extends it with MII-specific capabilities and extensions. Every questionnaire of the module (PHQ-9, EQ-5D-5L, PROMIS-29 and so on) is a direct instance of this profile; there are no instrument-specific Questionnaire profiles.

**Core elements:**
- A mandatory URL for unambiguous identification
- Status and version for lifecycle management
- Capability extensions governing behaviour (displayable, collectable, calculatable, extractable)
- SDC extensions for advanced functionality (rendering, calculation, extraction)

**Example** — a questionnaire conforming to this profile: [PHQ-9](Questionnaire-mii-qst-pro-phq-9.html).
