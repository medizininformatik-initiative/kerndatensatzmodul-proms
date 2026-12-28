// Launch context names of the module beyond those of the SDC CodeSystem launchContext
// (patient, encounter, location, user, study, clinical). The name binding of
// sdc-questionnaire-launchContext is extensible; GitHub issue #158.

CodeSystem: MII_CS_PRO_Launch_Context
Id: mii-cs-pro-launch-context
Title: "MII CS PRO Launch Context"
Description: "Names of launch context variables that questionnaires of the MII PRO module declare with the SDC launchContext extension, in addition to the names defined by SDC. A questionnaire that reads such a variable in a FHIRPath expression declares it with a code from this CodeSystem."
* insert PR_CS_VS_Version
* ^url = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/CodeSystem/mii-cs-pro-launch-context"
* ^status = #draft
* ^experimental = false
* ^caseSensitive = true
* ^content = #complete
* ^language = #en
* #sourceResponse "Source QuestionnaireResponse" "A completed QuestionnaireResponse of the same questionnaire whose answers are used to pre-populate the form. Available in FHIRPath expressions as %sourceResponse."
* #sourceResponse ^designation[+].language = #de
* #sourceResponse ^designation[=].value = "Ausgangs-QuestionnaireResponse"
