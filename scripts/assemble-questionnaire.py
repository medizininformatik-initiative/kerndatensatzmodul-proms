#!/usr/bin/env python3
"""SDC $assemble für modulare Questionnaires des Moduls (Offline-Variante).

Liest die SUSHI-Ausgabe (fsh-generated/resources), ersetzt jedes display-Item
mit sdc-questionnaire-subQuestionnaire durch die Wurzel-Items des referenzierten
Questionnaire (versioniert aufgelöst) und schreibt die assemblierte Fassung nach
input/predefined-resources/Questionnaire-<id ohne "-modular">.json.

Abweichung von SDC (assembliert = gleiche url/version wie die Wurzel), bewusst:
Im IG-Paket verweigert der IG Publisher zwei Ressourcen mit einer Canonical
("URL is also used by"), und ein Validator würde beim Auflösen von
QuestionnaireResponse.questionnaire zufällig eine von beiden treffen. Die
Wurzel trägt deshalb die Canonical …-modular, die assemblierte Fassung die
schlichte Canonical (die, die Manifeste pinnen); derivedFrom zeigt zurück.

Regeln nach SDC 4.0.0 "Modular Forms" (http://hl7.org/fhir/uv/sdc/STU4/modular.html):
  - Display-Item fällt weg, Wurzel-Items des Sub-Questionnaire rücken an seine Stelle
  - Abgleich: meta.security, implicitRules, language, endpoint/entryMode/performerType
  - Propagation: cqf-library, launch-context → Wurzel (je einmal); variable,
    targetConstraint → Container des Display-Items (Name eindeutig, sonst Fehler)
  - Fehler bei Extraktions-/Populations-Extensions auf der Sub-Wurzel, bei
    Modifier-Extensions, bei Rekursion und bei doppelten linkIds
  - Ergebnis: gleiche url + version wie die Wurzel; assemble-expectation
    'assemble-root' entfällt (sonst assemble→independent); assembledFrom je Sub;
    cqf-knowledgeCapability computable → executable

Aufruf NACH `sushi .` aus dem Repo-Root:
    python3 scripts/assemble-questionnaire.py mii-qst-pro-promis-33-modular
"""
import copy
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
SRC = ROOT / "fsh-generated" / "resources"
OUT = ROOT / "input" / "predefined-resources"

SDC = "http://hl7.org/fhir/uv/sdc/StructureDefinition/"
EXT_SUB = SDC + "sdc-questionnaire-subQuestionnaire"
EXT_EXPECT = SDC + "sdc-questionnaire-assemble-expectation"
EXT_FROM = SDC + "sdc-questionnaire-assembledFrom"
EXT_MODULAR = SDC + "sdc-questionnaire-modular"
EXT_ADAPTIVE = SDC + "sdc-questionnaire-questionnaireAdaptive"
EXT_KNOWCAP = "http://hl7.org/fhir/StructureDefinition/cqf-knowledgeCapability"
EXT_CQFLIB = "http://hl7.org/fhir/StructureDefinition/cqf-library"
EXT_LAUNCH = SDC + "sdc-questionnaire-launchContext"
EXT_VARIABLE = "http://hl7.org/fhir/StructureDefinition/variable"
EXT_TARGET = "http://hl7.org/fhir/StructureDefinition/targetConstraint"
EXT_CAPS = "https://www.medizininformatik-initiative.de/fhir/ext/modul-pro/StructureDefinition/mii-ex-pro-questionnaire-capabilities"
ALIGN_EXTS = [SDC + s for s in ("sdc-questionnaire-endpoint", "sdc-questionnaire-entryMode",
                                "sdc-questionnaire-performerType", "sdc-rendering-criticalExtension")]
FORBIDDEN_ROOT_EXTS = [SDC + s for s in (
    "sdc-questionnaire-definitionExtract", "sdc-questionnaire-itemExtractionContext",
    "sdc-questionnaire-itemPopulationContext", "sdc-questionnaire-observationExtract",
    "sdc-questionnaire-observation-extract-category", "sdc-questionnaire-observationLinkPeriod",
    "sdc-questionnaire-preferredTerminologyServer", "sdc-questionnaire-templateExtract",
    "sdc-questionnaire-templateExtractContext")]


def load_all():
    qs = {}
    for f in SRC.glob("Questionnaire-*.json"):
        d = json.loads(f.read_text(encoding="utf-8"))
        qs[(d["url"], d.get("version"))] = d
    return qs


