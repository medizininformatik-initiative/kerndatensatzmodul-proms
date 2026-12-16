# PROMIS-33 - MII IG PRO v2027.0.0-ballot.2

## PROMIS-33

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

### Überblick

**Status**: Umgesetzt als erster **modularer Fragebogen** des Moduls (SDC Modular Forms) **Version**: 2027.0.0-ballot.2 **Zuletzt aktualisiert**: 2026-12-16

PROMIS-33 ist das PROMIS-29 Profile v2.1, erweitert um die Domäne Kognitive Funktion: die sieben 4-Item-Kurzformen plus Schmerzintensität des PROMIS-29 und die vier Items der PROMIS Cognitive Function Short Form 4a — acht Domänen, 33 Items. PCOR-MII erhebt diese Kombination als ein Instrument („PROMIS SF 4a, 8 Domänen“) an den Standorten, die nicht den PROMIS-16 einsetzen.

Das Modul kopiert die 33 Items **nicht** in einen dritten Fragebogen. PROMIS-33 entsteht aus den beiden vorhandenen Fragebögen mit dem SDC-Mechanismus für [modulare Formulare](http://hl7.org/fhir/uv/sdc/STU4/modular.html): Eine modulare Wurzel referenziert [PROMIS-29](promis-29.md) und [Cognitive Function SF 4a](promis-cognitive-function.md) als Sub-Questionnaires, die assemblierte Fassung zieht deren Items ein. Items, Antwortoptionen, Gewichte, Score-Items, FHIRPath-Variablen und die gebundene CQL-Library existieren damit genau einmal und ändern sich nur in ihrem Heimatfragebogen.

### Die zwei Ressourcen

| | | |
| :--- | :--- | :--- |
| Ressource | [`mii-qst-pro-promis-33-modular`](Questionnaire-mii-qst-pro-promis-33-modular.md) | [`mii-qst-pro-promis-33`](Questionnaire-mii-qst-pro-promis-33.md) |
| Rolle | Autorenform: zwei`display`-Items mit`sdc-questionnaire-subQuestionnaire`(versionierte Canonicals), keine eingebetteten Items | ausführbare Form: alle Items beider Sub-Questionnaires an der Stelle der Display-Items, inklusive Score-Items, Variablen und`cqf-library` |
| Profile | `mii-pr-pro-questionnaire`,[SDC Modular Questionnaire](http://hl7.org/fhir/uv/sdc/STU4/StructureDefinition-sdc-questionnaire-modular.html) | `mii-pr-pro-questionnaire` |
| `assemble-expectation` | `assemble-root`— vor Gebrauch`$assemble`nötig | keine (Assembly erfolgt) |
| `cqf-knowledgeCapability` | `computable` | `executable` |
| Herkunft | — | `derivedFrom`= modulare Wurzel;`sdc-questionnaire-assembledFrom`= PROMIS-29 und Cognitive Function SF 4a, je mit Version |
| Capabilities | so nicht displayable / collectable | displayable, collectable, calculatable, extractable, domainAligned |
| Verwendung | Quelle für die Neu-Assemblierung nach einer Änderung in einem Sub-Questionnaire | **in Manifesten pinnen, aus `QuestionnaireResponse.questionnaire` referenzieren, dagegen validieren** |

Die Sub-Questionnaires deklarieren `assemble-expectation = independent-root-or-child`: Sie bleiben eigenständig nutzbar und sind als Kindmodule sicher.

**Eine bewusste Abweichung von SDC.** SDC verlangt, dass ein gespeichertes assembliertes Questionnaire dieselbe URL und Version wie seine Wurzel trägt. In einem IG-Paket funktioniert das nicht: Der IG Publisher verweigert zwei Ressourcen unter einer Canonical („URL is also used by“), und ein Validator, der `QuestionnaireResponse.questionnaire` auflöst, träfe zufällig eine der beiden — gegen die Wurzel scheitert jedes beantwortete Item mit „linkId nicht gefunden“. Das Paket führt die Wurzel deshalb unter eigener Canonical (`…-modular`) und die assemblierte Fassung unter der schlichten Canonical; `derivedFrom` und `assembledFrom` halten die Verbindung. Beides ist mit dem FHIR-Validator geprüft: Die Beispielantwort validiert gegen die assemblierte Fassung fehlerfrei und scheitert gegen die Wurzel mit zehn Fehlern „linkId nicht gefunden“.

### Assemblierung

Die assemblierte Fassung wird **generiert**, nicht geschrieben: `scripts/assemble-questionnaire.py` setzt die SDC-Assembly-Regeln offline auf der SUSHI-Ausgabe um (Abgleich von `language`, `meta.security` und den SDC-Kontext-Extensions; Propagation von `cqf-library` an die Wurzel und von `variable`-Extensions an das umgebende Item mit Eindeutigkeitsprüfung; `assemble-root` entfällt, `computable` → `executable`; Fehler bei doppelten `linkId`s, Rekursion oder Extraktions-/Populations-Extensions auf einer Sub-Wurzel). Nach jeder Änderung an PROMIS-29 oder Cognitive Function SF 4a:

```
sushi .
python3 scripts/assemble-questionnaire.py mii-qst-pro-promis-33-modular

```

Das Ergebnis liegt eingecheckt unter `input/predefined-resources/`. Ein Server mit `$assemble` erzeugt aus der Wurzel dieselbe Form.

### Items, Scores, Antwort

* **linkIds** sind die der Sub-Questionnaires: Gruppen `PROMIS-29.*` und `PROMIS-CognitiveFunction-SF4a`, Items `promis-*` (PROMIS-29) und `promis-cognition-*` (Cognitive Function). Ein Präfix war nicht nötig, die Mengen sind disjunkt.
* **Scores**: die PROMIS-29-Domänen-Roh- und -T-Scores (Gruppe `PROMIS-29.Scores`, FHIRPath als Client-Kanal plus CQL-Library `mii-lib-pro-promis-29` als Server-Kanal) und Roh- und T-Score der Kognitiven Funktion — unverändert wie in den Sub-Questionnaires. Einen PROMIS-33-Gesamtscore gibt es nicht.
* **Codes**: `Questionnaire.code` trägt den MII-Katalogcode `promis-promis33`; die LOINC-Panels bleiben bei den Sub-Questionnaires (62337-1, 81525-8). LOINC kennt kein PROMIS-33-Panel.
* **Beispiel**: [`mii-exa-pro-promis-33-response`](QuestionnaireResponse-mii-exa-pro-promis-33-response.md) — die PROMIS-29-Beispielantworten plus vier Antworten zur Kognitiven Funktion (Rohwert 14, T-Score 43,86), mit Bezug auf die assemblierte Fassung.

### Verhältnis zu PROMIS-16

PROMIS-16 und PROMIS-33 sind die beiden Standortvarianten des PCOR-MII-Erhebungsplans. Sie überlappen in elf Items; die Domäne Kognitive Funktion nutzt in beiden Instrumenten **verschiedene** Items (PC27r/PC-CaPS3r vs. PC2r/PC35r/PC36r/PC42r), keines lässt sich aus dem anderen ableiten — siehe [PROMIS-16](promis-16.md).

### Lizenz

PROMIS-Items © PROMIS Health Organization; deutsche Übersetzungen kuratiert durch CPCOR Charité. Das `copyright` von Wurzel und assemblierter Fassung ist die geschichtete PROMIS-Attribution des Moduls (RuleSet `PROMIS_Copyright_DE`); institutionelle Nutzung außerhalb von PCOR-MII erfordert eine Nutzungsanfrage — siehe [PROMIS-Lizenzierung](promis.md).

