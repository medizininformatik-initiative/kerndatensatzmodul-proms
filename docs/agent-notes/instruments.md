# Instrument catalogue (agent note)

Relocated from the former CLAUDE.md on 2026-11-16 and reconciled against `input/fsh/definitions/`.
The authoritative, linked table is the IG page **PRO Library** (`input/pagecontent/pro-library.md`);
this note is the quick lookup for agents. One folder per instrument under `input/fsh/definitions/`.

## Fully modelled instruments (Questionnaire + answer scale + score ObservationDefinition + example)

| Folder | Instrument | Instrument code(s) | Catalogue code | Scoring | Licence tier |
|---|---|---|---|---|---|
| `phq-9/` | PHQ-9 | LOINC 44249-1 | `phq-phq9` | sum 0-27, FHIRPath | free |
| `phq-15/` | PHQ-15 | LOINC 69728-4 | `phq-phq15` | sum 0-30 | free |
| `gad-7/` | GAD-7 | LOINC 69737-5 | `phq-gad7` | sum 0-21 | free |
| `dass-21/` | DASS-21 | (none) | `dass-dass21` | 3 subscale sums | free |
| `bdi-ii/` | BDI-II | LOINC 89210-9 | `bdi-bdi2` | sum 0-63 | commercial: data and scoring structure only, no item texts |
| `eq-5d/` | EQ-5D-5L (variants minimal, displayable, collectable, answer-coding) | SNOMED 73041000052103 | `euroqol-eq5d5l` | index, VAS, profile (CQL planned) | registration (EuroQol) |
| `promis-29/` | PROMIS-29 Profile v2.1 (+ `-de`, `-minimal` variants) | LOINC 62337-1 | `promis-promis29` | 7 domain raw + T-scores, variables; CQL library `mii-lib-pro-promis-29` | usage request via CPCOR |
| `promis-depression-sf4a/` | PROMIS Depression SF 4a v1.0 | LOINC 76343-3 | `promis-depression-sf4a` | raw + T-score | CPCOR |
| `promis-cognitive-function-sf4a/` | PROMIS Cognitive Function Abilities SF 4a v2.0 | LOINC 81525-8 | `promis-cognitive-function-sf4a` | raw + T-score | CPCOR |
| `promis-global-health/` | PROMIS Global Health v1.2 (10 items) | LOINC 85524-7 | `promis-global-health` | GPH / GMH | CPCOR |
| `promis-33/` | PROMIS-33 = PROMIS-29 + Cognitive Function SF 4a, first SDC **modular** questionnaire | (none) | `promis-promis33` | inherited from sub-questionnaires | CPCOR |
| `promis-16/` | PROMIS-16 (Edelen et al. 2024), 8 domains | (none) | `promis-promis16` | PROPr utility + domain T-scores delegated to CQL (beads `5at`) | CPCOR |
| `eortc-qlq-c30/` | EORTC QLQ-C30 | SNOMED 273446001 | `eortc-qlq-c30` | 15 subscales, linear transform 0-100; function scales inverted, symptom scales standard | registration (EORTC) |
| `pro-ctcae/` | PRO-CTCAE German Breast Cancer subset (21 symptoms) | (none) | `proctcae-breast-de` | composite grade, CQL `mii-lib-pro-ctcae` | free (NCI) |
| `proms-onkologisches-basisscreening/` | Onkologisches Basisscreening (DKG), PRO-CTCAE based, symptom set parallel to MIDOS2 | (none) | `proctcae-onkologisches-basisscreening` | composite grade (CQL) | free |
| `midos2/` | MIDOS2 (DGP), 11 symptoms + well-being + free text | (none) | `midos-midos2` | symptom sum | free for clinical use |
| `whodas/` | WHODAS 2.0 12-item, validated PCOR-MII German text | (none) | (see folder) | simple sum 0-48, dedicated Observation profile | WHO licence, terms recorded in `copyright` (beads `bnm`) |
| `scoff/` | SCOFF (Morgan et al. 1999) | (none) | `scoff` | yes/no sum | free |
| `wi-7/` | Whiteley-7 (Fink et al. 1999) | (none) | `wi-7` | sum | free |
| `pc-ptsd/` | PC-PTSD | (none) | `pc-ptsd` | yes/no sum | free |
| `ssd-12/` | SSD-12 (Toussaint et al.) | (none) | `ssd-12` | sum | free |
| `isr-z/` | ISR-Z (ICD-10-Symptom-Rating, Zwang) | (none) | `isr-z` | mean | free |
| `euronet-soma/` | EURONET-SOMA single items (Rief et al. 2017) | (none) | `euronet-soma` | single items | free |

SCOFF, WI-7, PC-PTSD, SSD-12, ISR-Z and EURONET-SOMA form the PCOR-MII PSS screening set;
their modelling conventions are in `docs/design/pcor-pss-instrumente.md`.

## Metadata-only references (licensing: no item texts, not displayable)

| Folder | Instrument | Code | Capabilities |
|---|---|---|---|
| `hads/` | HADS, Hospital Anxiety and Depression Scale | SNOMED 273524006 | calculatable, extractable |
| `epds/` | EPDS, Edinburgh Postnatal Depression Scale | SNOMED 273441006 | none |
| `ces-d/` | CES-D, Center for Epidemiologic Studies Depression Scale | none | none |
| `k6/` | K6, Kessler Psychological Distress Scale | none | none |

Open question carried over: whether HADS, EPDS, CES-D and K6 are standalone instruments or part of
larger frameworks for catalogue categorisation.

## Cross-instrument content

- `domains/` holds the cross-instrument domain mappings (currently `depression`).
- ConceptMaps present: `gad-7/mii-cm-pro-gad-7-linkids.fsh`, `phq-9/mii-cm-pro-phq-9-linkid-migration.fsh`.
  The BDI-II-to-PROMIS and PHQ-9-to-PROMIS score mappings mentioned in older notes do not exist yet.
- Catalogue CodeSystems: `input/fsh/profiles/mii-cs-pro-questionnaire-catalogue.fsh` and
  `mii-cs-pro-score-catalogue.fsh`; every new instrument registers a code in both.

## PROMIS-33 modular form

Root `mii-qst-pro-promis-33-modular` carries `sdc-questionnaire-subQuestionnaire` references.
`scripts/assemble-questionnaire.py` writes the assembled `Questionnaire-mii-qst-pro-promis-33.json`
into `input/predefined-resources/` after `sushi .`. Root and assembled form deliberately have
different canonicals because the IG Publisher refuses two resources with one canonical URL
("URL is also used by"); `derivedFrom` points back. Re-run the script after any change to
PROMIS-29 or Cognitive Function SF 4a.

## Licensing tiers (governance gap)

Instruments span public domain (PHQ family, PROMIS), WHO licence (WHODAS), commercial (BDI-II) and
registration-required (EQ-5D, EORTC). `license` in sushi-config.yaml still says CC0-1.0, the README
says CC BY 4.0 is intended for MII-authored content; neither covers third-party item text. A formal
per-resource licence-status framework (tier A open, B metadata-only, C licensed carve-out, driven by
the `capabilities` extension) is not implemented. See `docs/agent-notes/status-2025-11-archive.md`.
