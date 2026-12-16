# Questionnaire capability pattern (agent note)

Relocated from the former CLAUDE.md on 2026-11-16. Published version: IG page
`input/pagecontent/questionnaire-capabilities.md`; extension definition:
`input/fsh/profiles/mii-ex-pro-questionnaire-capabilities.fsh` (mandatory 1..1 on every
Questionnaire conforming to `mii-pr-pro-questionnaire`).

## Composable capabilities, not variants

A Questionnaire does not have one capability but a **combination** that defines a use case. The
extension carries six booleans:

| Capability | Meaning |
|---|---|
| `displayable` | how data and results are shown (item texts present, rendering extensions) |
| `collectable` | how data is entered by users |
| `populatable` | how existing data is loaded (`initialExpression`, launch context) |
| `calculatable` | how scores are computed from data (`calculatedExpression`, variables, CQL) |
| `extractable` | how data is transferred into other resources (`observationExtract`) |
| `domainAligned` | items are mapped to the cross-instrument health domains |

Typical combinations:

1. `[collectable, calculatable, displayable]`: interactive form with live scoring (DiGA app).
2. `[collectable, extractable]` on the client plus `[populatable, calculatable, extractable]` on the
   server: mobile collection, server-side calculation.
3. `[populatable, calculatable, extractable]`: server-side scoring engine, historical recalculation.
4. `[populatable, displayable]`: read-only result viewer.
5. Metadata-only references (HADS, EPDS, CES-D, K6): licensing forbids item texts, so `displayable`
   is false; HADS keeps `calculatable` and `extractable`.

## Implementation strategy

- Prefer one questionnaire that adapts by context over separate variant resources. Pre-population
  uses `initialExpression` with conditional logic such as `iif(%sourceResponse.exists(), ...)`, so
  the same form serves direct collection and server-side calculation (PHQ-9 was the first to get this).
- EQ-5D-5L still ships explicit variants (`minimal`, `displayable`, `collectable`, `answer-coding`)
  because the licence separates what may be displayed from what may be computed.
- The capability booleans are the hook for the planned licence-tier framework (tier A open, B
  metadata-only, C licensed carve-out).

## Scoring channels (how capabilities map to where the score is computed)

Documented in `input/pagecontent/scoring.md`:

- Channel A, client scoring: FHIRPath `calculatedExpression` in the renderer
  (`collectable + calculatable + displayable`).
- Channel B, server scoring: CQL library via `Library/$evaluate`
  (`populatable + calculatable + extractable`); libraries in `input/cql/`.
- Channel C, external scoring: pre-computed scores imported as Observations (`extractable` only).

The readOnly score item with `code` and `observationExtract` is the shared contract of A and B.

## Why the catalogue is the hard part

Capability combinations, instrument versions, parent and proxy versions, modular assembly
(PROMIS-33) and licence tiers all multiply. Governance questions still open: versioning across
variants, migration paths between questionnaire versions, automated discovery and registration,
dependency tracking across questionnaires and mappings. Current implementation: two catalogue
CodeSystems in `input/fsh/profiles/` (`mii-cs-pro-questionnaire-catalogue`, `mii-cs-pro-score-catalogue`).
