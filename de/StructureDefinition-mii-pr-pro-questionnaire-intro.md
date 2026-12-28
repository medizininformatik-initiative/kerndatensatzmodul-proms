Das Questionnaire-Profil bildet die Grundlage für alle PRO-Fragebögen. Es erbt vom [SDC Questionnaire](https://hl7.org/fhir/uv/sdc/STU3/StructureDefinition-sdc-questionnaire.html) Profil und erweitert es mit MII-spezifischen Capabilities und Extensions. Jeder Fragebogen des Moduls (z.B. PHQ-9, EQ-5D-5L, PROMIS-29) ist eine direkte Instanz dieses Profils; instrumentenspezifische Questionnaire-Profile gibt es nicht.

**Kernelemente:**
- Verpflichtende URL zur eindeutigen Identifikation
- Status und Version für Lifecycle-Management
- Capability-Extensions zur Verhaltenssteuerung (displayable, collectable, calculatable, extractable)
- SDC-Extensions für erweiterte Funktionalität (Rendering, Berechnung, Extraktion)

**Beispiel** — ein Fragebogen, der diesem Profil entspricht: [PHQ-9](Questionnaire-mii-qst-pro-phq-9.html).
