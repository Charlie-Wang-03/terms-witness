"""Instantiate scoped policies from the pinned rules and the identified readings."""
from lean4terms import certify
from lean4terms.studies import require
from search import locate

# Document categories are roles in a particular comparison, never actual counterpart texts.
KINDS = "main service minimum arbitration english translation software supplement body heading".split()


def policies(mapping, packet, slots, spec):
    lines = ["open Lean4Terms Lean4Terms.Agreements Lean4Terms.Agreements.Derivation",
             "def mainDoc : Provision := { family := 0, applies := .yes }"]
    index = {}
    rows = mapping["rules"]
    refs = mapping["source"]["refs"]

    def gate(i, missing=None, exception=None, deny=None):
        r = rows[i]
        on = r["required"] + r["any_of"][:1]
        off = r["excluded"]
        if deny:
            on = [a for a in on if a != deny]
            off = off + [deny]
        if exception:
            on = on + [exception]
            off = [a for a in off if a != exception]

        def facts(xs):
            return certify.values(certify.atom(slots[x]) for x in xs if x != missing)
        return f"(fires {certify.ref(refs[i])} (observe {facts(on)} {facts(off)}))"

    def theorem(name, ids, description, tests):
        require(name not in index and tests, "Duplicate or empty policy")
        lines.append(f"theorem {name} : {certify.values(tests)}.all id = true := by decide +kernel")
        lines.append("#print axioms " + name)
        index[name] = dict(ids=ids, interpretation=description)

    # Assemble joint recipients from a common grant. An independently issued grant
    # must never be counted as another beneficiary of the first grant.
    groups = {}
    for pos, action, mode, group, reason, downstream in spec["licenses"]:
        i = locate(mapping, pos, action)
        require(rows[i]["force"] == "permission" and reason and mode in ("open", "exclusive")
                and downstream in ("yes", "no", "unknown"), "Missing license evidence")
        origin, dest, item, purposes, depth = packet["rows"][i]["types"]["grant"]
        require(depth != 0 or downstream == "no", "Contradictory delegation limit")
        tag = (pos, group, origin, item, tuple(purposes), mode, downstream)
        groups.setdefault(tag, []).append((i, dest, reason))

    for n, (key, members) in enumerate(groups.items()):
        pos, group, origin, item, purposes, mode, downstream = key
        ids = [i for i, _, _ in members]
        recipients = [d for _, d, _ in members]
        require(len(set(recipients)) == len(members), "Duplicate recipient")
        out = max([origin, *recipients]) + 1
        active = certify.values(gate(i) for i in ids)
        # Use one concrete right, territory, shared instant and purpose for each probe.
        slice_ = f"area{n}"
        license_ = f"grant{n}"
        kind = "shared" if mode == "open" else mode
        lines += [f"def {slice_} : Slice := ⟨some {origin},some {item},some 0,some 0,"
                  f"some {purposes[0]},{active}.foldl both .yes⟩",
                  f"def {license_} : License := ⟨{slice_},{certify.values(map(str, recipients))},"
                  f".{kind},.unknown,.{downstream}⟩"]
        restricted = kind == "exclusive"
        direct = ".yes" if restricted else ".no"
        uncertain = ".unknown" if restricted else ".no"
        verdict = ".unresolved" if restricted else ".coexist"
        tests = [f"{slice_}.active == .yes",
                 f"collision {license_} {slice_} {out} .direct .unknown == {direct}",
                 f"resolveGrant {license_} {slice_} {out} .direct .unknown live live [] == {verdict}",
                 f"collision {license_} {slice_} {origin} .ownerUse .unknown == {uncertain}",
                 f"collision {{ {license_} with ownerReserved := .yes }} {slice_} "
                 f"{origin} .ownerUse .unknown == .no",
                 f"collision {{ {license_} with ownerReserved := .no }} {slice_} "
                 f"{origin} .ownerUse .unknown == {direct}"]
        for recipient in recipients:
            tests.append(f"collision {license_} {slice_} {recipient} .direct .unknown == .no")
        for field, value in (("work", item + 1), ("issuer", origin + 1), ("right", 1),
                             ("territory", 1), ("purpose", max(purposes) + 1)):
            tests.append(f"collision {license_} {{ {slice_} with {field} := some {value} }} "
                         f"{out} .direct .unknown == .no")
        tests.append(f"collision {license_} {{ {slice_} with active := during 0 10 10 }} "
                     f"{out} .direct .unknown == .no")
        tests.append(f"collision {license_} {{ {slice_} with territory := none }} "
                     f"{out} .direct .unknown == {uncertain}")
        if downstream == "yes":
            for within, expected in (("yes", ".no"), ("unknown", uncertain), ("no", direct)):
                tests.append(f"collision {license_} {slice_} {out} .sublicense .{within} == {expected}")
        for i in ids:
            r = rows[i]
            for exc in r["excluded"]:
                tests.append(f"{gate(i, exception=exc)} == .no")
            for missing in r["required"]:
                tests.append(f"{gate(i, missing=missing)} == .unknown")
        theorem(f"License_{n}", ids, [x[2] for x in members], tests)

    for pos, action, left, right, reason in spec.get("modifiers", []):
        i = locate(mapping, pos, action)
        require((left, right) == ("shared", "exclusive") and reason, "Review modifiers")
        tests = [f"descriptionConflict .{left} .{right} .license .license {gate(i)} == .yes",
                 f"descriptionConflict .{left} .{right} .title .license {gate(i)} == .no",
                 "descriptionConflict .shared .exclusive .license .license .unknown == .unknown"]
        theorem(f"Modifiers_{pos}", [i], reason, tests)

    rankings = {}
    for pos, action, win, other, reason in spec["priorities"]:
        i = locate(mapping, pos, action)
        require(rows[i]["force"] == "effect" and reason, "Missing authority")
        if win in ("published", "serial"):
            rankings[win] = i
            continue
        lhs = 1 if win == "equal" else KINDS.index(win)
        rhs = KINDS.index(other)
        basis = ".equal" if win == "equal" else f"(.named {lhs} {rhs})"
        a = f"({{ mainDoc with family := {lhs} }} : Provision)"
        b = f"({{ mainDoc with family := {rhs} }} : Provision)"
        policy = f"[⟨{basis},{gate(i)}⟩]"
        forward, back = (".unresolved", ".unresolved") if win == "equal" else (".left", ".right")
        tests = [f"{gate(i)} == .yes", f"settle {a} {b} .yes {policy} == {forward}",
                 f"settle {b} {a} .yes {policy} == {back}",
                 f"settle {a} {b} .no {policy} == .coexist",
                 f"settle {a} {b} .unknown {policy} == .unknown",
                 f"settle {a} {{ {b} with applies := .unknown }} .yes {policy} == .unknown",
                 f"settle {a} {{ {b} with family := 99 }} .yes {policy} == .unresolved"]
        if win != "equal":
            missing, = rows[i]["required"]
            tests.append(f"settle {a} {b} .yes [⟨{basis},{gate(i, missing)}⟩] == .unknown")
            tests.append(f"settle {a} {b} .yes [⟨{basis},.yes⟩,⟨.named {rhs} {lhs},.yes⟩]"
                         " == .competing")
        theorem(f"Priority_{pos}", [i], reason, tests)

    if rankings:
        a, b = rankings["published"], rankings["serial"]
        tie, = rows[a]["excluded"]
        require(tie in rows[b]["required"], "Tie clause")
        # Derive the two votes from the actual clauses for both possible publication orders.
        def component(day, num):
            return f"(⟨0,.yes,true,some {day},some {num}⟩ : Provision)"
        x, y, z = component(1, 5), component(2, 1), component(2, 3)
        d1 = f"[⟨.publication,{gate(a)}⟩,⟨.serial,{gate(b, deny=tie)}⟩]"
        d2 = f"[⟨.publication,{gate(a, exception=tie)}⟩,⟨.serial,{gate(b)}⟩]"
        # Both bases are authorized. outranks checks each pair's chronology independently.
        both = "[⟨.publication,.yes⟩,⟨.serial,.yes⟩]"
        tests = [f"{gate(a)} == .yes", f"{gate(b, deny=tie)} == .no", f"{gate(a, exception=tie)} == .no", f"{gate(b)} == .yes",
                 f"settle {x} {y} .yes {d1} == .right",
                 f"settle {y} {z} .yes {d2} == .right",
                 f"settle {x} {y} .yes [] == .unresolved",
                 f"settle {y} {y} .yes {d2} == .unresolved",
                 f"settle mainDoc {y} .yes {d1} == .unresolved",
                 f"settle {{ {x} with published := none }} {y} .yes {both} == .unknown",
                 f"winners [{x},{y},{z}] {both} == [2]"]
        theorem("Publication", [a, b], "同一冲突范围，抽象发布次序和协议组成序号", tests)
    return lines, index
