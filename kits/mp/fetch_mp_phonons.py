"""Download Materials Project phonon band structures for the SwiftBTE materials (needs MP_API_KEY in the environment).
Writes one small JSON per material (path distances, frequencies in THz, tick labels) to the output folder."""
import json, os, sys, traceback
from mp_api.client import MPRester

IDS = {"Si": "mp-149", "Ge": "mp-32", "C": "mp-66", "GaAs": "mp-2534", "InP": "mp-20351",
       "SiC": "mp-8062", "GaN": "mp-804", "AlN": "mp-661"}
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
with MPRester(os.environ["MP_API_KEY"]) as m:
    for name, mid in IDS.items():
        rec = dict(material=name, mp_id=mid)
        try:
            s = m.get_structure_by_material_id(mid)
            rec.update(formula=s.composition.reduced_formula, lattice_abc=list(s.lattice.abc), spacegroup=s.get_space_group_info()[0])
            bs = None
            calls = [("default", lambda: m.get_phonon_bandstructure_by_material_id(mid))]
            ph = getattr(getattr(m, "materials", None), "phonon", None)
            for meth in ("phonopy", "dfpt", "pheasy"):
                for fn in ("get_bandstructure_from_material_id", "get_bandstructure_from_task_id"):
                    if ph is not None and hasattr(ph, fn):
                        calls.append((f"{fn}:{meth}", lambda fn=fn, meth=meth: getattr(ph, fn)(mid, phonon_method=meth)))
            for lab, call in calls:
                try:
                    bs = call(); rec["method"] = lab; break
                except Exception as e:
                    rec.setdefault("tried", []).append(f"{lab}: {repr(e)[:150]}")
            if bs is None:
                raise RuntimeError("no phonon band structure")
            def strip(o):
                if isinstance(o, dict):
                    return {k: strip(v) for k, v in o.items() if "eigendisplacement" not in k and "eigenvector" not in k}
                if isinstance(o, (list, tuple)):
                    return [strip(v) for v in o]
                if hasattr(o, "tolist"):
                    return o.tolist()
                if hasattr(o, "model_dump"):
                    return strip(o.model_dump())
                if hasattr(o, "as_dict"):
                    return strip(o.as_dict())
                return o if isinstance(o, (int, float, str, bool, type(None))) else str(o)
            rec.update(bs_class=type(bs).__name__, raw=strip(bs))
        except Exception as e:
            rec["error"] = repr(e)[:500]; traceback.print_exc()
        json.dump(rec, open(f"{out}/{name}.json", "w"))
        print(name, mid, "ok" if "error" not in rec else rec["error"][:120], flush=True)
