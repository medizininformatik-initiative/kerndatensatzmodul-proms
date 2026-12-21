# Profiles - MII IG PRO v2027.0.0-ballot.2

## Profiles

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Basisprofile

Das MII PRO Modul definiert vier generische Basisprofile, die für jedes PRO-Instrument gelten. Es sind reguläre, direkt verwendbare Profile (`abstract = false`): Ein Fragebogen, ein ausgefüllter Fragebogen oder ein Score deklariert das Basisprofil in `meta.profile` und wird dagegen validiert. Ein instrumentenspezifisches Profil ist dafür nicht nötig. Die beiden Profile für Questionnaire und QuestionnaireResponse leiten von der SDC-Spezifikation ab, die beiden Score-Profile für Observation und ObservationDefinition direkt von der FHIR-Spezifikation.

### Übersicht

| | | | |
| :--- | :--- | :--- | :--- |
| [MII_PR_PRO_Questionnaire](StructureDefinition-mii-pr-pro-questionnaire.md) | Questionnaire | SDC Questionnaire | Grundlage für alle PRO-Fragebögen |
| [MII_PR_PRO_QuestionnaireResponse](StructureDefinition-mii-pr-pro-questionnaire-response.md) | QuestionnaireResponse | SDC QuestionnaireResponse | Struktur ausgefüllter Fragebögen |
| [MII_PR_PRO_Score_Blueprint](StructureDefinition-mii-pr-pro-score-blueprint.md) | ObservationDefinition | FHIR R4 | Vorlagen für PRO-Score-Definitionen |
| [MII_PR_PRO_Score_Instance](StructureDefinition-mii-pr-pro-score-instance.md) | Observation | FHIR R4 | Konkrete Score-Observations |

### Verwendung der Profile

* **Questionnaire**: Jeder Fragebogen des Moduls ist eine Instanz von `MII_PR_PRO_Questionnaire`. Instrumentenspezifische Questionnaire-Profile gibt es nicht; das Instrument wird über die Canonical-URL und `code` der Questionnaire-Ressource identifiziert.
* **QuestionnaireResponse**: Jeder ausgefüllte Fragebogen ist eine Instanz von `MII_PR_PRO_QuestionnaireResponse` und nennt seinen Fragebogen in `QuestionnaireResponse.questionnaire`.
* **ObservationDefinition**: Jede Score-Definition ist eine Instanz von `MII_PR_PRO_Score_Blueprint`.
* **Observation**: Ein Score ist eine Instanz von `MII_PR_PRO_Score_Instance`. Für einige Instrumente definiert das Modul zusätzlich instrumentenspezifische Score-Profile, die davon ableiten und Score-Code und Wertebereich festlegen (zum Beispiel den PHQ-9-Summenscore oder die T-Scores der PROMIS-29-Domänen). Wo es ein solches Profil gibt, sollte die Score-Observation es deklarieren, sonst das Basisprofil.

### Validierung

Eine Ressource wird gegen das Profil validiert, das sie in `meta.profile` deklariert; einem Validator kann das Profil auch ausdrücklich mitgegeben werden. Ob eine QuestionnaireResponse zu ihrem Fragebogen passt (linkIds, erlaubte Antworten), wird über `QuestionnaireResponse.questionnaire` geprüft, nicht über das Profil.

### Vorteile

* **Konsistenz**: Alle PRO-Implementierungen folgen derselben Grundstruktur
* **Niedrige Einstiegshürde**: Ein neues Instrument braucht eine Questionnaire-Ressource, keinen neuen Satz Profile
* **Wartbarkeit**: Änderungen an gemeinsamen Strukturen erfolgen zentral in den Basisprofilen
* **Interoperabilität**: Generische Verarbeitung ist möglich, weil jedes Instrument dieselben Profile verwendet

