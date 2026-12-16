The Score Instance profile defines the structure of concrete score observations. It ensures that all PRO scores are documented consistently, including traceability back to the originating QuestionnaireResponse and to the corresponding ObservationDefinition. A score Observation can declare this profile directly; where the module defines an instrument-specific score profile (PHQ-9 score, PROMIS Depression T-score and so on), that profile derives from this one and should be declared instead.

**Core elements:**
- Status (final, preliminary, and so on)
- A code carrying the score type (LOINC or an MII code)
- valueQuantity with the numeric score
- A derivedFrom reference to the QuestionnaireResponse
- An instantiates reference to the ObservationDefinition (R5 backport)

**Example** — a score observation conforming to this profile: [PHQ-9 score](Observation-mii-exa-pro-phq-9-observation.html).
