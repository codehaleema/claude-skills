#!/usr/bin/env python3
"""verify_sources.py - identity and data checks for one HADDOCK docking figure (figure-assembly skill).

Reads the server's own exports and prints the values to compare with the content file, plus
internal-consistency checks. It never decides which cluster/bonds to report (docking-analysis does).

  python3 -I verify_sources.py --irmsd SCATTER.html [--fcc FCC.html] [--box BOX.html] [--rama RAMAN.pdf]
                               [--expect expect.json]

--expect (optional) JSON with any of: {"rank1": "Cluster N", "rank1_n": 0, "rank1_score": -0.00,
  "rank1_sd": 0.00, "rank2": "Cluster M", "n_models": 200, "n_clusters": 0, "pct_clustered": 0.0,
  "lowest_id": 0, "lowest_score": -0.00, "lowest_cluster": "Cluster N",
  "rama": [0.0, 0.0, 0.0, 0.0]}  (placeholder values)  -> each printed as MATCH / MISMATCH (scores to 0.01, % to 0.1).

Facts it relies on (HADDOCK 2.4 Bokeh exports, verified on two docking runs):
- 200 per-model rows, then one summary row per reported cluster, in RANK order;
- cluster statistics = the four best-scoring models; the server's table SD = POPULATION SD;
  the plot whiskers = SAMPLE SD (factor sqrt(4/3));
- box plots: quartiles = numpy/R type-7 percentiles; whiskers clipped at the 1.5 x IQR fence;
  the "Other" box = models with cluster field 0 only (not every model the legend calls "Other").
Requires numpy; --rama needs PyMuPDF (pip install pymupdf; import pymupdf).
"""
import argparse, base64, json, re, sys
from collections import defaultdict
import numpy as np


def refs(path):
    s = open(path, encoding="utf-8").read()
    js = re.search(r'<script type="application/json"[^>]*>(.*?)</script>', s, re.S).group(1)
    return list(json.loads(js).values())[0]["roots"]["references"]


def arr(v):
    if isinstance(v, dict) and "__ndarray__" in v:
        return np.frombuffer(base64.b64decode(v["__ndarray__"]), dtype=v["dtype"]).tolist()
    return v


def model_rows(path):
    for r in refs(path):
        if r["type"] == "ColumnDataSource":
            d = {k: arr(v) for k, v in r["attributes"]["data"].items()}
            if "hs" in d and "legend" in d:
                keys = [k for k in ("id", "hs", "legend", "air", "fcc", "irmsd", "clus") if k in d]
                return [dict(zip(keys, row)) for row in zip(*[d[k] for k in keys])]
    sys.exit(f"{path}: no per-model data source found")


