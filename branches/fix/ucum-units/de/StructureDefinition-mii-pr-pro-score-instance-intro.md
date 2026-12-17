Das Score Instance Profil definiert die Struktur für konkrete Score-Observations. Es stellt sicher, dass alle PRO-Scores konsistent dokumentiert werden, einschließlich der Rückverfolgbarkeit zur ursprünglichen QuestionnaireResponse und der zugehörigen ObservationDefinition. Eine Score-Observation kann dieses Profil direkt deklarieren; wo das Modul ein instrumentenspezifisches Score-Profil definiert (z.B. PHQ-9 Score, PROMIS Depression T-Score), leitet dieses von hier ab und sollte stattdessen deklariert werden.

**Kernelemente:**
- Status (final, preliminary, etc.)
- Code mit Score-Typ (LOINC oder MII-Code)
- ValueQuantity mit numerischem Score
- DerivedFrom-Referenz zur QuestionnaireResponse
- Instantiates-Referenz zur ObservationDefinition (R5 Backport)

**Beispiel** — eine Score-Observation, die diesem Profil entspricht: [PHQ-9-Score](Observation-mii-exa-pro-phq-9-observation.html).
