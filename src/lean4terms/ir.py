"""Small, typed, three-valued condition language. No dynamic evaluation."""
from __future__ import annotations

from enum import Enum


class Truth(str, Enum):
    YES = "yes"
    NO = "no"
    UNKNOWN = "unknown"


def truth(value):
    if value is None:
        return Truth.UNKNOWN
    if type(value) is not bool:
        raise TypeError("Boolean fact required")
    return Truth.YES if value else Truth.NO


def negate(value):
    return {Truth.YES: Truth.NO, Truth.NO: Truth.YES, Truth.UNKNOWN: Truth.UNKNOWN}[value]


def conjunction(values):
    values = list(values)
    return Truth.NO if Truth.NO in values else Truth.UNKNOWN if Truth.UNKNOWN in values else Truth.YES


def disjunction(values):
    values = list(values)
    return Truth.YES if Truth.YES in values else Truth.UNKNOWN if Truth.UNKNOWN in values else Truth.NO


def infer(expr, signature):
    """Return (sort, unit). Reject unknown fields, extra keys, mixed units."""
    if not isinstance(expr, dict):
        raise ValueError("AST node must be object")
    op = expr.get("op")
    keys = {
        "bool": {"op", "value"}, "int": {"op", "value", "unit"},
        "string": {"op", "value"}, "field": {"op", "name", "sort", "unit"},
        "and": {"op", "args"}, "or": {"op", "args"},
        "not": {"op", "arg"}, "eq": {"op", "left", "right"},
        "lt": {"op", "left", "right"}, "le": {"op", "left", "right"},
        "add": {"op", "left", "right"},
    }
    if op not in keys or set(expr) != keys[op]:
        raise ValueError("unknown op or invalid AST fields: " + str(op))
    if op == "bool":
        if type(expr["value"]) is not bool:
            raise ValueError("bool literal required")
        return ("bool", None)
    if op == "int":
        if type(expr["value"]) is not int:
            raise ValueError("int literal required")
        return ("int", expr["unit"])
    if op == "string":
        if type(expr["value"]) is not str:
            raise ValueError("string literal required")
        return ("string", None)
    if op == "field":
        declared = signature.get(expr["name"])
        if declared != (expr["sort"], expr["unit"]):
            raise ValueError("unknown field or signature mismatch: " + expr["name"])
        return declared
    if op in ("and", "or"):
        if not expr["args"] or any(infer(x, signature) != ("bool", None) for x in expr["args"]):
            raise ValueError("nonempty Boolean arguments required")
        return ("bool", None)
    if op == "not":
        if infer(expr["arg"], signature) != ("bool", None):
            raise ValueError("Boolean argument required")
        return ("bool", None)
    left, right = infer(expr["left"], signature), infer(expr["right"], signature)
    if left != right:
        raise ValueError("sort or unit mismatch")
    if op in ("lt", "le", "add") and left[0] != "int":
        raise ValueError("integer operands required")
    return left if op == "add" else ("bool", None)


def evaluate(expr, facts, signature):
    """Evaluate only validated AST; None is unknown, never false."""
    infer(expr, signature)
    op = expr["op"]
    if op in ("bool", "int", "string"):
        return expr["value"]
    if op == "field":
        value = facts.get(expr["name"])
        if value is not None:
            sort = expr["sort"]
            if (sort == "bool" and type(value) is not bool) or (sort == "int" and type(value) is not int) or (sort == "string" and type(value) is not str):
                raise TypeError("fact sort mismatch: " + expr["name"])
        return value
    if op == "not":
        v = evaluate(expr["arg"], facts, signature)
        return None if v is None else not v
    if op in ("and", "or"):
        vals = [truth(evaluate(x, facts, signature)) for x in expr["args"]]
        result = conjunction(vals) if op == "and" else disjunction(vals)
        return None if result == Truth.UNKNOWN else result == Truth.YES
    left = evaluate(expr["left"], facts, signature)
    right = evaluate(expr["right"], facts, signature)
    if left is None or right is None:
        return None
    return {"eq": lambda: left == right, "lt": lambda: left < right,
            "le": lambda: left <= right, "add": lambda: left + right}[op]()
