Das QuestionnaireResponse-Profil standardisiert die Struktur ausgefüllter Fragebögen. Es erbt vom [SDC QuestionnaireResponse](https://hl7.org/fhir/uv/sdc/STU3/StructureDefinition-sdc-questionnaireresponse.html) Profil und stellt sicher, dass alle PRO-Antworten konsistent erfasst und verarbeitet werden können. Jeder ausgefüllte Fragebogen ist eine direkte Instanz dieses Profils; zu welchem Instrument er gehört, ergibt sich aus `QuestionnaireResponse.questionnaire`.

**Kernelemente:**
- Referenz zum zugehörigen Questionnaire
- Verpflichtender Status (completed, in-progress, etc.)
- Strukturierte Items mit Antworten
- Authored-Zeitstempel für Verlaufsdokumentation

**Beispiel** — eine Antwort, die diesem Profil entspricht: [PHQ-9-Antwort](QuestionnaireResponse-mii-exa-pro-phq-9-response.html).
