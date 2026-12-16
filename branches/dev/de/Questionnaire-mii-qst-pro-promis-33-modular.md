# MII QST PRO PROMIS-33 (modular root) - MII IG PRO v2027.0.0-ballot.2

## Questionnaire: PROMIS-33 (PROMIS-29 Profile v2.1 + Cognitive Function SF 4a) — modular root (Experimentell) 

Dies ist die **modulare Wurzel** des PROMIS-33, ein Autorenformular: Sie enthält keine eigenen Items, sondern nur zwei Verweise auf die Sub-Questionnaires [PROMIS-29](Questionnaire-mii-qst-pro-promis-29.md) und [PROMIS Cognitive Function SF 4a](Questionnaire-mii-qst-pro-promis-cognitive-function-sf4a.md). Sie lässt sich so weder anzeigen noch ausfüllen, deshalb zeigt die Formularvorschau unten keine Fragen.

Für die Erhebung ist das **assemblierte Formular** [`mii-qst-pro-promis-33`](Questionnaire-mii-qst-pro-promis-33.md) zu verwenden: Es wird in Manifesten gepinnt und aus `QuestionnaireResponse.questionnaire` referenziert. Hintergrund und Assemblierung beschreibt die Seite [PROMIS-33](promis-33.md).

*  [Baumansicht](#tabs-tree) 
*  [Beispielanzeige](#tabs-sample) 
*  [Formularlogik](#tabs-logic) 

### Diesen Fragebogen testen

### Antworten zu diesem Fragebogen

Es sind derzeit keine QuestionnaireResponse-Instanzen für diesen Fragebogen in diesem IG definiert.



## Resource Content

```json
{
  "resourceType" : "Questionnaire",
  "id" : "mii-qst-pro-promis-33-modular",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire|2027.0.0-ballot.2",
    "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-modular|4.0.0"]
  },
  "language" : "en",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-versionAlgorithm",
    "valueCoding" : {
      "system" : "http://hl7.org/fhir/version-algorithm",
      "code" : "natural",
      "display" : "Natural"
    }
  },
  {
    "extension" : [{
      "url" : "displayable",
      "valueBoolean" : false
    },
    {
      "url" : "collectable",
      "valueBoolean" : false
    },
    {
      "url" : "calculatable",
      "valueBoolean" : true
    },
    {
      "url" : "extractable",
      "valueBoolean" : true
    },
    {
      "url" : "domainAligned",
      "valueBoolean" : true
    }],
    "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-ex-pro-questionnaire-capabilities"
  },
  {
    "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-assemble-expectation",
    "valueCode" : "assemble-root"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/cqf-knowledgeCapability",
    "valueCode" : "computable"
  }],
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-promis-33-modular",
  "version" : "2027.0.0-ballot.2",
  "title" : "PROMIS-33 (PROMIS-29 Profile v2.1 + Cognitive Function SF 4a) — modular root",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-16T12:13:39+00:00",
  "publisher" : "Medizininformatik-Initiative",
  "contact" : [{
    "name" : "Medizininformatik-Initiative",
    "telecom" : [{
      "system" : "url",
      "value" : "https://www.medizininformatik-initiative.de"
    },
    {
      "system" : "email",
      "value" : "office@medizininformatik-initiative.de"
    }]
  }],
  "description" : "PROMIS-33: PROMIS-29 Profile v2.1 plus PROMIS Cognitive Function SF 4a (eight domains, 33 items). MODULAR ROOT per SDC Modular Forms: two sub-questionnaire references, no inlined items — requires $assemble before use (assemble-expectation = assemble-root; cqf-knowledgeCapability computable). Not the questionnaire to pin or answer: the assembled, executable form is Questionnaire/mii-qst-pro-promis-33 (own canonical, see its derivedFrom).",
  "useContext" : [{
    "code" : {
      "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
      "code" : "focus"
    },
    "valueReference" : {
      "display" : "PROMIS (Patient-Reported Outcomes Measurement Information System) (https://www.healthmeasures.net/explore-measurement-systems/promis)"
    }
  },
  {
    "code" : {
      "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
      "code" : "focus"
    },
    "valueReference" : {
      "display" : "PROMIS National Center Deutschland (CPCOR Charité) — Curator of the official German translations provided by PCOR-MII (https://cpcor.charite.de/promis_national_center_deutschland)"
    }
  },
  {
    "code" : {
      "system" : "http://terminology.hl7.org/CodeSystem/usage-context-type",
      "code" : "focus"
    },
    "valueReference" : {
      "display" : "PROMIS Profile Instruments (https://www.healthmeasures.net/explore-measurement-systems/promis)"
    }
  }],
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "copyright" : "The FHIR Questionnaire resource (linkIds, extensions, score calculation logic, observation extraction definitions) is part of the MII PRO Module and is licensed under CC-BY 4.0.\n\nThe PROMIS items contained herein (item text, response options, scoring algorithms, IRT parameters) are © 2008–2024 PROMIS Health Organization and PROMIS Cooperative Group. PROMIS® is a registered trademark. See https://www.healthmeasures.net for the upstream license.\n\nThe official German translations are provided by PCOR-MII (Patient-Centered Outcomes Research within the Medizininformatik-Initiative) and curated by the PROMIS National Center Germany (CPCOR, Charité – Universitätsmedizin Berlin; head: Felix Fischer).\n\nInstitutional use outside the PCOR-MII / MII context requires a usage request to CPCOR: https://cpcor.charite.de/promis_national_center_deutschland/nutzungsanfragen\n\nLOINC® codes are © Regenstrief Institute, Inc. and used under the LOINC license: https://loinc.org/license/",
  "code" : [{
    "system" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-questionnaire-catalogue",
    "code" : "promis-promis33",
    "display" : "PROMIS-33 Questionnaire (PROMIS-29 + Cognitive Function SF 4a)"
  }],
  "item" : [{
    "extension" : [{
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-subQuestionnaire",
      "valueCanonical" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-promis-29|2027.0.0-ballot.2"
    }],
    "linkId" : "promis-33-module-promis-29",
    "text" : "Sub-questionnaire PROMIS-29 Profile v2.1 (mii-qst-pro-promis-29) not available. Unable to display all questions.",
    "type" : "display"
  },
  {
    "extension" : [{
      "url" : "http://hl7.org/fhir/uv/sdc/StructureDefinition/sdc-questionnaire-subQuestionnaire",
      "valueCanonical" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-promis-cognitive-function-sf4a|2027.0.0-ballot.2"
    }],
    "linkId" : "promis-33-module-cognitive-function-sf4a",
    "text" : "Sub-questionnaire PROMIS Cognitive Function SF 4a (mii-qst-pro-promis-cognitive-function-sf4a) not available. Unable to display all questions.",
    "type" : "display"
  }]
}

```
