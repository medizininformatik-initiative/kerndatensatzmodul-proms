# MII ObsDef PRO PROMIS Global Health Physical T-Score - MII IG PRO v2027.0.0-ballot.2

## ObservationDefinition: MII ObsDef PRO PROMIS Global Health Physical T-Score 

-------

**English**

-------

Profile: [MII PR PRO Score Blueprint / Template](StructureDefinition-mii-pr-pro-score-blueprint.md) version: 2027.0.0-ballot.2

**ArtifactVersion**: 2027.0.0-ballot.2

**CQF Citation**: PROMIS Global Health Scoring Manual (HealthMeasures, 6 March 2017), Appendix 1: PROMIS Scale v1.0/v1.1/v1.2 - Global Health short form conversion tables. https://www.healthmeasures.net

**category**: Survey

**code**: PROMIS-10 Global Physical Health (GPH) score T-score

**permittedDataType**: Quantity

**multipleResultsAllowed**: false

**method**: PROMIS Scale v1.2 - Global Health (raw sum to T-score conversion table, Scoring Manual Appendix 1)

### QuantitativeDetails

| | | |
| :--- | :--- | :--- |
| - | **Unit** | **DecimalPrecision** |
| * | {score} | 1 |

### QualifiedIntervals

| | | | |
| :--- | :--- | :--- | :--- |
| - | **Category** | **Range** | **Context** |
| * | absolute range | 16.2-67.7 | PROMIS T-Score metric (Mean=50, SD=10) |



## Resource Content

```json
{
  "resourceType" : "ObservationDefinition",
  "id" : "mii-obsdef-pro-promis-global-health-physical-tscore",
  "meta" : {
    "profile" : ["https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-score-blueprint|2027.0.0-ballot.2"]
  },
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/artifact-version",
    "valueString" : "2027.0.0-ballot.2"
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/cqf-citation",
    "valueString" : "PROMIS Global Health Scoring Manual (HealthMeasures, 6 March 2017), Appendix 1: PROMIS Scale v1.0/v1.1/v1.2 - Global Health short form conversion tables. https://www.healthmeasures.net"
  }],
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "survey"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://loinc.org",
      "code" : "71971-6",
      "display" : "PROMIS-10 Global Physical Health (GPH) score T-score"
    },
    {
      "system" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-score-catalogue",
      "code" : "promis-global-health-physical-tscore",
      "display" : "PROMIS Global Health - Global Physical Health T-Score"
    }]
  },
  "permittedDataType" : ["Quantity"],
  "multipleResultsAllowed" : false,
  "method" : {
    "text" : "PROMIS Scale v1.2 - Global Health (raw sum to T-score conversion table, Scoring Manual Appendix 1)"
  },
  "quantitativeDetails" : {
    "unit" : {
      "coding" : [{
        "system" : "http://unitsofmeasure.org",
        "code" : "{score}",
        "display" : "{score}"
      }]
    },
    "decimalPrecision" : 1
  },
  "qualifiedInterval" : [{
    "category" : "absolute",
    "range" : {
      "extension" : [{
        "url" : "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-ex-pro-score-score-health-correlation",
        "valueCodeableConcept" : {
          "coding" : [{
            "system" : "http://terminology.hl7.org/CodeSystem/measure-improvement-notation",
            "code" : "increase"
          }],
          "text" : "Higher scores indicate better global physical health"
        }
      }],
      "low" : {
        "value" : 16.2
      },
      "high" : {
        "value" : 67.7
      }
    },
    "context" : {
      "text" : "PROMIS T-Score metric (Mean=50, SD=10)"
    }
  }]
}

```
