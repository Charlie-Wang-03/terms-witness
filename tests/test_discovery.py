import copy
import unittest

from lean4terms import discovery, discovery_replay, probes


def rule(force="permission", action="arbitrary", edition=0, **updates):
    row = dict(actor="user", counterpart="provider", action=action, force=force,
               required=[], any_of=[], excluded=[], reading="common", way="direct",
               object="o", purpose="p", period="t", channel="c", emits=[], roles=[], edition=edition)
    return row | updates


def run_rules(*rows):
    profiles = [dict(lineage=0, effective=d)
                for d in range(1, max(r["edition"] for r in rows)+2)]
    result = discovery.analyze(rows, profiles)
    discovery_replay.replay(rows, result)
    return result


def tasks(out, family):
    return [q for q in out["tasks"] if q["family"] == family]


class DiscoveryTests(unittest.TestCase):
    def test_actor_object_and_time_do_not_unify(self):
        for field in ("actor", "counterpart", "way", "object", "purpose", "period", "channel"):
            out = run_rules(rule(), rule("ban", **{field:"other"}))
            self.assertFalse(tasks(out, "conflict"))
            self.assertTrue(any(q["family"] == "conflict" for q in out["excluded"]))

    def test_remove_exception_repair_and_minimality(self):
        positive = rule(required=["member"])
        ban = rule("ban", excluded=["member"])
        out = run_rules(positive, ban)
        self.assertEqual(tasks(out, "conflict")[0]["overlap"], [])
        _, _, control = next(probes.controls([positive, ban], dict(editions=[], refs=[{}, {}])))
        repaired, = tasks(control, "repair")
        self.assertEqual((repaired["lost"], repaired["retained"], repaired["residual"]), ([1], [0], []))
        hit, = [x for x in tasks(control, "conflict") if x["overlap"]]
        self.assertEqual(hit["without"], [[3], [2]])
        self.assertEqual({x["status"] for x in tasks(control, "version")}, {"equivalent", "wider"})

    def test_independent_readings_and_versions(self):
        out = run_rules(rule(reading="first"), rule("ban", reading="other"))
        self.assertFalse(tasks(out, "conflict"))
        self.assertFalse(tasks(out, "version"))
        for req, expected in [(["x"], "equivalent"), (["y"], "incomparable"), ([], "wider"),
                             (["x", "y"], "narrower")]:
            out = run_rules(rule(required=["x"]), rule(required=req, edition=1))
            self.assertEqual(tasks(out, "version")[0]["status"], expected)
        self.assertTrue(any(q["reason"]=="budget" for q in run_rules(
            rule(required=list("abcdefghijkl")))["excluded"]))

    def test_observation_and_corrupt_certificate(self):
        rows = [rule(required=["x"], any_of=["a", "b"])]
        out = run_rules(*rows)
        pivots = tasks(out, "observation")[0]["pivots"]
        self.assertEqual({p["hidden"] for p in pivots}, {"x", "a", "b"})
        broken = copy.deepcopy(out)
        broken["tables"][0]["active"] = [[]]
        with self.assertRaises(ValueError):
            discovery_replay.replay(rows, broken)
        pivots[0]["no"] = pivots[0]["yes"]
        with self.assertRaises(ValueError):
            discovery_replay.replay(rows, out)

    def test_unknown_channel_and_independent_authority(self):
        start = rule(emits=[("seen", True)])
        end = rule("duty", "handle", actor="provider", counterpart="user", required=["seen"])
        route = rule(action="share", roles=["onward"], actor="provider", counterpart="user")
        basis = rule("duty", "lawful", roles=["basis"])
        out = run_rules(start, end, route, basis)
        def statuses(family):
            return {q["certificate"]["results"][0]["status"] for q in tasks(out, family)}
        self.assertEqual(statuses("reach"), {"cooperative", "blocked", "unknown"})
        self.assertEqual(statuses("delegation"), {"unknown", "covered", "gap"})
        altered = tasks(out, "reach")[0]
        altered["initial"] = altered["witness"]
        with self.assertRaises(ValueError):
            discovery_replay.replay([start, end, route, basis], out)
