# Changelog - MII IG PRO v2027.0.0

## Changelog

This page documents the changes between versions of the MII PRO module.

### 2027.0.0 — Release (2026-12-28)

**PROMIS-33 as the first modular questionnaire** (SDC Modular Forms; catalogue code `promis-promis33` activated): the modular root `mii-qst-pro-promis-33-modular` references PROMIS-29 and Cognitive Function SF 4a as sub-questionnaires (`sdc-questionnaire-subQuestionnaire`, version-specific; `assemble-expectation = assemble-root`); the assembled, executable form `mii-qst-pro-promis-33` (33 items, scores, variables and CQL binding of the parts; `derivedFrom` root, `assembledFrom` parts) is generated from the SUSHI output by `scripts/assemble-questionnaire.py` and lives under `input/predefined-resources/`. PROMIS-29 and Cognitive Function SF 4a now carry `assemble-expectation = independent-root-or-child`. Deliberate deviation from SDC: root and assembled form have different canonicals because an IG package cannot hold two resources under one canonical (publisher error, validator lottery) — rationale on the [PROMIS-33](promis-33.md) page. Example `mii-exa-pro-promis-33-response`. New RuleSet `SubQuestionnaire(canonical)` in `version.fsh`.

**Logical Model aligned with the profiles** (`mii-lm-pro`, bead ntr): new elements for the questionnaire’s derivation (`FragebogenAbgeleitetVon` → `Questionnaire.derivedFrom`) and capabilities (`FragebogenFaehigkeiten` → capabilities extension), the language of a completed questionnaire (`Sprache` → `QuestionnaireResponse.language`), the item and answer wording as presented (`Fragetext`, `AntwortAnzeigetext` → `item.text`, `answer.valueCoding.display`, each with translations), and the score definition as a canonical (`ScoreBerechnet.ScoreVorlage` → `Observation.extension:instantiatesCanonical`, now 0..1 like the profile). The scoring weight now maps to `itemWeight`. The complete UML diagram shows the new elements and carries `' lm:` references to the Logical Model; `scripts/check-lm-uml.py` reports drift between the two.

**Logical model derives from `Element`**: `mii-lm-pro` had no parent and therefore derived from `Base`, which exists from FHIR R5 on.

**SNOMED CT pin moved to the German Edition 2026-11-15** (`http://snomed.info/sct/11000274103/version/20261115`, based on International 2026-10-01; before: International 2025-07-01) in the expansion manifest, following the MII Terminology Version Policy for v2027.

**Dependencies raised to the pins of the Meta module**: `de.medizininformatikinitiative.kerndatensatz.meta` 2027.0.0-ballot → 2027.0.0, `hl7.fhir.uv.crmi` 2.0.0 → 3.0.0-ballot, `hl7.terminology.r4` 7.3.0 → 7.5.0, `hl7.fhir.uv.extensions.r4` 5.2.0 → 5.4.1.

