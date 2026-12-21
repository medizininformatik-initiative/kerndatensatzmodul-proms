# PROMIS-33 - MII IG PRO v2027.0.0-ballot.2

## PROMIS-33

### Overview

**Status**: Implemented as the module's first **modular questionnaire** (SDC Modular Forms) **Version**: 2027.0.0-ballot.2 **Last Updated**: 2026-12-16

PROMIS-33 is the PROMIS-29 Profile v2.1 extended by the Cognitive Function domain: the seven 4-item short forms plus pain intensity of the PROMIS-29, and the four items of the PROMIS Cognitive Function Short Form 4a — eight domains, 33 items. PCOR-MII collects this combination as one instrument ("PROMIS SF 4a, 8 domains") at the sites that do not use the PROMIS-16.

The module does **not** copy the 33 items into a third questionnaire. PROMIS-33 is built from the two existing questionnaires with the SDC mechanism for [modular forms](http://hl7.org/fhir/uv/sdc/STU4/modular.html): a modular root references [PROMIS-29](promis-29.md) and [Cognitive Function SF 4a](promis-cognitive-function.md) as sub-questionnaires, and the assembled form inlines their items. Items, answer options, weights, score items, FHIRPath variables and the bound CQL library therefore exist exactly once and change only in their home questionnaire.

### The two resources

| | | |
| :--- | :--- | :--- |
| Resource | [`mii-qst-pro-promis-33-modular`](Questionnaire-mii-qst-pro-promis-33-modular.md) | [`mii-qst-pro-promis-33`](Questionnaire-mii-qst-pro-promis-33.md) |
| Role | authoring form: two`display`items with`sdc-questionnaire-subQuestionnaire`(version-specific canonicals), no inlined items | executable form: all items of both sub-questionnaires inlined in place of the display items, incl. score items, variables and`cqf-library` |
| Profiles | `mii-pr-pro-questionnaire`,[SDC Modular Questionnaire](http://hl7.org/fhir/uv/sdc/STU4/StructureDefinition-sdc-questionnaire-modular.html) | `mii-pr-pro-questionnaire` |
| `assemble-expectation` | `assemble-root`— requires`$assemble`before use | none (assembly done) |
| `cqf-knowledgeCapability` | `computable` | `executable` |
| Provenance | — | `derivedFrom`= modular root;`sdc-questionnaire-assembledFrom`= PROMIS-29 and Cognitive Function SF 4a, each with version |
| Capabilities | not displayable / collectable as is | displayable, collectable, calculatable, extractable, domain-aligned |
| Use | source for re-assembly after a change in a sub-questionnaire | **pin in manifests, reference from `QuestionnaireResponse.questionnaire`, validate against** |

The sub-questionnaires declare `assemble-expectation = independent-root-or-child`: they remain usable stand-alone and are safe as child modules.

**One deliberate deviation from SDC.** SDC says a stored assembled questionnaire SHALL carry the same URL and version as its root. Inside an IG package that is not workable: the IG Publisher refuses two resources under one canonical ("URL is also used by"), and a validator resolving `QuestionnaireResponse.questionnaire` would pick one of the two at random — against the root every answered item fails with "linkId not found". The package therefore carries the root under its own canonical (`…-modular`) and the assembled form under the plain canonical; `derivedFrom` and `assembledFrom` keep the link. Both were checked with the FHIR validator: the example response validates without error against the assembled form and fails with ten "linkId not found" errors against the root.

### Assembly

The assembled form is **generated**, not authored: `scripts/assemble-questionnaire.py` implements the SDC assembly rules offline on the SUSHI output (alignment check of `language`, `meta.security` and the SDC context extensions; propagation of `cqf-library` to the root and of `variable` extensions to the containing item with uniqueness check; `assemble-root` dropped, `computable` → `executable`; error on duplicate `linkId`s, recursion or extraction/population extensions on a sub-questionnaire root). After every change to PROMIS-29 or Cognitive Function SF 4a:

```
sushi .
python3 scripts/assemble-questionnaire.py mii-qst-pro-promis-33-modular

```

The result is checked in under `input/predefined-resources/`. A server that implements `$assemble` produces the same form from the root.

### Items, scores, response

* **linkIds** are the ones of the sub-questionnaires: groups `PROMIS-29.*` and `PROMIS-CognitiveFunction-SF4a`, items `promis-*` (PROMIS-29) and `promis-cognition-*` (Cognitive Function). No prefixing was needed; the sets are disjoint.
* **Scores**: the PROMIS-29 domain raw and T-scores (group `PROMIS-29.Scores`, FHIRPath client channel plus the CQL library `mii-lib-pro-promis-29` as server channel) and the Cognitive Function raw and T-score — unchanged, as in the sub-questionnaires. There is no PROMIS-33 total score.
* **Codes**: `Questionnaire.code` carries the MII catalogue code `promis-promis33`; the LOINC panels stay on the sub-questionnaires (62337-1, 81525-8). LOINC has no PROMIS-33 panel.
* **Example**: [`mii-exa-pro-promis-33-response`](QuestionnaireResponse-mii-exa-pro-promis-33-response.md) — the PROMIS-29 example answers plus four cognitive-function answers (raw score 14, T-score 43.86), referencing the assembled form.

### Relationship to PROMIS-16

PROMIS-16 and PROMIS-33 are the two site variants of the PCOR-MII collection plan. They overlap in eleven items; the Cognitive Function domain uses **different** items in the two instruments (PC27r/PC-CaPS3r vs. PC2r/PC35r/PC36r/PC42r), so neither can be derived from the other — see [PROMIS-16](promis-16.md).

### License

PROMIS items © PROMIS Health Organization; German translations curated by CPCOR Charité. The `copyright` of root and assembled form is the layered PROMIS attribution of the module (RuleSet `PROMIS_Copyright_DE`); institutional use outside PCOR-MII requires a usage request — see [PROMIS licensing](promis.md).

