# Guidance for Implementers - MII IG PRO v2027.0.0-ballot.2

## Guidance for Implementers

Diese Seite enthält Übersetzungen aus der Originalsprache, in der der Leitfaden verfasst wurde. Informationen zu diesen Übersetzungen und Anweisungen zum Abgeben von Feedback zu den Übersetzungen finden Sie [hier](translationinfo.md).

Technische Hinweise für **Datenintegrationszentren (DIZ) und KIS-Integrationen**: ETL-Strecken, Scoring-Services und klinische Systeme, die Ressourcen des PRO-Moduls übernehmen, transformieren oder anzeigen. Hersteller von Patienten-Apps, Portalen, Formular-Renderern und Formularservern beginnen mit den [Hinweisen für ePRO-Systeme](epro-guidance.md).

### Was zu implementieren ist, nach Rolle

| | | | |
| :--- | :--- | :--- | :--- |
| **Formular-Renderer / ePRO-App** | Questionnaire (mit SDC-Extensions) | QuestionnaireResponse | [Hinweise für ePRO-Systeme](epro-guidance.md) |
| **KIS-Integration** | QuestionnaireResponse, Score-Observations | Anzeige, Workflows | [Workflows](workflows.md),[Abgeleitete Metriken](derived-metrics.md) |
| **ETL- / DIZ-Strecke** | Primärsystemdaten, QuestionnaireResponses | Observations konform zu den Score-Profilen, mit übernommenem[Erhebungskontext](workflows.md#collection-context) | [Scoring](scoring.md)(Kanäle B/C),[Validierung](validation.md) |
| **Scoring-Service** | QuestionnaireResponse | Score-Observation | [Scoring](scoring.md)(Kanal B, CQL) |

### Die fünf Regeln, die jede Implementierung einhalten muss

1. **Erst die Capabilities-Extension lesen.**Ein Questionnaire deklariert maschinenlesbar, ob es displayable, collectable, calculatable, extractable, populatable ist —[Details](questionnaire-capabilities.md). Der BDI-II etwa ist**nicht**displayable (Lizenz); seine Itemtexte zu rendern ist eine Lizenzverletzung, kein Bug.
1. **Niemals Antwortkodierungen erfinden.**Antworten tragen die Codes der gebundenen Antwortskala (`answerOption`oder`answerValueSet`) — mit`system`und`code`, nie nackte Integer. An diesen Codes hängen die Scoring-Gewichte (`itemWeight`) ([ID-Systematik](id-systematics.md)).
1. **linkIds sind kanonisch und instrumentenübergreifend.**Dieselbe Frage trägt über Instrumente hinweg denselben linkId (PHQ-D-Block-Namespace: PHQ-9/PHQ-15/GAD-7). Nicht ummappen; Daten aus Fremdnummerierungen werden über die mitgelieferten ConceptMaps überbrückt.
1. **Clientseitige Scores sind Komfort, serverseitige sind maßgeblich.**Wer Kanal-A-Calculated-Expressions rendert, kennzeichnet das Ergebnis als vorläufig; die maßgebliche Score-Observation kommt aus Kanal B — einschließlich der Medizinprodukte-Abgrenzung auf der[Scoring](scoring.md)-Seite.
1. **Gegen das versionierte Package validieren**, nicht gegen den CI-Build:`de.medizininformatikinitiative.kerndatensatz.pros`aus der[Package-Registry](https://packages.simplifier.net/de.medizininformatikinitiative.kerndatensatz.pros). Die[Validierungs](validation.md)-Seite beschreibt die Terminologieserver-Anforderungen (deutsche Displays!) und bekannte Validator-Fallen.

### Hinweise für Renderer

Die Fragebögen nutzen SDC-Rendering- und Verhaltens-Extensions (Calculated Expressions, enableWhen, Variablen, Item Control). Renderer, die die `translation`-Extension ignorieren, können die DE-primären Darstellungsvarianten nutzen, wo vorhanden (z. B. `mii-qst-pro-promis-29-de`) — reine Darstellungsvarianten; die EN-primäre Ressource bleibt maßgeblich. Testseiten rendern mit LHC-Forms und SMART App Launch; sowohl inline `answerOption`- als auch `answerValueSet`-gebundene Skalen müssen auflösen.

### Bezug der Artefakte

* **Package (Build-Zeit, reproduzierbar):** `fhir install de.medizininformatikinitiative.kerndatensatz.pros@<version>`
* **Gerenderte Artefakte (menschliches Review):** die [Artefakt](artifacts.md)-Seiten dieses IG
* Ein Laufzeit-Verteilkanal steht auf der Roadmap: [Nationaler Fragebogenserver](national-questionnaire-server.md).

