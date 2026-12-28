Instance: mii-qst-pro-euroqol-eq5d5l-minimal
InstanceOf: mii-pr-pro-questionnaire
Title: "MII QST PRO EQ-5D-5L (Minimal)"
Description: "MII QST PRO EuroQol Five Dimension Five Level (EQ-5D-5L) Questionnaire"
Usage: #definition
* insert Version
* insert MetaProfile(https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-pr-pro-questionnaire)

* url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/Questionnaire/mii-qst-pro-euroqol-eq5d5l-minimal"
* derivedFrom = $mii-qst-pro-euroqol-eq5d5l
* status = #active
* experimental = true
* language = #de
* code[snomed] = $SCT#73041000052103 "EuroQoL five dimension five level questionnaire"
* code[mii] = $mii-cs-pro-questionnaire-catalogue#euroqol-eq5d5l "EuroQol EQ-5D-5L Questionnaire"

// TODO: date, publisher, copyright, etc.

* extension[capabilities].extension[displayable].valueBoolean = true
* extension[capabilities].extension[collectable].valueBoolean = false
* extension[capabilities].extension[calculatable].valueBoolean = false
* extension[capabilities].extension[extractable].valueBoolean = false
* extension[capabilities].extension[domainAligned].valueBoolean = false

* item[+].linkId = "euroqol-eq5d5l-q01-MO"
* item[=].type = #choice
* item[=].text = "BEWEGLICHKEIT / MOBILITÄT"
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe keine Probleme herumzugehen"
* item[=].answerOption[=].valueCoding.code = #MO-1
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe leichte Probleme herumzugehen"
* item[=].answerOption[=].valueCoding.code = #MO-2
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe mäßige Probleme herumzugehen"
* item[=].answerOption[=].valueCoding.code = #MO-3
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe große Probleme herumzugehen"
* item[=].answerOption[=].valueCoding.code = #MO-4
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin nicht in der Lage herumzugehen"
* item[=].answerOption[=].valueCoding.code = #MO-5

* item[+].linkId = "euroqol-eq5d5l-q02-SC"
* item[=].type = #choice
* item[=].text = "FÜR SICH SELBST SORGEN"
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe keine Probleme, mich selbst zu waschen oder anzuziehen"
* item[=].answerOption[=].valueCoding.code = #SC-1
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe leichte Probleme, mich selbst zu waschen oder anzuziehen"
* item[=].answerOption[=].valueCoding.code = #SC-2
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe mäßige Probleme, mich selbst zu waschen oder anzuziehen"
* item[=].answerOption[=].valueCoding.code = #SC-3
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe große Probleme, mich selbst zu waschen oder anzuziehen"
* item[=].answerOption[=].valueCoding.code = #SC-4
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin nicht in der Lage, mich selbst zu waschen oder anzuziehen"
* item[=].answerOption[=].valueCoding.code = #SC-5

* item[+].linkId = "euroqol-eq5d5l-q03-UA"
* item[=].type = #choice
* item[=].text = "ALLTÄGLICHE TÄTIGKEITEN (z.B. Arbeit, Studium, Hausarbeit, Familien- / Freizeitaktivitäten)"
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe keine Probleme, meinen alltäglichen Tätigkeiten nachzugehen"
* item[=].answerOption[=].valueCoding.code = #UA-1
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe leichte Probleme, meinen alltäglichen Tätigkeiten nachzugehen"
* item[=].answerOption[=].valueCoding.code = #UA-2
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe mäßige Probleme, meinen alltäglichen Tätigkeiten nachzugehen"
* item[=].answerOption[=].valueCoding.code = #UA-3
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe große Probleme, meinen alltäglichen Tätigkeiten nachzugehen"
* item[=].answerOption[=].valueCoding.code = #UA-4
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin nicht in der Lage, meinen alltäglichen Tätigkeiten nachzugehen"
* item[=].answerOption[=].valueCoding.code = #UA-5

* item[+].linkId = "euroqol-eq5d5l-q04-PD"
* item[=].type = #choice
* item[=].text = "SCHMERZEN / KÖRPERLICHEN BESCHWERDEN"
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe keine Schmerzen oder Beschwerden"
* item[=].answerOption[=].valueCoding.code = #PD-1
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe leichte Schmerzen oder Beschwerden"
* item[=].answerOption[=].valueCoding.code = #PD-2
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe mäßige Schmerzen oder Beschwerden"
* item[=].answerOption[=].valueCoding.code = #PD-3
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe starke Schmerzen oder Beschwerden"
* item[=].answerOption[=].valueCoding.code = #PD-4
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich habe extreme Schmerzen oder Beschwerden"
* item[=].answerOption[=].valueCoding.code = #PD-5

* item[+].linkId = "euroqol-eq5d5l-q05-AD"
* item[=].type = #choice
* item[=].text = "ANGST / NIEDERGESCHLAGENHEIT"
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin nicht ängstlich oder deprimiert"
* item[=].answerOption[=].valueCoding.code = #AD-1
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin ein wenig ängstlich oder deprimiert"
* item[=].answerOption[=].valueCoding.code = #AD-2
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin mäßig ängstlich oder deprimiert"
* item[=].answerOption[=].valueCoding.code = #AD-3
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin sehr ängstlich oder deprimiert"
* item[=].answerOption[=].valueCoding.code = #AD-4
* item[=].answerOption[+].valueCoding.system = $mii-cs-pro-eq-5d-value-set
* item[=].answerOption[=].valueCoding.display = "Ich bin extrem ängstlich oder deprimiert"
* item[=].answerOption[=].valueCoding.code = #AD-5

// Individueller Gesundheitsindikator (Konkatenation der Antwortwerte)
* item[+].linkId = "euroqol-eq5d5l-score-profile"
* item[=].type = #decimal
* item[=].code = $SCT#405157008 "Personal health status"
* item[=].text = "Gesundheitszustand"

// Populationsspezifischer Gesundheitsindikator (länderspezifisches EQ-5D Value Set)
* item[+].linkId = "euroqol-eq5d5l-score-index"
* item[=].type = #decimal
* item[=].code = $SCT#406222005 "Population health status"
* item[=].text = "Indexwert"
* item[=].extension[+].url = $hl7-min-value
* item[=].extension[=].valueDecimal = -0.661
* item[=].extension[+].url = $hl7-max-value
* item[=].extension[=].valueDecimal = 1
* item[=].extension[+].url = $hl7-questionnaire-unit
* item[=].extension[=].valueCoding.system = $UCUM
* item[=].extension[=].valueCoding.code = #{score}

// Subjektive Beurteilung des Gesundheitszustands
* item[+].linkId = "euroqol-eq5d5l-q06-vas"
* item[=].type = #integer
* item[=].code = $SCT#446515003 "Health assessment questionnaire score"
* item[=].text = "IHRE GESUNDHEIT HEUTE"
* item[=].extension[+].url = $hl7-min-value
* item[=].extension[=].valueInteger = 0
* item[=].extension[+].url = $hl7-max-value
* item[=].extension[=].valueInteger = 100
* item[=].extension[+].url = $hl7-questionnaire-unit
* item[=].extension[=].valueCoding.system = $UCUM
* item[=].extension[=].valueCoding.code = #{score}