def resolve(qs, canonical):
    url, _, ver = canonical.partition("|")
    if not ver:
        sys.exit(f"FEHLER: subQuestionnaire {canonical} ist nicht versioniert (SDC: SHOULD be version-specific)")
    try:
        return qs[(url, ver)]
    except KeyError:
        sys.exit(f"FEHLER: {canonical} nicht in {SRC}")


def check_alignment(root, sub):
    for path in ("implicitRules", "language"):
        if path in sub and sub[path] != root.get(path):
            sys.exit(f"FEHLER: {sub['id']}.{path}={sub[path]} passt nicht zur Wurzel ({root.get(path)})")
    sec_root = {json.dumps(c, sort_keys=True) for c in root.get("meta", {}).get("security", [])}
    sec_sub = {json.dumps(c, sort_keys=True) for c in sub.get("meta", {}).get("security", [])}
    if not sec_sub <= sec_root:
        sys.exit(f"FEHLER: meta.security von {sub['id']} ist keine Teilmenge der Wurzel")
    for url in ALIGN_EXTS:
        r = [json.dumps(e, sort_keys=True) for e in root.get("extension", []) if e["url"] == url]
        s = [json.dumps(e, sort_keys=True) for e in sub.get("extension", []) if e["url"] == url]
        if s and not set(s) <= set(r):
            sys.exit(f"FEHLER: {url.rsplit('/', 1)[1]} von {sub['id']} passt nicht zur Wurzel")
    if sub.get("modifierExtension"):
        sys.exit(f"FEHLER: {sub['id']} trägt modifierExtensions")
    for e in sub.get("extension", []):
        if e["url"] == EXT_ADAPTIVE:
            sys.exit(f"FEHLER: {sub['id']} ist adaptiv und darf kein Sub-Questionnaire sein")
        if e["url"] in FORBIDDEN_ROOT_EXTS:
            sys.exit(f"FEHLER: {sub['id']} trägt {e['url'].rsplit('/', 1)[1]} auf der Wurzel (gehört in ein group-Item)")


def propagate(root, container, sub):
    root_ext = root.setdefault("extension", [])
    cont_ext = container.setdefault("extension", [])
    for e in sub.get("extension", []):
        if e["url"] == EXT_CQFLIB:
            if not any(x["url"] == EXT_CQFLIB and x.get("valueCanonical") == e.get("valueCanonical") for x in root_ext):
                root_ext.append(copy.deepcopy(e))
        elif e["url"] == EXT_LAUNCH:
            code = json.dumps(next((x for x in e.get("extension", []) if x["url"] == "name"), None), sort_keys=True)
            if not any(x["url"] == EXT_LAUNCH and json.dumps(next((y for y in x.get("extension", []) if y["url"] == "name"), None), sort_keys=True) == code for x in root_ext):
                root_ext.append(copy.deepcopy(e))
        elif e["url"] == EXT_VARIABLE:
            name = e.get("valueExpression", {}).get("name")
            if any(x["url"] == EXT_VARIABLE and x.get("valueExpression", {}).get("name") == name for x in cont_ext):
                sys.exit(f"FEHLER: variable '{name}' aus {sub['id']} existiert im Container bereits")
            cont_ext.append(copy.deepcopy(e))
        elif e["url"] == EXT_TARGET:
            cont_ext.append(copy.deepcopy(e))
        # alles andere wird nicht propagiert (SDC: SHOULD be ignored)
    for c in sub.get("contained", []):
        if not any(x.get("id") == c.get("id") and x["resourceType"] == c["resourceType"] for x in root.setdefault("contained", [])):
            root["contained"].append(copy.deepcopy(c))


def assemble_items(qs, root, container, items, stack, used):
    out = []
    for it in items:
        subref = next((e.get("valueCanonical") for e in it.get("extension", []) if e["url"] == EXT_SUB), None)
        if subref:
            if it.get("type") != "display":
                sys.exit(f"FEHLER: subQuestionnaire auf Nicht-display-Item {it.get('linkId')}")
            sub = resolve(qs, subref)
            key = (sub["url"], sub.get("version"))
            if key in stack:
                sys.exit(f"FEHLER: Rekursion über {subref}")
            check_alignment(root, sub)
            propagate(root, container, sub)
            used.append(subref)
            out.extend(assemble_items(qs, root, container, copy.deepcopy(sub.get("item", [])), stack + [key], used))
        else:
            it = copy.deepcopy(it)
            if "item" in it:
                it["item"] = assemble_items(qs, root, it, it["item"], stack, used)
            out.append(it)
    return out