**Collection context (HDB-1030)**: new extension [Collection Context](StructureDefinition-mii-ex-pro-collection-context.md) (`mii-ex-pro-collection-context`) on QuestionnaireResponse and score Observation with `triggerType`, `triggerDate`, `purpose`, `protocol` (PlanDefinition) and `protocolPosition`; invariant `mii-pro-cc-1` (trigger type, purpose or protocol). New CodeSystem `mii-cs-pro-trigger-event-type` (17 concepts, English display, German designation, property `axis` event/purpose) with ValueSets `mii-vs-pro-trigger-event-type` (events) and `mii-vs-pro-collection-purpose` (purposes), based on the NHS Wales PROMs Trigger Event Type, with ConceptMap `mii-cm-pro-trigger-event-type-to-wales`. Profiles `MII_PR_PRO_QuestionnaireResponse` and `MII_PR_PRO_Score_Instance`: extension `collectionContext` 0..1 MS, `basedOn` and `encounter` must-support. PHQ-9 examples form a measurement series (baseline, discharge, 3-month follow-up); new section [Workflows › Collection Context](workflows.md#collection-context).

**Logical Model: collection context** (HDB-1030): `AusgefuellterFragebogen.Erhebungskontext` and `Score.ScoreBerechnet.Erhebungskontext` (trigger event, event date, collection purpose, protocol, protocol position, collection plan, encounter) with mappings to the collection-context extension, `basedOn` and `encounter`; shown in the complete UML diagram.

**PROMIS-29 example scores corrected**: the stored score answers of `mii-exa-pro-promis-29-response`, `mii-exa-pro-promis-29-de-response` and the QuestionnaireResponse and score Observations in `mii-exa-pro-promis-29-bundle` did not match the values the questionnaire computes from the example’s own answers. Corrected: Physical Function T-score 42.6 → 37.9, Anxiety 56.8 → 57.7, Fatigue 64.9 → 62.7, Sleep Disturbance 53.6 → 52.4, Social Roles raw score 11 → 13 and T-score 39.7 → 46.2, Pain Interference 60.9 → 59.9. Item answers, questionnaire and scoring tables are unchanged.

**Profiles page corrected** (GitHub issue #98): the page described the four generic profiles as `abstract = true` and not directly instantiable. They are `abstract = false` and every questionnaire, response and score definition of the module declares them directly; the page now says so, and the inheritance diagram that showed instrument-specific Questionnaire profiles is removed; the intro notes on the four profile pages are corrected accordingly. The profiles themselves are unchanged.

**PROMIS Global Health: T-scores added** (`mii-qst-pro-promis-global-health`): two new score items `promis-global-health-score-physical-tscore` (LOINC `71971-6`) and `promis-global-health-score-mental-tscore` (LOINC `71969-0`) convert the raw scores with the conversion tables of the PROMIS Global Health Scoring Manual (Appendix 1); new ObservationDefinitions `mii-obsdef-pro-promis-global-health-physical-tscore` and `-mental-tscore`, score catalogue codes `promis-global-health-physical-tscore` and `-mental-tscore`, example Observations, and the example response now carries both T-scores (44.9 and 43.5). The instrument has no total score over all ten items; the page states this explicitly.

**UCUM units cleaned up**: the `display` on UCUM unit codings is removed everywhere (63 places: `questionnaire-unit` on score items, `quantitativeDetails.unit` in ObservationDefinitions). UCUM defines no display names, and the MII terminology server rejects any display on a UCUM code. `Quantity.unit` texts are unchanged. In addition, every score now uses the unit `{score}`. Eleven ObservationDefinitions named `1` before: PHQ-9, PHQ-15, GAD-7, SCOFF, ISR-Z, WI-7, PC-PTSD, SSD-12, EQ-5D-5L index, EQ-5D-5L VAS and PROMIS-29 pain intensity. **Profile change:** the Observation profiles `mii-pr-pro-observation-eq5d5l-index`, `mii-pr-pro-observation-eq5d5l-vas` and `mii-pr-pro-promis-29-pain-intensity` now fix the unit code `{score}` instead of `1`; existing instances of these three profiles must change `valueQuantity.code` and `valueQuantity.unit` accordingly. In UCUM both codes denote a dimensionless number.

**EQ-5D-5L displayable variant: answer options are Codings** (`mii-qst-pro-euroqol-eq5d5l-displayable`): the 30 answer options were plain strings (`valueString`), which the Questionnaire profile does not allow, and their translation extension therefore sat at a place where it is not permitted. They are now `valueCoding` from `mii-cs-pro-eq-5d-value-set` with the same codes as the collectable variant (`MO-1` … `AD-5`, `9` for the missing value); texts, translations and weights are unchanged. **TestScripts** no longer carry the `artifact-versionAlgorithm` extension, which is not defined for TestScript (new RuleSet `VersionOnly`).

**MIDOS2 CodeSystem: property declarations corrected** (`mii-cs-pro-midos2`): the declaration of the `snomed` property overwrote the declaration of `itemWeight`, leaving one property `snomed` of type `code` under the `itemWeight` URI. Both properties are now declared (`itemWeight` decimal, `snomed` code); concepts and weights are unchanged.

**EQ-5D-5L example response corrected** (`mii-exa-pro-euroqol-eq5d5l-response`): the five answers used the bare level codes `1`–`5`, which are not answer options of the questionnaire; they now use the dimension-specific codes (`MO-2`, `SC-1`, `UA-2`, `PD-3`, `AD-4`). Displays, health state and index value are unchanged.

**PROMIS-16: LOINC codes of two Physical Function items corrected** (`mii-qst-pro-promis-16`): `promis-pfa21` and `promis-pfa23` carried `62826-3` and `62827-1`, which are PhenX codes on sedentary behaviour; they now carry `61607-8` and `61609-4`, the codes PROMIS-29 uses for the same items. The two designations that `mii-cs-pro-loinc-supplement` added to the wrong codes are removed. **Existing data:** QuestionnaireResponses are unaffected (they reference `linkId`); anything that selected these items by LOINC code must switch to the new codes.

**Titles made unique**: the ValueSets `mii-vs-pro-bdi-bdi2-short` and `-long` are now titled “MII VS PRO BDI-II (Short Answer List)” and “(Long Answer List)”, the Questionnaires `mii-qst-pro-euroqol-eq5d5l-minimal` and `-answer-coding` “MII QST PRO EQ-5D-5L (Minimal)” and “(Answer Coding)”; identical titles produced duplicate entries in the table of contents.

**Pages**: the download links pointed into the language folder and returned 404; they now point to the root of the guide. The link to the PROMIS-29 review page now points to the continuous build, because the page is not part of a released version. The audience boxes on the home page use the correct heading level.

**Questionnaire profile: comments on three extension elements** (`mii-pr-pro-questionnaire`): `item.extension:hidden`, `item.answerOption.extension:itemWeight` and `…valueCoding.extension:itemWeightOnCoding` now carry their own `comment`. The inherited text links a ballot snapshot of the SDC guide that the IG Publisher cannot resolve. No constraint changes.

**PROMIS-29 example bundle and version policy**: the example patient in `mii-exa-pro-promis-29-bundle` used an identifier system under `example.org`, which the validator rejects; it now uses `http://identifiers.org/patient-ids` like the other example patient of the module. The `artifact-versionPolicy` coding of the ImplementationGuide now names version `3.0.0` of `artifact-version-policy-codes`, because validators otherwise pick an older copy of that CodeSystem that lacks the code `package`.

**SDC conformance of four questionnaires** (GitHub issue #158):

* **PHQ-9** (`mii-qst-pro-phq-9`): the `initialExpression`s read `%sourceResponse`, which no launch context declared. The questionnaire now declares it with `sdc-questionnaire-launchContext` (name `sourceResponse`, type `QuestionnaireResponse`); the name comes from the new CodeSystem `mii-cs-pro-launch-context`.
* **EQ-5D-5L** (`mii-qst-pro-euroqol-eq5d5l-collectable`, `-displayable`): the item `euroqol-eq5d5l-score-profile` computes a five-character string and now has `type = string` (before: `integer`); its UCUM unit is removed. The three extracted items now carry the codes their Observation profiles fix: `euroqol-eq5d5l-profile` (score catalogue), SNOMED CT `736534008` (index) and `736535009` (VAS), each with the score catalogue code. **Existing data:** responses that stored the health state as `valueInteger` must store it as `valueString`; anything that selected the three items by the former SNOMED CT codes (`405157008`, `406222005`, `446515003`) must switch.
* **EURONET-SOMA** (`mii-qst-pro-euronet-soma`): both questions carry the item control `slider`, the anchor texts `lower` and `upper`. Both items now have a code (`euronet-soma-intensity`, `euronet-soma-interference`, new in the score catalogue) and an ObservationDefinition each (`mii-obsdef-pro-score-euronet-soma-intensity`, `-interference`), so that they can be extracted.
* **Score items without a code**: the 15 score items of EORTC QLQ-C30, the six of DASS-21 and the sum score of WHODAS 2.0 12-item had `observationExtract` but no `code`; they now carry the codes of their ObservationDefinitions.

**WHODAS 2.0: SNOMED CT code of the sum score replaced** (`mii-obsdef-pro-score-whodas12-simple-sum`, example Observation): `715823002` “WHODAS 2.0 score” is inactive in the SNOMED CT edition pinned for this release; the score now carries `1354562007` “WHODAS 2.0 12-item short version score”. The score catalogue code `whodas12-simple-sum` is unchanged. **Existing data:** Observations selected by the SNOMED CT code must switch; selection by the score catalogue code is unaffected.

### 2027.0.0-ballot.2 — Ballot reconciliation 2 (2026-11-10)

Second ballot iteration of the 2027 line: reconciles the ballot comments on 2027.0.0-ballot.1 (HDB-1007, HDB-1008, HDB-1009) and carries the follow-up fixes of the same cycle. Content changes relative to 2027.0.0-ballot.1:

**PROMIS Scale v1.2 – Global Health** (`mii-qst-pro-promis-global-health`, catalogue code `promis-global-health`, LOINC panel `85524-7`; bead 92b): all ten items with LOINC codes and answer lists, Global Physical/Mental Health raw scores (4–20) with the v1.2 recodings as `itemWeight` on the options (Global07 as `integer` item 0–10, recoded in the `gphRaw` variable), two ObservationDefinitions, example. `status = draft` because the official German translation is available only for Global01/02/07 — the remaining seven will be added from the CPCOR document, T-scores follow as CQL. Canonical full form for the local 2-item Questionnaire `PROMISGH` in PCOR-MII (to be derived there via `derivedFrom`).

**Finding on PROMIS Sleep-Related Impairment SF 4a** (bead py5.1): the PCOR-MII Item Level Dictionary lists under “Sleep-Related Impairment” only the PROMIS-16 item Sleep25 (merged-cell pitfall); PCOR-MII does not collect an SRI SF 4a. The need is covered by PROMIS-16.

**CQL scoring library PROMIS-29** (`mii-lib-pro-promis-29`, beads 6yu.12): server channel of the dual-channel architecture, generated from the same weight and T-score tables as the FHIRPath expressions (`scripts/generate-promis29-cql.py`), packaged as a Library with CQL and pre-compiled ELM (`scripts/package-cql-library.py`, cql-translation-service) and bound to the Questionnaire via `cqf-library`. Define names = score linkIds. Differential test with cql-execution over all 22 scenarios in both call paths (parameter and retrieve).

**Scoring weights repaired and unified** (beads g3b.13–18): a runtime check of every instrument with `.weight()` scoring (fhirpath.js, synthetic QuestionnaireResponse) found four silent failures: **BDI-II** (weights lived as `ordinalValue` on the ValueSet and were lost in the SDC 4 upgrade, instrument `active`), **MIDOS2** (CodeSystem without weights), **EQ-5D-5L collectable** (levels without weights, empty profile string) and **SCOFF, PC-PTSD, WI-7** (`itemWeight` on the `valueCoding` instead of the `answerOption`, where form renderers do not read it). Weights are now `itemWeight` properties on the MII CodeSystems (BDI-II, MIDOS2, EQ-5D-5L) or on the `answerOption` (yes/no RuleSet). New: RuleSets `WeightedOption`, `WeightedOptionIntl`, `WeightedConcept`, `WeightedConceptIntl`, `ItemWeightProperty` as the only way to write weights; the Questionnaire profile allows `itemWeight` only on `answerOption.extension` (0..0 on the Coding); `scripts/scoring-smoke.test.mjs` checks in CI that every score expression yields a value. EORTC CodeSystem: missing property declaration with URI added. The smoke test also found: BDI-II and EQ-5D-5L filtered QR items by `type = 'choice'` (QuestionnaireResponse items have no type, result always empty), the BDI-II T-score cascade lacked a parenthesis, four EORTC symptom scales had one too many, MIDOS2 never had a score item for the symptom sum (now `midos2-score-symptom-sum`, catalogue code `midos2-symptom-sum`), and the EQ-5D-5L collectable options used codes 1–5/9 against a CodeSystem whose codes are MO-1…AD-5 (corrected, pseudo option “9 missing value” removed; the profile string now uses `toString()` for concatenation).

**PROMIS-29 cleaned up for 2027.0.0-ballot.2** (beads epic g3b):

* **Language architecture restored** — all 43 items, group headers and instructions are English-primary (wording of the official PHO form PROMIS-29 Profile v2.1) with a German `translation` extension (PCOR-MII master / CPCOR). The fix of 2026-05-06 (608212e74b) only lived on `release/v2026.3.0`; PR #97 into `dev` was never merged, so 2026.4.0 through 2027.0.0-ballot.1 carried 39 German-primary items in the English instance.
* **HDB-1008** — the fourth answer option of the Social items is now LA14747-2 “Usually”/“Meistens” (LOINC LL3003-2) instead of LA10044-8 “Often”; LOINC supplement and a dedicated ValueSet `mii-vs-pro-promis-social-roles-response-scale` added.
* **No time frame for Physical Function and Social Roles** — the “In the past 7 days” display items of these two groups were removed (ticket 047); the official form has no stem there. Pain Intensity now carries the stem as on the form.
* **FATEXP41** carried the wrong LOINC code 61863-7 (“most fatigued day”); correct is 61865-2 “How run-down did you feel on average”.
* **Physical Function answer order** as on the form (Without any difficulty … Unable to do).
* **LOINC coding rule for scores** documented and applied: T-scores carry the domain code with bank version (Anxiety: 77862-1 instead of 71967-4), raw scores the PROMIS-29-specific codes, the Social Roles raw score only the MII catalogue code (71958-3 is the v1.0 “Satisfaction” domain, Ability to Participate v2.0 has no 4a raw-score code), Pain Intensity uniformly 61583-1 (ObservationDefinition/profile used 75261-8). Score catalogue extended by the seven raw-score concepts.
* **`mii-qst-pro-promis-29-de` and `-minimal` retired** — the German-primary mirror and the 8-item subset remain resolvable as empty shells; German-primary rendering is a `$localize`/renderer concern. Example QuestionnaireResponse re-pointed to the main instance.
* **IG page PROMIS-29**: the domain table listed seven Pain Interference **item** codes as “panel”; now short-form versions (PF and Social 4a v2.0, the rest 4a v1.0, per Adult Profile Scoring Manual 07/2025), T-score codes and real panel codes; QR snippet with LOINC valueCoding instead of a system-less “3” (finding 0fu.1).

**PROMIS-16 set to `active`** (`experimental = false`): content complete, used productively by PCOR-MII.

**Leftovers from release/v2026.3.0 ported**: `domainAligned` on PROMIS Cognitive Function SF 4a, full `capabilities` block on PRO-CTCAE Breast (displayable/collectable, not calculatable/extractable/domainAligned).

**PROMIS-29 scoring corrected** (HDB-1007/-1009): the answer weights of `promis-srpper23-caps` flipped to the official polarity (Never=5…Always=1); the T-score conversion tables of all seven domains are now **generated** from the official scoring-manual appendix (six were wrong before, two domain pairs identical); T-scores are only computed for a fully answered short form (count guard). The fourth answer option of the social items (Usually/Often, HDB-1008) stays open until reconciled with the official German wording.

**`questionnaire-unit` added to the T-score items** (UCUM `{score}`, matching the raw items): without a unit, SDC observation extraction fails because `Observation.value[x]` has no decimal type; with the unit, the profile-conformant `valueQuantity` is produced.

**Executable scoring test suite**: 22 scenarios as a single source for four layers — definition checks, form-filler tests (fhirpath.js), conformant fixture QuestionnaireResponses plus two TestScripts as IG artefacts (see the “Scoring Tests” page), and a CI workflow executing the TestScripts against a real HAPI via fhir-crucible/testscript-engine, rendering the TestReports into the job summary, a PR comment and an HTML artifact.

### 2027.0.0-ballot.1 — manifest hotfix

Content-identical to 2027.0.0-ballot. Fixes the **package manifest**: the npm-style `dependencies` of the distributed package still declared the pre-upgrade pins (meta 2026.0.x, SDC 3.0.0, ISiK 5.1.1), so `fhir install` resolved outdated transitive packages. The manifest now mirrors `sushi-config.yaml` (meta **2027.0.0-ballot** final, SDC 4.0.0, ISiK 6.0.0), the meta pin was lifted from ballot.rc3 to the ballot final, and manifest/config drift is now a hard release check. The formally published `package.tgz` on this site was always correct — the defect was limited to the package registry channel.

### 2027.0.0-ballot

The ballot version of the 2027 line. Relative to rc5, five QA error classes were closed (294 → ~205: QuestionnaireResponse texts aligned with their questionnaire definitions, CapabilityStatement search-parameter canonicals corrected to the R4 `conformance-*` parameters, catalogue displays synchronised, ConceptMap linkId maps moved to logical URIs, unresolvable web references converted to display-only) and the PROMIS-29 example item order was fixed.

#### Known Issues

The remaining QA findings are **documented environment and upstream classes**, not defects of the module:

* **~171 LOINC answer displays** — the module deliberately renders the **instrument-validated** German wordings (PHQ-D, Löwe et al.; PROMIS German, PHO/CPCOR), which differ from LOINC’s en-US displays. The shipped [LOINC supplement](CodeSystem-mii-cs-pro-loinc-supplement.md) documents them machine-readably; measured on both relevant publishers (2.2.11, 2.3.2), display validation does not yet consult local supplements. The class disappears once the terminology server loads the supplement.
* **23 supplement concept checks** — the validator cannot confirm the LA codes against LOINC’s content and flags every supplement concept. The codes verifiably exist (`$lookup` against tx.fhir.org, 2026-09-06).
* **4 inherited SDC links** — a dead link inside element documentation inherited from the SDC parent profile (`2025Jan/rendering.html`); an upstream issue of the SDC package.
* **~10 preview-only download links** — `package.tgz` and the `*.zip` downloads resolve in the formal publication (measured HTTP 200) but not in branch previews.
* **1 dependency FHIR-version notice** — `subscriptions-backport.r4` declares FHIR 4.0.0 and arrives transitively; not pinnable from this module.

**Open ballot question:** a hard obligation for `item.text` and `answer.display` in QuestionnaireResponse (1..1 plus German-availability invariants) was implemented and measured, but conflicts with licence-restricted (metadata-only) instruments and paper-based capture. The profile currently ships the must-support translation pattern without the obligation — commenters are invited to weigh in.

### 2027.0.0-ballot.rc5

**QuestionnaireResponse: German via translation extension (2026-09-10):** `item.text` and `item.answer.valueCoding.display` are now must-support with an explicit `translation`-extension slice, and all 20 example responses demonstrate the pattern end-to-end (350 item texts, 252 answer displays; German-primary instruments carry German directly, English-primary ones the canonical wording plus German translation extensions). The EORTC QLQ-C30 questionnaire gained the official German item wordings along the way. A hard obligation (1..1 plus German-availability invariants) was implemented and measured, but is deferred to ballot commentary: it conflicts with licence-restricted (metadata-only) instruments and paper-based capture workflows.

**LOINC supplement (2026-09-08):** `mii-cs-pro-loinc-supplement` ships the validated German answer wordings (PHQ-D, PROMIS/PHO) as designations on 24 LOINC codes — content for consumers and terminology servers; measured on both relevant publishers (2.2.11, 2.3.2), display validation does not consume local supplements yet, so the ~178 display findings remain a documented environment class.

The 2027 ballot version brings the **move onto the MII KDS module template** (v0.11.3) — the same toolchain as the other KDS modules. For implementers **nothing changes** in the FHIR artifacts: all 214 resources, their ids, canonicals and versions are unchanged (measured, 0 regressions).

What does change:

* **One page set instead of two.** The IG-Publisher website and the Simplifier guide are produced from the same sources; the drift between the two documentation trees (e.g. the scoring page: 2025-08 vs. 2026-08 state) is structurally over.
* **Bilingual with an English default.** English is the default language, German the complete translation — 61 pages per language, switchable on every page. Twelve English pages were newly created from the German originals for this (review pending).
* **TF-KDS menu structure** with artifact intro notes: the descriptions of the abstract profiles and extensions now sit directly on the generated artifact pages.
* **Formal publication prepared:** the template’s release workflows (tag → build → draft release → Zulip), a pinned toolchain instead of `:latest`, GitHub Pages deployment via Actions.
* **Jurisdiction** switched from m49#276 to `urn:iso:std:iso:3166#DE` (same meaning; the m49 encoding rendered “Unknown region code” in every page header).
* Two small data fixes: the WHODAS example QuestionnaireResponse declares `language = #de`; the PROMIS-29 bundle no longer references the person module’s patient profile with the PRO module version.

**EORTC QLQ-C30 restructured to standalone terminology (2026-09-08):** the main questionnaire no longer contains its CodeSystem/ValueSets — it binds the standalone `mii-vs-pro-eortc-qlq-c30-scale-4pt/-7pt`, whose CodeSystem now carries the answer weights as `itemWeight` properties (ported 1:1 from the retired contained resources; EORTC scales are 1-based). The two modelling-experiment variants (`…-variant-a`, `…-variant-b`) are removed — they were referenced nowhere. Resolves the largest remaining QA class (82 contained-resource profile violations).

**Dependency upgrade for the 2027 line (2026-09-08):** SDC 3.0.0 → **4.0.0** (final), ISiK 5.1.1 → **6.0.0**, kerndatensatz.meta 2026.0.0 → **2027.0.0-ballot.rc3**, basisprofil 1.5.4 → **1.6.0**. The SDC step is the breaking one and was migrated in full: the `ordinalValue` extension becomes **`itemWeight`** (395 answer options), CodeSystem weight properties become `concept-properties#itemWeight`, and all 90 FHIRPath scoring expressions switch from `.ordinal()` to **`.weight()`**. Existing QuestionnaireResponses are unaffected — weights live on the questionnaire and terminology side, not in the responses.

Details and open decisions: [PR #129](https://github.com/medizininformatik-initiative/kerndatensatzmodul-proms/pull/129).

### 2026.7.0 — 2026-09-02 (released, tag v2026.7.0, package + GitHub release)

Minor release — **GAD-7** as a new instrument, a shared PHQ four-point scale and a ConceptMap for item numbering. No breaking changes to existing resources.

#### Added: GAD-7 (Generalized Anxiety Disorder Scale-7)

Seven items screening for generalized anxiety disorder, sum score 0–21, severity bands 5/10/15 (Spitzer et al. 2006). English as the primary language with the validated German translation (PHQ-D; Löwe et al. 2008, n=5030). LOINC panel `69737-5`, score `70274-6`. Freely available, no permission required.

**linkIds in the PHQ-D block namespace** (`phq-phq5a`…`phq-phq5g`) rather than an instrument-specific numbering. The reason is the interlocking within the PHQ family: the first two GAD-7 items form the GAD-2, and together with two PHQ-9 items they make up the PHQ-4. The same question should carry the same linkId across instruments — otherwise a migration ConceptMap would become necessary later, as it had to be created for the PHQ-9 in 2026.5.0.

**Not carried over:** a PROMIS anxiety T-score conversion that existed as a FHIRPath expression in an earlier development state. Score conversions between instruments will be modelled as a CQL library.

#### Added: shared PHQ four-point scale

The RuleSet `Phq4PointFrequencyAnswerOptions` bundles the two-week frequency scale (0–3) with the LOINC answer codes of list LL358-3 (`LA6568-5`…`LA6571-9`) and the German PHQ-D wordings. GAD-7 uses it; PHQ-9 and PHQ-4 can be switched to it.

#### Added: ConceptMap for GAD-7 item numbering

`mii-cm-pro-gad-7-linkids` maps the conventional GAD-7 numbering (items 1–7, as published and common in third-party systems) onto the canonical linkIds. Explicitly **not** a migration of a published version — a reading aid for taking over data from third-party systems.

### 2026.6.0 — 2026-09-01 (released, tag v2026.6.0, package + GitHub release)

Minor release — **six new instruments** from the PCOR-MII PSS set (Persistent Somatic Syndrome), a new shared answer scale and a sharpened display-language convention. No breaking changes to existing resources.

#### New instruments

| | | | |
| :--- | :--- | :--- | :--- |
| **SCOFF**(Morgan et al. 1999) | 5 | binary (SNOMED CT) | sum 0-5 |
| **WI-7 / Whiteley-7**(Fink et al. 1999) | 7 | binary (SNOMED CT) | sum 0-7 |
| **PC-PTSD**(Prins et al. 2003) | 4 | binary (SNOMED CT) | sum 0-4 |
| **SSD-12**(Toussaint et al. 2016) | 12 | 5-point, own CodeSystem | sum 0-48 |
| **ISR-Z**(Tritt et al. 2008) | 3 | 5-point, own CodeSystem | **mean**0-4 |
| **EURONET-SOMA**(Rief et al. 2017) | 2 | NRS 0-10 | no score (single items) |

All item texts come from the PCOR-MII Item Level Dictionary and were verified character-exactly against that source. All example scores are recalculated from the `ordinalValue` weights.

#### Added: shared yes/no answer scale

New RuleSet `YesNoAnswerOptions` (`input/fsh/rulesets/answer-scales.fsh`) for generic yes/no answers. It uses **SNOMED CT `373066001` (Yes) / `373067005` (No)** per the recommendation of the TC Terminologien (HL7 Germany / Interop Council) — instead of a self-defined MII CodeSystem duplicating standardised terminology.

Since no `ordinalValue` property can be attached to SNOMED concepts, these instruments use **inline `answerOption`** rather than `answerValueSet`. Answers in QuestionnaireResponses thereby carry a terminologically unambiguous coding with `system` and `code` instead of systemless integers.

#### Sharpened: display language in answer CodeSystems

The `display` value of an answer concept is in the **language of the questionnaire**; further languages are carried as `designation`. This is not a matter of style: in a resource with `language = #de` the FHIR validator expects the German display in `valueCoding`. With the English one there, the entire `answerValueSet` check fails — with the misleading follow-up message that the value is not in the options value set, suggesting a terminology problem that does not exist.

#### Modelling notes

* **ISR-Z forms a mean, not a sum.** The ISR defines scale values as means of the items (Tritt et al. 2008); the FHIRPath calculation accordingly uses `.avg()` instead of `.sum()`, range 0-4.
* **Language per instrument.** `language` follows the instrument’s original language: SCOFF, WI-7 and EURONET-SOMA are EN-primary with a German translation, PC-PTSD, SSD-12 and ISR-Z DE-primary. Where no validated original could be evidenced, **no** translation was invented.
* **Cut-offs stay documentation.** Published cut-offs (SCOFF ≥ 2, PC-PTSD ≥ 3) are documented as `qualifiedInterval` in the ObservationDefinitions but not shipped as executable interpretation logic.
* **Terminology.** For none of the six instruments do LOINC or SNOMED CT carry a code for the instrument itself (checked against LOINC 2.83 and SNOMED International 2026-05-01); coding is via the MII questionnaire catalogue.

### 2026.5.2 — 2026-07-27 (released, tag v2026.5.2, package)

Patch release (fix-only) — **no** changes to instruments, profiles or terminology. Recommended for everyone running 2026.4.0–2026.5.1.

#### Bugfix: import fails in HAPI FHIR (server does not start)

The packages **2026.4.0–2026.5.1** could not be loaded into HAPI FHIR — the server aborted at startup:

```
HAPI-0838: ConceptMap[url='…/ConceptMap/mii-cm-pro-bdi-ii-to-promis-depression-observation']
           contains at least one group without a value in ConceptMap.group.source
→ HAPI-1286: Error installing IG … → Application run failed → Unable to start web server

```

* **Cause:** the ConceptMap `mii-cm-pro-bdi-ii-to-promis-depression-observation` introduced in 2026.4.0 was an incomplete stub (only 2 of 64 PROsetta Stone anchor points, `group` without `source`/`target` CodeSystem). HAPI rejects ConceptMaps without `group.source` on package install and aborts the server start. 2026.3.0 contained **no** ConceptMap and therefore loaded cleanly.
* **Fix:** the ConceptMap stub was removed from source and package. The BDI-II→PROMIS depression T-score conversion remains as a complete FHIRPath crosswalk in the BDI-II questionnaire; a CQL library solution is planned for 2027.
* **Verified:** 2026.5.2 was tested in HAPI FHIR (v7.6.0) and starts cleanly; the remaining ConceptMap `mii-cm-pro-phq-9-linkid-migration` installs correctly (it carries `sourceScope`/`targetScope`).

#### Package hygiene (fixed alongside)

* Removed: three accidentally packaged IG-Publisher lifecycle artifacts (`onLoad-ig-working.json`, `onLoad-ig-updated.json`, `onGenerate-ig-working.json` — a triple copy of the ImplementationGuide with an identical canonical URL) are now filtered out in the Firely Bake build (`onLoad-*`/`onGenerate-*`/`onCheck-*`), as are macOS files (`._*`, `.DS_Store`) defensively. Not a HAPI startup blocker, but unclean packaging.
* Fixed: uniform versioning — all conformance resources consistently carry `2026.5.2`. Previously shipped packages contained mixed version states (down to `2026.0.0`) because `fsh-generated` was not regenerated on every version bump.

### 2026.5.1 — 2026-07-13 (released, tag v2026.5.1, GitHub release + package)

Patch release on 2026.5.0.

#### Migration & breaking changes

* **`BREAKING` (carried over from 2026.5.0):** the PHQ-9 item linkIds were switched in 2026.5.0 from the `phq-phq9-q01…q10` scheme to the shared PHQ-D block namespace (`phq-phq2a…i` + `phq-phq9-difficulty`). Existing PHQ-9 QuestionnaireResponses with old linkIds no longer match the questionnaire from 2026.5.0 on.
* Added: **ConceptMap `mii-cm-pro-phq-9-linkid-migration`** — maps the old PHQ-9 linkIds 1:1 onto the new ones (10 items: `phq-phq9-q01…q09` → `phq-phq2a…i`, `phq-phq9-q10` → `phq-phq9-difficulty`) for migrating existing responses. The calculated items (`phq-phq9-score-total`, `phq-phq9-promis-tscore`) were not renamed.

### 2026.5.0 — 2026-07-13 (released, tag v2026.5.0, GitHub release + package)

Minor release: two new instruments (**WHODAS 2.0 12-item** and **PHQ-15**), the shared **PHQ-D item bank** (PHQ-9/PHQ-15), uniform **MII score coding** across all score ObsDefs and a **CI improvement** (ValueSet expansion) that permanently fixes answerValueSet answer validation.

#### New instruments

* Added: **WHODAS 2.0 12-item (self-report)** — WHO Disability Assessment Schedule 2.0, 12 items across 6 ICF domains, 30-day recall, 5-point scale (0–4). English primary with German translations (validated PCOR-MII wordings). Answers via `answerValueSet` (`mii-vs-pro-whodas-12-answer-list`) with ordinalValue weights on the CodeSystem concepts. **Limitation score** `mii-obsdef-pro-score-whodas12-simple-sum` (0–48, SNOMED `715823002`, MII catalogue `whodas12-simple-sum`, higher = more impairment). Incl. example QuestionnaireResponse + score Observation and IG page. 
* **Licence:** WHODAS 2.0 © WHO 2010. Terms are machine-readable as `copyright` on Questionnaire and CodeSystem: free clinician self-use; electronic/data-capture use requires a WHO usage agreement (free for non-commercial use); translations require WHO approval; MII FHIR content CC0, WHODAS item text © WHO.
 
* Added: **PHQ-15** (somatic symptom burden, PHQ-D) — 15 items, 4-week recall, 3-point scale (0–2). English primary with German translations (PHQ-D, Löwe et al. 2002). Answers via `answerValueSet` with ordinalValue weights. Score `mii-obsdef-pro-score-phq-15` (0–30, LOINC `70273-8`) incl. **severity categories** (Kroenke et al. 2002: 0–4 / 5–9 / 10–14 / 15–30) as `qualifiedInterval` reference ranges. Incl. IG page. Licence: freely available (public domain), PHQ-D.

#### Architecture: PHQ-D item bank

* Changed: **PHQ-9 and PHQ-15 use a shared PHQ-D block linkId scheme** (`phq-phq…`). Items contained in both instruments (sleep `phq-phq2c`, fatigue `phq-phq2d`) share the same linkId — the basis for item-based scoring across instruments.
* Changed: PHQ-15 switched to `answerValueSet` + CodeSystem `ordinalValue` (EN-first); `copyright`/licence status set explicitly on PHQ resources.

#### Scoring & terminology

* Changed: **MII catalogue code (`code.coding[mii]`) added to all score ObservationDefinitions** (PROMIS-29 ×8, PROMIS Cognitive Function SF4a, depression T-score, BDI-II, PHQ-9, PHQ-15) — alongside LOINC/SNOMED, uniformly queryable via the MII score catalogue (EQ-5D/EORTC/DASS-21/PRO-CTCAE already had it).

#### Technical improvements

* Changed: **CI** — `expand-valuesets.js` now runs after SUSHI in the IG build and writes `vs.expansion` from local CodeSystems. The validator can thereby resolve the MII-controlled `answerValueSet` answer scales; the previously reported “value not in the specified options” findings on example QuestionnaireResponses disappear (PHQ-15, WHODAS and future answerValueSet instruments).

### 2026.4.1 — 2026-06-15 (released, tag v2026.4.1)

Patch release on v2026.4.0: fixes missing version metadata on the 3 EQ-5D-5L ObservationDefinitions, discovered while baking v2026.4.0.

FHIR resources:

* Fixed: `mii-obsdef-pro-score-eq5d5l-index`, `…-profile`, `…-vas` — `* insert ObsDefVersion` and `* insert MetaProfile(...)` added (previously both RuleSets were missing, so no `artifact-version` extension in the package and no `meta.profile` entry with a versioned canonical). All other ObsDefs already had both.

Verification:

* Before: 36 ObsDefs with artifact-version=2026.4.0, 3 without (EQ-5D)
* After: 39 ObsDefs with artifact-version=2026.4.1

### 2026.4.0 — 2026-06-14 (released, tag v2026.4.0)

Two thematic additions in one release: **PROMIS consolidation** (PROMIS-16 PROPr, wording migration, copyright model) and **symptom screening for oncological and palliative care** (MIDOS2 + PRO-CTCAE oncology base screening).

#### Symptom screening (MIDOS2 + PRO-CTCAE oncology base screening)

PRO instruments:

* Added: **MIDOS2** (Minimal Documentation System for Patients in Palliative Care, DGP) — palliative symptom screening with 13 items (11 symptoms on the DGP 4-point severity scale, well-being on a 4-point scale, free text)
* Added: **PRO-CTCAE oncology base screening** (DKG) — subset of the NCI PRO-CTCAE with a MIDOS2-equivalent symptom selection, 10 AEs / 23 items, depressed mood via PRO-CTCAE-conform multi-mapping (#55 Discouraged + #56 Sad), anxiety+tension via #54 Anxiety

Architecture:

* Added: PRO-CTCAE Complete as master item bank, derivatives via `derivedFrom`
* Added: catalogue entries `midos-midos2` and `proctcae-onkologisches-basisscreening`

Terminology & mapping:

* Added: MIDOS2 CodeSystem with the DGP 4-point severity scale; separate well-being scale
* Added: SNOMED properties on MIDOS2 item codes (where unambiguous; Snowstorm verification pending)
* Added: MIDOS2 ↔ PRO-CTCAE item-level mapping (11 AEs, 23 items)
* Verified: PRO-CTCAE item wordings against the NCI original (EN/DE); discrepancies #27 Hair Loss + #59 Vaginal Discharge (int → amt) documented

IG documentation & examples:

* Added: `midos2.md` and `proms-onkologisches-basisscreening.md` pages, registered under the PRO Library
* Added: example responses for both instruments (MIDOS2 sum 19/33; oncology patient under chemotherapy)
* Status: both instruments `draft` + `experimental`; MIDOS2 source verification against Stiel et al. 2010/2012 pending (bead `5jd`)

#### PROMIS consolidation

PRO instruments:

* Added: **PROMIS-16 Profile v2.1 (PROPr)** — ultra-short multi-domain instrument, 16 items across 8 domains (incl. Cognitive Function); all items with the official German wordings from the PHO PDF “PROMIS-16 Profile v2.1 (PROPr), German, 20 September 2024”. Score calculation (PROPr utility + 8 domain T-scores) deliberately deferred (CQL library `mii-lib-promis-16` planned)
* Fixed: **PROMIS-29 wording migration** — 25 item texts aligned with the official German wordings (previously AI-generated/LOINC-fragment translations). Source hierarchy: the PHO PDF “PROMIS-29 Profile v2.1 German, 06 April 2020” is normative; the PCOR-MII Master Item-Level Dictionary is the secondary cross-check
* Fixed: **PROMIS-29 pain-interference verb tense** — 4 items switched to past tense per the PHO PDF; **answer scales** — 5 items (HI7, AN3, Sleep116, Sleep20, Sleep44) moved from the frequency to the intensity scale with the corresponding LOINC code swap; **SRPPER23-CaPS** — wrong LOINC 62041-9 replaced by 76709-5 with matching German text
* Changed: **PROMIS Cognitive Function SF 4a** — copyright RuleSet added (wordings were already PHO-conform)

Architecture & licensing:

* Added: central RuleSet `PROMIS_Copyright_DE` with layered attribution on all PROMIS questionnaires (MII FHIR structure / PROMIS items © PHO / German translations via PCOR-MII, curated by CPCOR Charité / LOINC © Regenstrief)
* Added: `publisher`, `copyright`, `useContext` and CPCOR contact on all PROMIS questionnaire instances; new ValueSet `MII_VS_PRO_PROMIS_Intensity_Response_Scale` (LOINC LL1024-0)
* Clarified: `mii-qst-pro-promis-29-de` is a presentation variant only (DE-primary for renderers that ignore the `translation` extension); the EN-primary main version is authoritative

Tooling & verification:

* Added: skill `extract-qst-translations` — extracts item texts and translation extensions from generated questionnaires and diffs them against the PCOR-MII master (MATCH/DIFF counters)
* Verified: PROMIS-29 against the PHO PDF word-identical after the fixes; PROMIS-16 MATCH=15, DIFF=0; Cognitive Function SF 4a MATCH=4, DIFF=0

### 2026.3.0 — 2026-05-08 (released, tag v2026.3.0)

PRO instruments:

* Added: GAD-7 — first implementation with questionnaire, terminology and scoring (#80); superseded by the 2026.7.0 re-implementation in the PHQ-D namespace

FHIR resources:

* Fixed: PROMIS-29 English variant repaired — 33 defective item texts corrected
* Removed: incomplete PROMIS-29 minimal variant
* Removed: incomplete ConceptMap stub `mii-cm-pro-bdi-ii-to-promis-depression-observation` (only 2 of 64 PROsetta Stone entries). Architectural decision: score conversions will be modelled as CQL libraries (planned for the 2027 release)
* Fixed: capabilities extension completed on `mii-qst-pro-promis-cognitive-function-sf4a`; added to `mii-qst-pro-pro-ctcae-breast-de` (displayable+collectable=true; calculatable/extractable/domainAligned=false — deliberate, pending composite-grade scoring decisions)

### 2026.2.0 — 2026-03-30 (released, tag v2026.2.0, Simplifier package published)

PRO instruments:

* Added: DASS-21 (Depression Anxiety Stress Scales) — full implementation with questionnaire, terminology (CodeSystem, ValueSets), scoring and examples; IG documentation page

Dependencies and tooling:

* Changed: de.gematik.isik 5.0.0 → 5.1.1; hl7.fhir.uv.extensions.r4 5.1.0 → 5.2.0 (consistent with the Imaging and Laboratory modules)

ObservationDefinition:

* Fixed: depression T-score ObsDef — population information moved from `qualifiedInterval.context.coding` to `qualifiedInterval.appliesTo`

EORTC QLQ-C30 ValueSet architecture:

* Changed: ValueSets converted from contained to standalone external ValueSets (variant A); post-SUSHI expansion script for LHC Forms rendering; display texts added

Quality assurance:

* Fixed: ObsDef titles deduplicated; broken `{{render:infobox}}` syntax replaced with Markdown blockquotes; CodeSystem/ValueSet switched to short ids

Note: the DASS-21 and QA items were originally planned as a standalone v2026.1.0 release but were never published as their own package; they first shipped as part of v2026.2.0.

### 2026.0.1 — 2026-01-26

Bugfix release with PROMIS-29 additions and canonical URL correction.

FHIR resources:

* Added: PROMIS-29 German variant and comprehensive examples
* Fixed: PROMIS-29 QuestionnaireResponse validation errors; canonical URLs standardised to https; packageId corrected (kerndatensatz.pro → kerndatensatz.pros)

IG documentation:

* Changed: PROMIS IG pages reorganised, tree rendering fixed; individual pages for the abstract profiles; SDC STU3 spec links added

### 2026.0.0 — 2026-01-12

First stable release of the MII PRO module for productive use.

FHIR resources and profiles:

* Added: SearchParameters for Questionnaire, QuestionnaireResponse, Observation; CapabilityStatement documenting the supported FHIR operations
* Fixed: meta.profile added to all Observation example instances

Version management and metadata:

* Added: MetaProfile RuleSet for consistent profile conformance with versioned canonicals (`{canonical}|{version}`); ObsDefVersion RuleSet (R5 backport of artifact-version for R4); version RuleSets centralised in `input/fsh/rulesets/version.fsh`

Dependencies and tooling:

* Changed: de.medizininformatikinitiative.kerndatensatz.meta updated to 2026.0.0; package.json name corrected to `de.medizininformatikinitiative.kerndatensatz.pros`; package.bake.yaml added for the Firely Bake packaging workflow

Quality assurance and developer experience:

* Added: EORTC QLQ-C30 validation suppressions and QA documentation; questionnaire and score catalogue maintenance; CI with inline Java validation and Gradle caching; Claude Code build/release/IG-export skills

### 2026.0.0-ballot

Initial ballot version focused on SDC-based PRO capture and score calculation.

PRO instruments: PHQ-9 (raw + T-score), EQ-5D-5L (index, VAS, profile scores), PROMIS-29 Profile v2.1 (7 domains with automatic scoring), PROMIS Cognitive Function SF4a, BDI-II (reference implementation), EORTC QLQ-C30 (15 subscales).

FHIR profiles and extensions: MII_PR_PRO_Questionnaire (SDC-based, calculated expressions, conditional display), MII_PR_PRO_QuestionnaireResponse (SDC extraction), MII_PR_PRO_Score_Blueprint and MII_PR_PRO_Score_Instance, the questionnaire capabilities extension.

Terminology strategy: MII-controlled CodeSystems and ValueSets with ordinalValue extensions for reliable score calculation; German translations via translation extensions; FHIRPath `.ordinal()` for weight-based calculations.

Technical basis: FHIR R4 (4.0.1) with SDC 3.0.0; de.medizininformatikinitiative.kerndatensatz.meta 2026.0.0; de.gematik.isik 5.0.0.

