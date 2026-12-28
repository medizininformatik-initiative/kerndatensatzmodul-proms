The QuestionnaireResponse profile standardises the structure of completed questionnaires. It inherits from the [SDC QuestionnaireResponse](https://hl7.org/fhir/uv/sdc/STU3/StructureDefinition-sdc-questionnaireresponse.html) profile and ensures that all PRO answers can be captured and processed consistently. Every completed questionnaire is a direct instance of this profile; which instrument it belongs to follows from `QuestionnaireResponse.questionnaire`.

**Core elements:**
- A reference to the corresponding Questionnaire
- A mandatory status (completed, in-progress, and so on)
- Structured items carrying the answers
- An authored timestamp for chronological documentation

**Example** — a response conforming to this profile: [PHQ-9 response](QuestionnaireResponse-mii-exa-pro-phq-9-response.html).
