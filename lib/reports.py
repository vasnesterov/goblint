"""Reports (Task 2 answers) and how two of them, or a report and an observed race, are matched.

A report: {"location": str, "level": "race" | "unknown", "accesses": [{"file", "line", "end_line"?}, ...]}.
Files are relative to the program's source root. An access covers the lines line..end_line.

Matching rule (the same everywhere): two access *lines* must agree.
  - A report covers an observed race (two sites) if each site lies on one of the report's access lines.
    If both sites are the same line, one access line is enough.
  - Two reports are the same item if one of them has two accesses that the other covers.
"""
from __future__ import annotations


def access_match(a: dict, b: dict) -> bool:
    return (a["file"] == b["file"] and a["line"] <= b.get("end_line", b["line"])
            and b["line"] <= a.get("end_line", a["line"]))


def covers(report: dict, s1: dict, s2: dict) -> bool:
    acc = report["accesses"]
    return any(access_match(a, s1) for a in acc) and any(access_match(a, s2) for a in acc)


def same_item(r1: dict, r2: dict) -> bool:
    def one_way(x, y):
        acc = x["accesses"]
        if len(acc) == 1:
            return covers(y, acc[0], acc[0])
        return any(covers(y, acc[i], acc[j]) for i in range(len(acc)) for j in range(i + 1, len(acc)))
    return one_way(r1, r2) or one_way(r2, r1)


def site(key_part: str) -> dict:
    """'src/a.c:12' -> {"file": "src/a.c", "line": 12}"""
    f, ln = key_part.rsplit(":", 1)
    return {"file": f, "line": int(ln)}


def covers_race(report: dict, race_key: str) -> bool:
    """race_key is 'file:line <-> file:line' as produced by lib/tsan.py."""
    a, b = (site(p) for p in race_key.split(" <-> "))
    return covers(report, a, b)


def race_as_report(race_key: str) -> dict:
    a, b = (site(p) for p in race_key.split(" <-> "))
    return {"location": "", "level": "race", "accesses": [a, b]}
