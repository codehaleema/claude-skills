#!/usr/bin/env python3
"""pse_info.py - read a PyMOL session (.pse) WITHOUT PyMOL (a .pse is a Python pickle).

  python3 -I pse_info.py SESSION.pse [--pml SCRIPT.pml]

Prints: the saved camera view (18 numbers; [11] = camera distance), every object with its
type and enabled state (distance objects = the drawn bonds), and, with --pml, whether the
script's last set_view matches the session (all 18 numbers, 1e-3). Use before assembly:
- same camera distance for two renders -> same mm/px gives the same molecular size;
- a .pml whose set_view differs from the .pse = undecidable which made the PNG: ask;
- enabled distance objects must equal the confirmed bond list (display rule).
Object type codes (PyMOL names list, element [4]): 1 molecule, 4 distance, 9 map, 13 group...
"""
import argparse, pickle, re

class _Stub:
    """Placeholder for PyMOL classes inside the pickle, so a .pse loads with no PyMOL installed."""
    def __init__(self, *a, **k): pass
    def __setstate__(self, s): self.state = s

class _Unpickler(pickle.Unpickler):
    def find_class(self, module, name):
        try:
            return super().find_class(module, name)
        except (ModuleNotFoundError, AttributeError):
            return type(name, (_Stub,), {"_module": module})

TYPES = {1: "molecule", 2: "map", 3: "mesh", 4: "distance", 5: "callback", 6: "cgo",
         7: "surface", 8: "group?", 9: "map", 12: "alignment", 13: "group"}

def main():
    ap = argparse.ArgumentParser(); ap.add_argument("pse"); ap.add_argument("--pml")
    a = ap.parse_args()
    d = _Unpickler(open(a.pse, "rb"), encoding="latin1").load()
    raw = list(d["view"])
    if len(raw) >= 25:      # session layout: 4x4 rotation (column-major), camera pos (3), origin (3), front, back, ortho
        m = raw[:16]
        rot = [m[0], m[1], m[2], m[4], m[5], m[6], m[8], m[9], m[10]]
        v = rot + raw[16:19] + raw[19:22] + raw[22:24] + [raw[24]]
    else:
        v = raw[:18]
    print(f"{a.pse}\n  camera distance (view[11]): {abs(v[11]):.2f}\n  view: " + ", ".join(f"{x:.4f}" for x in v))
    print("  objects:")
    for n in d.get("names", []):
        if n and isinstance(n, list):
            print(f"    {n[0]:22s} {TYPES.get(n[4], n[4])!s:10s} {'enabled' if n[2] else 'DISABLED'}")
    if a.pml:
        s = open(a.pml, encoding="utf-8", errors="replace").read()
        live = [l for l in s.splitlines() if not l.lstrip().startswith("#")]
        txt = "\n".join(live)
        blocks = re.findall(r"set_view\s*\(([^)]*)\)", txt, re.S)
        if not blocks:
            print(f"  {a.pml}: no live set_view")
        else:
            nums = [float(x) for x in re.findall(r"-?\d+\.\d+(?:[eE][-+]?\d+)?|-?\d+", blocks[-1].replace("\\", " "))][:18]
            same = len(nums) == 18 and all(abs(x - y) < 1e-3 for x, y in zip(nums, v))
            print(f"  {a.pml}: last set_view distance {abs(nums[11]):.2f} -> "
                  f"{'MATCHES the session' if same else 'DIFFERS from the session (ask which view made the PNG)'}")

if __name__ == "__main__":
    main()
