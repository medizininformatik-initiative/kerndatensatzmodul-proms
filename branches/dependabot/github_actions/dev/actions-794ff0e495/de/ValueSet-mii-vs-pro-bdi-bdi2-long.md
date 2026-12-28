# MII VS PRO BDI-II (Long Answer List) - MII IG PRO v2027.0.0

## ValueSet: MII VS PRO BDI-II (Long Answer List) (Experimentell) 

 **References** 

* [MII QST PRO BDI-II](Questionnaire-mii-qst-pro-bdi-bdi2.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mii-vs-pro-bdi-bdi2-long",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/ValueSet/mii-vs-pro-bdi-bdi2-long",
  "version" : "2027.0.0",
  "name" : "MII_VS_PRO_BDI_BDI2_AnswerListLong",
  "title" : "MII VS PRO BDI-II (Long Answer List)",
  "status" : "active",
  "experimental" : true,
  "date" : "2026-12-28T19:10:52+00:00",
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
  "description" : "MII VS PRO BDI-II ValueSet for Beck Depression Inventory II (BDI-II) Questionnaire",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-bdi-bdi2",
      "concept" : [{
        "code" : "bdi-bdi2-answer-0"
      },
      {
        "code" : "bdi-bdi2-answer-1a"
      },
      {
        "code" : "bdi-bdi2-answer-2a"
      },
      {
        "code" : "bdi-bdi2-answer-3a"
      },
      {
        "code" : "bdi-bdi2-answer-1b"
      },
      {
        "code" : "bdi-bdi2-answer-2b"
      },
      {
        "code" : "bdi-bdi2-answer-3b"
      }]
    }]
  }
}

```
