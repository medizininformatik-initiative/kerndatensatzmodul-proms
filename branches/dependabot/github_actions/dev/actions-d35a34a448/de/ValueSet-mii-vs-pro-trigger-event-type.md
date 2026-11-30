# MII VS PRO Trigger Event Type - MII IG PRO v2027.0.0-ballot.2

* [**Table of Contents**](toc.md)
* [**Artefaktübersicht**](artifacts.md)
* **MII VS PRO Trigger Event Type**

## ValueSet: MII VS PRO Trigger Event Type 

| | |
| :--- | :--- |
| *Offizielle URL*:https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/ValueSet/mii-vs-pro-trigger-event-type | *Version*:2027.0.0-ballot.2 |
| Draft Stand: 2026-11-30 | *Maschinenlesbarer Name*:MII_VS_PRO_Trigger_Event_Type |

 
Triggering events of a PRO collection (collection context, HDB-1030): the event-axis concepts of MII CS PRO Trigger Event Type plus Other and Unknown. 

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
  "id" : "mii-vs-pro-trigger-event-type",
  "language" : "en",
  "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/ValueSet/mii-vs-pro-trigger-event-type",
  "version" : "2027.0.0-ballot.2",
  "name" : "MII_VS_PRO_Trigger_Event_Type",
  "title" : "MII VS PRO Trigger Event Type",
  "status" : "draft",
  "experimental" : false,
  "date" : "2026-11-30T18:28:36+00:00",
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
  "description" : "Triggering events of a PRO collection (collection context, HDB-1030): the event-axis concepts of MII CS PRO Trigger Event Type plus Other and Unknown.",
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
        "code" : "onboarding"
      },
      {
        "code" : "primary-care"
      },
      {
        "code" : "referral"
      },
      {
        "code" : "outpatient-appointment"
      },
      {
        "code" : "baseline"
      },
      {
        "code" : "pre-intervention"
      },
      {
        "code" : "post-intervention"
      },
      {
        "code" : "discharge"
      },
      {
        "code" : "follow-up"
      },
      {
        "code" : "clinician-initiated"
      },
      {
        "code" : "patient-initiated"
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