def all_linkids(items):
    for it in items:
        yield it["linkId"]
        yield from all_linkids(it.get("item", []))


def main(root_id):
    qs = load_all()
    src = SRC / f"Questionnaire-{root_id}.json"
    root = json.loads(src.read_text(encoding="utf-8"))
    asm = copy.deepcopy(root)
    asm.pop("item", None)
    used = []
    asm["item"] = assemble_items(qs, asm, asm, root.get("item", []), [(root["url"], root.get("version"))], used)
    ids = list(all_linkids(asm["item"]))
    dups = sorted({x for x in ids if ids.count(x) > 1})
    if dups:
        sys.exit(f"FEHLER: doppelte linkIds in der assemblierten Fassung: {dups}")

    if not root_id.endswith("-modular"):
        sys.exit("FEHLER: die Wurzel-Id muss auf -modular enden (Namenskonvention des Moduls)")
    asm_id = root_id[: -len("-modular")]
    asm["id"] = asm_id
    asm["url"] = root["url"][: -len("-modular")]
    # derivedFrom → Wurzel, mit SDC-Ableitungstyp 'extends' (der assemblierte Bogen
    # ergänzt die Wurzel um die Items der Teile); vorhandene derivedFrom der Wurzel bleiben.
    asm["derivedFrom"] = [f"{root['url']}|{root['version']}"] + [c for c in root.get("derivedFrom", [])]
    asm["_derivedFrom"] = [{"extension": [{"url": "http://hl7.org/fhir/StructureDefinition/questionnaire-derivationType",
                                           "valueCoding": {"system": "http://hl7.org/fhir/questionnaire-derivationType",
                                                           "code": "extends", "display": "Extends"}}]}] \
                         + [e for e in root.get("_derivedFrom", [])]
    asm.pop("text", None)
    # Profile: modular entfällt, Rest bleibt
    if "meta" in asm and "profile" in asm["meta"]:
        asm["meta"]["profile"] = [p for p in asm["meta"]["profile"] if not p.startswith(EXT_MODULAR)]
    ext = asm.get("extension", [])
    # assemble-expectation: assemble-root → entfällt; sonst assemble→independent
    new_ext = []
    for e in ext:
        if e["url"] == EXT_EXPECT:
            code = e.get("valueCode", "")
            if code == "assemble-root":
                continue
            e = dict(e, valueCode=code.replace("assemble-", "independent-"))
        if e["url"] == EXT_KNOWCAP and e.get("valueCode") == "computable":
            e = dict(e, valueCode="executable")
        if e["url"] == EXT_CAPS:
            for sub_e in e.get("extension", []):
                if sub_e["url"] in ("displayable", "collectable"):
                    sub_e["valueBoolean"] = True
        new_ext.append(e)
    # assembledFrom je verwendetem Sub-Questionnaire (einmal je Canonical), direkt nach knowledgeCapability
    seen = []
    for c in used:
        if c not in seen:
            seen.append(c)
    pos = next((i + 1 for i, e in enumerate(new_ext) if e["url"] == EXT_KNOWCAP), len(new_ext))
    for i, c in enumerate(seen):
        new_ext.insert(pos + i, {"url": EXT_FROM, "valueCanonical": c})
    asm["extension"] = new_ext
    asm["title"] = asm.get("title", "").replace(" — modular root", " (assembled)")
    asm["description"] = (
        "ASSEMBLED form of the modular root Questionnaire/" + root_id + " (see derivedFrom), generated by "
        "scripts/assemble-questionnaire.py per SDC 4.0.0 Modular Forms: all items of the sub-questionnaires "
        + ", ".join(c.split("/")[-1].split("|")[0] for c in seen)
        + " inlined in place of the display items, with their score items, variables and bound libraries "
        "(assembledFrom lists the parts with version). This is the executable questionnaire to pin in manifests "
        "and to reference from QuestionnaireResponses; it carries its own canonical because an IG package cannot "
        "hold two resources under one canonical.")
    OUT.mkdir(parents=True, exist_ok=True)
    dst = OUT / f"Questionnaire-{asm_id}.json"
    dst.write_text(json.dumps(asm, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"{dst.relative_to(ROOT)}: {len(ids)} items, subs={len(seen)}, extensions={len(new_ext)}")


if __name__ == "__main__":
    main(sys.argv[1] if len(sys.argv) > 1 else "mii-qst-pro-promis-33-modular")
