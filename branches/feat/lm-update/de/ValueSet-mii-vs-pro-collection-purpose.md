# MII VS PRO Collection Purpose - MII IG PRO v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* [**Artefaktübersicht**](artifacts.md)
* **MII VS PRO Collection Purpose**

## ValueSet: MII VS PRO Collection Purpose 

| | |
| :--- | :--- |
| *Offizielle URL*:https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/ValueSet/mii-vs-pro-collection-purpose | *Version*:2027.0.0-ballot.2 |
| Draft Stand: 2026-11-30 | *Maschinenlesbarer Name*:MII_VS_PRO_Collection_Purpose |

 
Purpose of a PRO collection (collection context, HDB-1030): the purpose-axis concepts of MII CS PRO Trigger Event Type plus Other and Unknown. 

 **References** 

* [MII EX PRO Collection Context](StructureDefinition-mii-ex-pro-collection-context.md)

### Logical Definition (CLD)

 

### Expansion

-------

 [Beschreibung der obigen Tabelle(n)](http://build.fhir.org/ig/FHIR/ig-guidance/readingIgs.html#terminology). 



## Resource Content

```json
{
  "resourceType" : "ValueSet",
  "id" : "mii-vs-pro-collection-purpose",
  "language" : "en",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/ValueSet/mii-vs-pro-collection-purpose",
  "version" : "2027.0.0-ballot.2",
  "name" : "MII_VS_PRO_Collection_Purpose",
  "title" : "MII VS PRO Collection Purpose",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-11-30T17:11:26+00:00",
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
  "description" : "Purpose of a PRO collection (collection context, HDB-1030): the purpose-axis concepts of MII CS PRO Trigger Event Type plus Other and Unknown.",
  "jurisdiction" : [{
    "coding" : [{
      "system" : "urn:iso:std:iso:3166",
      "code" : "DE",
      "display" : "Germany"
    }]
  }],
  "compose" : {
    "include" : [{
      "system" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-trigger-event-type",
      "concept" : [{
        "code" : "screening"
      },
      {
        "code" : "diagnostic"
      },
      {
        "code" : "monitoring"
      },
      {
        "code" : "study-endpoint"
      },
      {
        "code" : "other"
      },
      {
        "code" : "unknown"
      }]
    }]
  }
}

```
