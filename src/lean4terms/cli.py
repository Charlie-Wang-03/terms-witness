"""Command line entry point. Commands are added as their gates are implemented."""
import argparse
import json
import platform
import subprocess
import sys
from importlib.metadata import version


def doctor():
    tools = {}
    for name, command in {
        "uv": ["uv", "--version"],
        "lean": ["lean", "--version"],
        "lake": ["lake", "--version"],
    }.items():
        result = subprocess.run(command, text=True, encoding="utf-8", errors="replace", capture_output=True)
        tools[name] = {"exit_code": result.returncode, "version": result.stdout.strip(), "stderr": result.stderr.strip()}
    try:
        import z3
        tools["z3"] = z3.get_version_string()
        tools["jsonschema"] = version("jsonschema")
    except ImportError as exc:
        tools["dependency_error"] = str(exc)
    payload = {"python": platform.python_version(), "tools": tools}
    print(json.dumps(payload, indent=2))
    if not platform.python_version().startswith("3.12.") or tools.get("z3") != "4.15.4" or tools.get("jsonschema") != "4.25.1" or not tools["lean"]["version"].startswith("Lean (version 4.36.0") or any(tools[n]["exit_code"] for n in ("uv", "lean", "lake")):
        return 4
    return 0


def main(argv=None):
    parser = argparse.ArgumentParser(prog="lean4terms")
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("doctor")
    lookup = sub.add_parser("lookup", help="trace a document, version, clause or norm to Lean")
    lookup.add_argument("reference")
    semantics = sub.add_parser("semantics", help="replay semantic comparisons in Lean")
    semantics.add_argument("case", nargs="?", help="rules, account, renewal, funds, grant or erasure")
    agreement = sub.add_parser("agreement", help="inspect a standalone Lean agreement")
    agreement.add_argument("reference", help="alias, product/agreement, namespace or version")
    agreement.add_argument("--clause", help="source number or @offset")
    agreement.add_argument("--force", help="filter e.g. duty, claim, permission, ban, power, priority")
    inv = sub.add_parser("inventory", help="inspect retained editions and intersect source ranges")
    inv.add_argument("reference", nargs="?", help="edition path, alias, version ID or source ID")
    inv.add_argument("--clause", help="number, subitem or @character offset")
    inv.add_argument("--unselected", action="store_true", help="only body units without a source range")
    inv.add_argument("--check", action="store_true", help="omit the edition list")
    inv.add_argument("--full-source", action="store_true", help="compare against local captures")
    inv.add_argument("--regenerate", action="store_true", help="rebuild outlines from local captures")
    inv.add_argument("--reader", action="store_true", help="write a private offline reader to .cache")
    inv.add_argument("--markdown", action="store_true", help="print the metadata-only review sheet")
    discover = sub.add_parser("discover", help="search independent Lean agreement objects")
    mode = discover.add_mutually_exclusive_group()
    mode.add_argument("--derive", action="store_true",
                      help="derive exception, balance, timing and delegation constraints")
    mode.add_argument("--cohort", choices=("baseline", "transfer"),
                      help="rebuild a fixed sample using the benchmark engine")
    discover.add_argument("--replay", metavar="RESULTS", help="verify a previous results.json")
    analyze = sub.add_parser("analyze", help="search typed rulebooks and verify finite certificates in Lean")
    analyze.add_argument("--check", action="store_true", help="print the summary and local artifact path")
    analyze.add_argument("--replay", metavar="RESULTS", help="recompute and compare a saved results.json")
    sub.add_parser("validate")
    gen = sub.add_parser("generate")
    gen.add_argument("--check", action="store_true")
    search = sub.add_parser("search")
    search.add_argument("--all", action="store_true", required=True)
    search.add_argument("--check", action="store_true")
    proof = sub.add_parser("verify")
    proof.add_argument("--all", action="store_true", required=True)
    report = sub.add_parser("report")
    report_sub = report.add_subparsers(dest="report_command", required=True)
    report_build = report_sub.add_parser("build")
    report_build.add_argument("--check", action="store_true")
    site = sub.add_parser("site")
    site_sub = site.add_subparsers(dest="site_command", required=True)
    site_build = site_sub.add_parser("build")
    site_build.add_argument("--check", action="store_true")
    sub.add_parser("coverage")
    history = sub.add_parser("versions")
    modes = history.add_subparsers(dest="action", required=True)
    modes.add_parser("check").add_argument("--full-source", action="store_true")
    scan = modes.add_parser("scan")
    scan.add_argument("document", choices=["M", "P"])
    scan.add_argument("file")
    release = sub.add_parser("release-check")
    release.add_argument("--local", action="store_true", required=True)
    corpus = sub.add_parser("corpus")
    corpus_sub = corpus.add_subparsers(dest="corpus_command", required=True)
    imp = corpus_sub.add_parser("import")
    for flag in ("agreement", "file", "retrieval-url", "observed-at"):
        imp.add_argument("--" + flag, required=True)
    ver = corpus_sub.add_parser("verify")
    ver.add_argument("--mode", choices=("public", "full"), required=True)
    args = parser.parse_args(argv)
    if args.command in ("agreement", "semantics"):
        from . import agreements, semantics
        try:
            result = (semantics.inspect(args.case) if args.command == "semantics" else
                      agreements.inspect(args.reference, args.clause, args.force))
            print(json.dumps(result, ensure_ascii=False, indent=2))
            return 0
        except (ValueError, KeyError, OSError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    if args.command == "inventory":
        from . import inventory
        try:
            result = inventory.query(args)
            print(result if args.markdown else json.dumps(result, ensure_ascii=False, indent=2))
            return 0
        except (ValueError, KeyError, OSError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    if args.command in ("discover", "analyze"):
        from . import analyzers, probes
        try:
            if args.command == "analyze":
                result = analyzers.run(args.check, args.replay)
            elif args.derive:
                from . import derive
                result = derive.run(args.replay)
            elif args.cohort:
                from . import benchmark
                result = benchmark.run(args.cohort, args.replay)
            else:
                result = probes.run(args.replay)
            print(json.dumps(result, ensure_ascii=False, indent=2))
            return 0
        except (ValueError, KeyError, OSError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    if args.command == "lookup":
        from . import studies
        try:
            print(json.dumps(studies.lookup(args.reference), ensure_ascii=False, indent=2))
            return 0
        except ValueError as exc:
            parser.error(str(exc))
    if args.command == "doctor":
        return doctor()
    if args.command == "versions":
        from . import history
        try:
            result = (history.check(args.full_source) if args.action == "check"
                      else history.scan(args.document, args.file))
            print(json.dumps(result, indent=2))
            return 0
        except (ValueError, KeyError, OSError, subprocess.CalledProcessError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    if args.command == "validate":
        from .validation import validate
        try:
            print(json.dumps(validate(), indent=2))
            return 0
        except (ValueError, OSError, KeyError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    if args.command == "generate":
        from .generate import generate
        try:
            print(json.dumps(generate(args.check), indent=2))
            return 0
        except ValueError as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 6
    if args.command == "search":
        from .search import run
        try:
            print(json.dumps(run(args.check), indent=2))
            return 0
        except RuntimeError as exc:
            print(json.dumps({"status": "unknown", "error": str(exc)}), file=sys.stderr)
            return 5
        except ValueError as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 6 if args.check else 4
    if args.command == "verify":
        from .verify import verify
        try:
            print(json.dumps(verify(), indent=2))
            return 0
        except (ValueError, RuntimeError, OSError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 4
    if args.command in ("report", "site"):
        module = __import__("lean4terms.reporting" if args.command == "report" else "lean4terms.site", fromlist=["build"])
        try:
            print(json.dumps(module.build(args.check), indent=2))
            return 0
        except (ValueError, OSError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 6 if args.check else 3
    if args.command == "coverage":
        from .coverage import calculate
        print(json.dumps(calculate(), indent=2))
        return 0
    if args.command == "release-check":
        from .release import release_check
        payload = release_check()
        print(json.dumps({"technical_public_gate": payload["technical_public_gate"],
                          "full_source_gate": payload["full_source_gate"],
                          "public_release_approval": payload["public_release_approval"],
                          "run_dir": payload["run_dir"]}, indent=2))
        return 0 if payload["technical_public_gate"] == "passed" else 7
    if args.command == "corpus":
        from . import corpus as module
        try:
            if args.corpus_command == "import":
                result = module.import_file(args.agreement, args.file, args.retrieval_url, args.observed_at)
            else:
                from . import china
                registry = module.verify(args.mode)
                research = china.check_sources(china.load(), args.mode == "full")
                result = {"status": "passed", "mode": args.mode,
                          "versions": registry["versions"] + research["versions"],
                          "clauses": registry["clauses"] + research["passages"],
                          "registry": registry, "china_research": research}
            print(json.dumps(result, indent=2))
            return 0
        except (ValueError, OSError, UnicodeError) as exc:
            print(json.dumps({"status": "failed", "error": str(exc)}), file=sys.stderr)
            return 3
    return 2


if __name__ == "__main__":
    sys.exit(main())
