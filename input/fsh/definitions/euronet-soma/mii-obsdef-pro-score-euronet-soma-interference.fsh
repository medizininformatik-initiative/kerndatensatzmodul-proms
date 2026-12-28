// EURONET-SOMA (Rief et al. 2017) — interference caused by bodily symptoms.
// Single item on a numeric rating scale 0-10; no sum score with the other item.
// The definition gives the item its Observation code, so that observation-based
// extraction of the questionnaire item yields a coded Observation (GitHub issue #158).

Instance: mii-obsdef-pro-score-euronet-soma-interference
InstanceOf: mii-pr-pro-score-blueprint
Title: "MII ObsDef PRO Score EURONET-SOMA Symptom Interference"
Description: "EURONET-SOMA symptom interference (0-10) — interference of bodily symptoms with daily life during the last 7 days, single item"
Usage: #definition
* insert ObsDefVersion
* insert MetaProfile(https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-score-blueprint)

* category.coding = http://terminology.hl7.org/CodeSystem/observation-category#survey
* code.coding[mii] = $mii-cs-pro-score-catalogue#euronet-soma-interference "EURONET-SOMA Symptom Interference (0-10)"
* permittedDataType = #Quantity
* multipleResultsAllowed = false
* quantitativeDetails.unit = $UCUM#{score}
* quantitativeDetails.decimalPrecision = 0

// Range and direction (higher = more burden)
* qualifiedInterval[0].category = #absolute
* qualifiedInterval[0].range.low.value = 0
* qualifiedInterval[0].range.high.value = 10
* qualifiedInterval[0].range.extension[ScoreHealthCorrelation].valueCodeableConcept.coding = http://terminology.hl7.org/CodeSystem/measure-improvement-notation#decrease
