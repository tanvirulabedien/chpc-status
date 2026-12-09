"""Download Materials Project phonon band structures for the SwiftBTE materials (needs MP_API_KEY in the environment).
Writes one small JSON per material (path distances, frequencies in THz, tick labels) to the output folder."""
import json, os, sys, traceback
from mp_api.client import MPRester
from pymatgen.phonon.plotter import PhononBSPlotter

IDS = {"Si": "mp-149", "Ge": "mp-32", "C": "mp-66", "GaAs": "mp-2534", "InP": "mp-20351",
       "SiC": "mp-8062", "GaN": "mp-804", "AlN": "mp-661"}
out = sys.argv[1]; os.makedirs(out, exist_ok=True)
with MPRester(os.environ["MP_API_KEY"]) as m:
    for name, mid in IDS.items():
        rec = dict(material=name, mp_id=mid)
        try:
            s = m.get_structure_by_material_id(mid)
            rec.update(formula=s.composition.reduced_formula, lattice_abc=list(s.lattice.abc), spacegroup=s.get_space_group_info()[0])
            bs = m.get_phonon_bandstructure_by_material_id(mid)
            d = PhononBSPlotter(bs).bs_plot_data()
            rec.update(distances=[list(map(float, x)) for x in d["distances"]],
                       frequency_THz=[[list(map(float, b)) for b in seg] for seg in d["frequency"]],
                       ticks=dict(distance=list(map(float, d["ticks"]["distance"])), label=d["ticks"]["label"]))
        except Exception as e:
            rec["error"] = repr(e)[:500]; traceback.print_exc()
        json.dump(rec, open(f"{out}/{name}.json", "w"))
        print(name, mid, "ok" if "error" not in rec else rec["error"][:120], flush=True)