RESULTS = []
def report(name, got, exp=None, tol=None):
    if exp is None:
        print(f"  {name:28s} {got}"); return
    ok = (abs(got - exp) <= tol) if tol is not None else (got == exp)
    RESULTS.append(ok)
    print(f"  {name:28s} {got}   expected {exp}   {'MATCH' if ok else 'MISMATCH'}")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--irmsd", required=True); ap.add_argument("--fcc"); ap.add_argument("--box")
    ap.add_argument("--rama"); ap.add_argument("--expect")
    a = ap.parse_args()
    E = json.load(open(a.expect)) if a.expect else {}

    rows = model_rows(a.irmsd)
    models, summ = rows[:200], rows[200:]
    print(f"== {a.irmsd}: {len(rows)} rows = 200 models + {len(summ)} cluster summary rows")
    g = defaultdict(list)
    for r in models: g[r["legend"]].append(r)
    stats = []
    for lab, rs in g.items():
        if lab == "Other": continue
        t = sorted(x["hs"] for x in rs)[:4]
        stats.append((np.mean(t), np.std(t), np.std(t, ddof=1), lab, len(rs)))
    stats.sort()
    print("  rank  cluster      n   top-4 mean  pop SD (table)  sample SD (plot whiskers)")
    for i, (m, sp, ss, lab, n) in enumerate(stats, 1):
        print(f"  {i:4d}  {lab:10s} {n:3d}   {m:9.2f}   {sp:8.2f}        {ss:8.2f}")
    order = [s[3] for s in stats]; summ_order = [r["legend"] for r in summ]
    report("summary-row order = computed rank", summ_order == order[:len(summ_order)])
    report("rank 1", order[0], E.get("rank1"))
    if "rank1_n" in E: report("rank-1 cluster size", stats[0][4], E["rank1_n"])
    if "rank1_score" in E: report("rank-1 top-4 mean", round(stats[0][0], 2), E["rank1_score"], 0.01)
    if "rank1_sd" in E: report("rank-1 population SD", round(stats[0][1], 2), E["rank1_sd"], 0.01)
    if "rank2" in E: report("rank 2", order[1], E["rank2"])
    report("models", len(models), E.get("n_models"))
    report("clusters (legend)", len(stats), E.get("n_clusters"))
    pct = round(100 * sum(1 for r in models if r["legend"] != "Other") / 200, 1)
    report("% clustered (legend)", pct, E.get("pct_clustered"), 0.05 if "pct_clustered" in E else None)
    if "clus" in models[0]:
        hidden = sum(1 for r in models if r["legend"] == "Other" and r["clus"] not in (0, "0"))
        print(f"  'Other' models with a non-zero cluster field: {hidden}  (report the bracketed % if > 0)")
    lo = min(models, key=lambda r: r["hs"])
    report("lowest-score model id", lo.get("id"), E.get("lowest_id"))
    report("lowest score", round(lo["hs"], 2), E.get("lowest_score"), 0.01 if "lowest_score" in E else None)
    report("lowest-score model cluster", lo["legend"], E.get("lowest_cluster"))

    if a.fcc:
        f = model_rows(a.fcc)
        same = [(r["hs"], r["legend"]) for r in f[:200]] == [(r["hs"], r["legend"]) for r in models]
        print(f"== {a.fcc}"); report("same 200 models as i-RMSD HTML", same, True)

    if a.box:
        print(f"== {a.box}")
        R = refs(a.box); box = defaultdict(list); fen = defaultdict(list); labels = {}
        for r in R:
            at = r["attributes"]
            if r["type"] == "VBar": box[at["x"]["value"]] += [at["top"]["value"], at["bottom"]["value"]]
            if r["type"] == "Rect": fen[at["x"]["value"]].append(at["y"]["value"])
            if r["type"] in ("LinearAxis", "CategoricalAxis") and at.get("major_label_overrides"):
                labels = {float(k): v for k, v in at["major_label_overrides"].items()}
        air = defaultdict(list)
        for r in models:
            # the server's "Other" box holds only models with cluster field 0; "Other" models whose
            # cluster field is beyond the reported clusters are not in it (2026-11-23)
            if r["legend"] == "Other" and "clus" in r and r["clus"] not in (0, "0"):
                continue
            air[r["legend"]].append(r["air"])
        has = lambda L, v: len(L) and min(abs(np.array(L) - v)) < 1e-6
        allok = True
        for x in sorted(box):
            # match each box to a cluster by its quartiles (labels may be overridden numbers)
            hit = None
            for lab, v in air.items():
                q = np.percentile(v, [25, 50, 75]); iqr = q[2] - q[0]
                lo_w = max(min(v), q[0] - 1.5 * iqr); hi_w = min(max(v), q[2] + 1.5 * iqr)
                if all(has(box[x], k) for k in q) and has(fen[x], lo_w) and has(fen[x], hi_w):
                    hit = lab; break
            allok &= hit is not None
            print(f"  box x={x}: {('reproduced from ' + hit + ' Eair') if hit else 'NOT reproduced'}")
        report("box plot quartiles + fence-clipped whiskers", allok, True)

    if a.rama:
        import pymupdf
        print(f"== {a.rama}")
        d = pymupdf.open(a.rama); p = d[0]; t = p.get_text()
        cs = b"".join(d.xref_stream(x) for x in p.get_contents()).decode("latin1")
        ops = re.findall(r'\(([A-Z]{3} +\d+ +\\\([A-Z]\\\))\)\s*Tj', cs)
        tl = re.findall(r'[A-Z]{3} +\d+ +\([A-Z]\)', t)
        report("residue labels: content stream = text layer", len(ops) == len(tl), True)
        print(f"  labels ({len(ops)}): {', '.join(o.replace(chr(92), '') for o in ops)}")
        pc = []
        for key in ("Most favoured", "Additional allowed", "Generously allowed", "Disallowed"):
            m = re.search(key + r".*?([\d.]+)%", t, re.S | re.I)
            pc.append(float(m.group(1)) if m else None)
        if "rama" in E:
            for name, got, exp in zip(("most favoured", "additional", "generous", "disallowed"), pc, E["rama"]):
                report(f"PROCHECK {name} %", got, exp, 0.05)
        else:
            print(f"  PROCHECK % (most fav / additional / generous / disallowed): {pc}")

    if RESULTS:
        print(f"\n{sum(RESULTS)}/{len(RESULTS)} checks MATCH" + ("" if all(RESULTS) else "  -> STOP: resolve every MISMATCH first"))
        sys.exit(0 if all(RESULTS) else 1)


if __name__ == "__main__":
    main()
