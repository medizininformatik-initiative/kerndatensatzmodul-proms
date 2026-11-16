# Terminology strategy: why weights live where they live (agent note)

Relocated from the former CLAUDE.md on 2026-11-16 and updated to the SDC 4.0 state of the code.
The IG page `input/pagecontent/terminology-strategies.md` is the published version of this
reasoning; the RuleSets that implement it are in `input/fsh/rulesets/answer-scales.fsh`.

## The constraint

Standard international terminologies cannot carry MII scoring weights:

1. **LOINC answer lists carry no weights.** LL358-3 (the PHQ 4-point frequency scale) has the four
   LA codes and English texts but no numeric scoring value. A `calculatedExpression` that sums
   `answer.value.weight()` therefore yields nothing unless the weight is attached locally.
2. **Foreign code systems cannot be extended.** MII does not own LOINC or SNOMED CT, so an
   `itemWeight` property cannot be added to their concepts; an `answerValueSet` over LOINC or
   SNOMED codes would be weightless.
3. **German wording is missing or unvalidated** in most international answer lists. Validated German
   item texts come from the instrument authors (PHQ-D, PCOR-MII Item Level Dictionary, CPCOR).

## The rule derived from it (SDC 4.0, `itemWeight`)

A weight has exactly three legitimate homes; pick one per instrument and write it with the RuleSets,
never by hand:

| Case | Home of the weight | RuleSets |
|---|---|---|
| MII owns the answer scale (validated instrument scale) | `itemWeight` **property** on the concept of an MII CodeSystem; items bind via `answerValueSet` or inline Coding from that CodeSystem | `ItemWeightProperty` (declaration), `WeightedConcept`, `WeightedConceptIntl` |
| Foreign codes (LOINC LA codes, SNOMED yes/no) | `itemWeight` **extension on `answerOption`** | `WeightedOption`, `WeightedOptionIntl` |
| Shared scales | one RuleSet per scale, e.g. `Phq4PointFrequencyAnswerOptions` (PHQ-9, GAD-7), `YesNoAnswerOptions` (SNOMED 373066001 / 373067005 per TC Terminologien) | in `answer-scales.fsh` |

Never on `valueCoding` (LHC-Forms and fhirpath.js do not read it there; the profile forbids it),
never on `ValueSet.compose` concepts (disallowed since SDC 4.0; BDI-II lost its weights exactly there),
never `ordinalValue` (SDC 3 legacy; one remnant is still in `bdi-ii/mii-cs-pro-bdi-bdi2.fsh`).

The runtime guard `scripts/scoring-smoke.test.mjs` evaluates every `.weight()` expression with a
synthetic response and the referenced CodeSystems injected as `contained`. fhirpath.js reads weights
on CodeSystem concepts only as extensions or via a terminology server, so robust server-side scoring
goes through CQL (channel B in `input/pagecontent/scoring.md`).

## History (for reading old commits and pages)

- 2025: migrated SDC STU4 draft to STU3 for tool compatibility. Interim state: `ordinalValue`
  extensions, FHIRPath `.ordinal()`, STU3 parent profile URLs.
- 2026 dependency upgrade (`hl7.fhir.uv.sdc` 4.0.0): back to `itemWeight` and `.weight()`.
  Pages or skill descriptions that still say `ordinalValue` or `.ordinal()` describe the interim state.

## Strategic consequences

- MII-controlled answer CodeSystems give reliable calculated expressions, validated German
  designations, normative authority over scoring, and a foundation for item banking, modular
  questionnaires and CAT.
- Interoperability with LOINC is kept by coding the Questionnaire (`code`) and items with LOINC where
  codes exist, and by the LOINC supplement CodeSystem `mii-cs-pro-loinc-supplement` for validated
  German wordings. Bridges to external scoring (CQL, StructureMap) are the long-term path.
- The IG once advertised "Expandable / Terminologieserver" questionnaire variants; the decision is
  MII-controlled terminology or local evaluation for anything that must score reliably. Provision of
  the PRO terminology via a terminology service is beads `epb`.

## Language model

- `language = #en`, English primary text, German via the `translation` extension on every item text
  (groups, display, questions, score items). Instruments that are German-only by validation are the
  exception (MIDOS2, Onkologisches Basisscreening, PRO-CTCAE breast subset).
- Answer CodeSystems: English `display`, German `designation` (`#de`). For SNOMED yes/no no
  translation extension is set; SNOMED carries the German designations itself.
- Enforced by `scripts/check-questionnaire-languages.py` (guard A: translation on every item text and
  no German primary text; guard B: PROMIS German texts match the validated master TSV in
  `.claude/skills/extract-qst-translations/reference/`) and `scripts/language-model-check.sh` for prose.

## Item identifiers vs LOINC codes

Validation studies use their own item ids, which differ from LOINC codes. linkIds use the study id
with an instrument prefix (`promis-pfa11` rather than LOINC 61597-1; `phq-phq2a`;
`euroqol-eq5d5l-q01-MO`). This keeps traceability to the validation study and lets FHIRPath select
scored items by regex, e.g. `linkId.matches('^promis-eddep(04|06|29|41)$')`. LOINC stays on
`item.code`. The full scheme is the IG page `input/pagecontent/id-systematics.md`.
