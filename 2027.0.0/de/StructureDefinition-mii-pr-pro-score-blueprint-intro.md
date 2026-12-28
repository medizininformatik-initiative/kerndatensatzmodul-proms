Das Score Blueprint Profil definiert die Struktur für ObservationDefinitions, die als Vorlagen für PRO-Scores dienen. Es beschreibt, welche Scores ein Instrument produziert, einschließlich Wertebereiche, Einheiten und Referenzbereiche. Jede Score-Definition (z.B. PHQ-9 Gesamtscore, EQ-5D-5L Index) ist eine direkte Instanz dieses Profils.

**Kernelemente:**
- Code zur eindeutigen Score-Identifikation (typischerweise LOINC)
- QuantitativeDetails mit Einheiten und Wertebereichen
- QualifiedInterval für Referenzbereiche (z.B. klinische Cut-offs)
- Populationsspezifische Normwerte
- Health-Correlation Extension für Score-Interpretationsrichtung

**Beispiel** — eine Score-Definition, die diesem Profil entspricht: [BDI-II-Score-Definition](ObservationDefinition-mii-obsdef-pro-score-bdi-ii.html).
