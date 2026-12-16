# Archived roadmap and status items from CLAUDE.md (snapshot 2026-11-16)

These lines were removed from the instruction file during the agents-md schema 1 refactor. Each
checkbox is a candidate beads issue; items already visible in the repo are marked. Existing beads
references are kept verbatim (`5at`, `bnm`, `3r5`, `epb`, `py5`).

## 2025 ballot version (goal: working PRO workflow with score calculation)

- [x] PHQ-9 flagship example with full score calculation (present, also populatable)
- [x] PROMIS-29 with all domain scores (present, variables + CQL library)
- [x] PROMIS Depression SF 4a (present)
- [x] EQ-5D-5L displayable and extractable with index, VAS, profile scores (variants present)
- [x] EORTC QLQ-C30 scoring methodology and MII terminology (present)
- [x] BDI-II: fix score calculation or remove (fixed with itemWeight; weights lost again at SDC 4 upgrade and re-fixed 2026-11)
- [x] Workshop September 2025; Interop Summit poster 2025-09-19 (dates passed)
- [ ] Success criteria review: Questionnaire -> QuestionnaireResponse -> Observation end to end, calculated expressions on MII terminology, all ObservationDefinitions and Observation profiles present

## 2026 integration and interoperability

- [ ] Existing PROMs integration into the MII framework (ongoing; 27 instrument folders as of this snapshot)
- [ ] Cross-instrument score mapping PHQ-9 -> PROMIS Depression (no ConceptMap yet)
- [ ] Cross-instrument score mapping BDI-II -> PROMIS Depression (no ConceptMap yet)
- [ ] Validation studies for mapped scores
- [ ] Terminology strategy page update: drop "Expandable / Terminologieserver" variants in favour of MII-controlled terminology or local evaluation
- [ ] Other oncology-specific questionnaires are handled in the MII Oncology module (boundary decision to record)

## 2027 advanced architecture and clinical decision support

- [ ] PRO score evaluation and interpretation via CQL: individual and population-based scoring, Measure/MeasureReport
- [ ] Clinical cut-offs and severity thresholds (mild, moderate, severe)
- [ ] MID / MCID thresholds
- [ ] Population-specific normative ranges and percentiles
- [ ] Reliable change indices and measurement error boundaries
- [ ] Item-based architecture (foundation for CAT and modular questionnaires); see `architecture-decisions.md`
- [ ] CAT support infrastructure
- [ ] Comprehensive questionnaire catalogue system: versioning and capability management
- [ ] PROMIS-16 PROPr utility and domain T-scores via CQL library (beads `5at`)

## Governance and licensing

- [ ] Per-resource licence-status framework (tier A open, B metadata-only, C licensed carve-out) driven by the `capabilities` extension
- [ ] WHODAS licence question (beads `bnm`); WHODAS belongs under the DZPG epic (beads `3r5`)
- [ ] Align machine-readable `license` (CC0-1.0 in sushi-config.yaml and package.json) with the README's CC BY 4.0 statement
- [ ] Categorise HADS, EPDS, CES-D, K6: standalone instruments or parts of larger frameworks
- [ ] Provide the PRO terminology through a terminology service (beads `epb`)

## Pending architectural decisions (details in `architecture-decisions.md`)

- [ ] Score derivation pattern: method slicing vs derivedFrom slicing vs separate profiles vs invariants
- [ ] Mapping documentation strategy: ConceptMap, CQL or StructureMap
- [ ] Reference-range selection by patient context in ObservationDefinition

## Status notes that were in CLAUDE.md (historical)

- Development branch `dev`; 2026 dependency upgrade moved `dev` to SDC 4.0.0 (commit de5d6c45b2).
- 2025 SDC history: STU4 -> STU3 for tool compatibility (ordinalValue, `.ordinal()`), then SDC 4.0.0 (itemWeight, `.weight()`).
- EQ-5D-5L linkId standardisation per ID-Systematik (`euroqol-eq5d5l-q01-MO`, coded variant `euroqol-eq5d5l-coded-q01-MO`).
- WHODAS 2.0 on `dev` since commit 74f4601dee, still `experimental`.
- Simplifier IG `mii-pro-v2026-de` version 2025.0.4 published 2025-03-31 was the primary IG; the IG is now built by the IG Publisher via GitHub Actions and published to GitHub Pages, Simplifier receives the identical package via `scripts/publish-simplifier.sh`.
- Key contributors: Thomas Debertshäuser, Mathias Rose, Fabian Praßer, Karoline Buckow, Franziska Klepka.
- Intended use cases: ePRO collection, local harmonisation, inter-hospital harmonisation, cross-domain harmonisation.
