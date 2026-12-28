# MII CS PRO Launch Context - MII IG PRO v2027.0.0

## CodeSystem: MII CS PRO Launch Context 

Dieses CodeSystem wird in der Definition der folgenden ValueSets referenziert:

* This CodeSystem is not used here; it may be used elsewhere (e.g. specifications and/or implementations that use this content)

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "CodeSystem",
  "id" : "mii-cs-pro-launch-context",
  "language" : "en",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-launch-context",
  "version" : "2027.0.0",
  "name" : "MII_CS_PRO_Launch_Context",
  "title" : "MII CS PRO Launch Context",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-12-28T20:45:58+00:00",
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
  "description" : "Names of launch context variables that questionnaires of the MII PRO module declare with the SDC launchContext extension, in addition to the names defined by SDC. A questionnaire that reads such a variable in a FHIRPath expression declares it with a code from this CodeSystem.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "caseSensitive" : true,
  "content" : "complete",
  "count" : 1,
  "concept" : [{
    "code" : "sourceResponse",
    "display" : "Source QuestionnaireResponse",
    "definition" : "A completed QuestionnaireResponse of the same questionnaire whose answers are used to pre-populate the form. Available in FHIRPath expressions as %sourceResponse.",
    "designation" : [{
      "language" : "de",
      "value" : "Ausgangs-QuestionnaireResponse"
    }]
  }]
}

```
