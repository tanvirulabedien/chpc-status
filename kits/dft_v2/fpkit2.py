"""fpkit2 (v2): input generation for the first-principles phonon chain used by SwiftBTE
(QE vc-relax -> scf -> ph.x [+ epsil for polar] -> q2r -> thirdorder -> ShengBTE).

    python fpkit.py relax  spec.json            -> relax.in
    python fpkit.py unit   spec.json relax.out  -> unit.in, sc.in, ph.in, q2r.in, CONTROL, unit.json
spec.json example (zincblende InP):
{"name": "InP", "species": [["In", 114.818, "In_ONCV_PBE-1.0.upf"], ["P", 30.9738, "P_ONCV_PBE-1.0.upf"]],
 "ibrav": 2, "celldm": {"1": 11.09}, "atoms": [["In", 0, 0, 0], ["P", 0.25, 0.25, 0.25]],
 "kpts": [8, 8, 8], "ecut": 70, "nq": [6, 6, 6], "sc": [4, 4, 4], "cutoff": -3, "ngrid": [24, 24, 24],
 "polar": true, "T": 300}
atoms are in crystal coordinates of the QE ibrav lattice.
"""
import json
import sys

import numpy as np

BOHR_A = 0.529177210903


def _species(s):
    return "ATOMIC_SPECIES\n" + "\n".join(f"{e} {m} {pp}" for e, m, pp in s["species"]) + "\n"


def _ctrl(calc, prefix="mat", extra=""):
    return (f"&control\n calculation='{calc}', prefix='{prefix}', outdir='./tmp', pseudo_dir='./', "
            f"tprnfor=.true., tstress=.true.{extra}\n/\n")


def _extra(s):
    return (", " + s["system_extra"]) if s.get("system_extra") else ""


# high-symmetry paths, points in units of 2*pi/a (cubic: conventional a; hexagonal: crystal coords)
PATHS = {
    "fcc": [("G", (0, 0, 0)), ("X", (0, 1, 0)), ("W", (0.5, 1, 0)), ("K", (0.75, 0.75, 0)), ("G", (0, 0, 0)),
            ("L", (0.5, 0.5, 0.5))],
    "hex": [("G", (0, 0, 0)), ("M", (0.5, 0, 0)), ("K", (1 / 3, 1 / 3, 0)), ("G", (0, 0, 0)), ("A", (0, 0, 0.5))],
}


def matdyn_input(s, cell, n=60):
    """matdyn.x input for the dispersion along the standard path, in crystal coordinates of the relaxed cell."""
    kind = "hex" if s["ibrav"] == 4 else "fcc"
    pts = PATHS[kind]
    if kind == "fcc":
        a = np.linalg.norm(cell[0]) * np.sqrt(2)              # conventional cubic constant
        crys = [np.array(p) @ cell.T / a for _, p in pts]     # c_i = q_cart . a_i / (2 pi), q_cart = p 2pi/a
    else:
        crys = [np.array(p, float) for _, p in pts]
    lines = [f"{c[0]:.8f} {c[1]:.8f} {c[2]:.8f} {n if k < len(crys) - 1 else 1}" for k, c in enumerate(crys)]
    return ("&input\n asr='crystal', flfrc='espresso.ifc2', flfrq='disp.freq', q_in_band_form=.true., "
            "q_in_cryst_coord=.true.\n/\n" + f"{len(crys)}\n" + "\n".join(lines) + "\n",
            [lab for lab, _ in pts])


def relax_input(s):
    cd = ", ".join(f"celldm({k})={v}" for k, v in s["celldm"].items())
    return (_ctrl("vc-relax", extra=", etot_conv_thr=1d-8, forc_conv_thr=1d-6") +
            f"&system\n ibrav={s['ibrav']}, {cd}, nat={len(s['atoms'])}, ntyp={len(s['species'])}, "
            f"ecutwfc={s['ecut']}{_extra(s)}\n/\n&electrons\n conv_thr=1d-12\n/\n&ions\n/\n&cell\n press_conv_thr=0.05\n/\n" +
            _species(s) + "ATOMIC_POSITIONS crystal\n" +
            "\n".join(f"{e} {x} {y} {z}" for e, x, y, z in s["atoms"]) +
            "\nK_POINTS automatic\n" + " ".join(map(str, s["kpts"])) + " 0 0 0\n")


def parse_relax(path, nat):
    """Final cell (Angstrom, rows = lattice vectors) and crystal positions from a vc-relax output."""
    L = open(path).read().splitlines()
    i0 = max(i for i, l in enumerate(L) if "Begin final coordinates" in l)
    cell = pos = None
    for i in range(i0, len(L)):
        l = L[i]
        if l.startswith("CELL_PARAMETERS"):
            if "alat" in l:
                alat = float(l.split("=")[1].strip(" )"))
                f = alat * BOHR_A
            elif "bohr" in l:
                f = BOHR_A
            else:
                f = 1.0
            cell = np.array([[float(x) for x in L[i + k].split()] for k in (1, 2, 3)]) * f
        if l.startswith("ATOMIC_POSITIONS"):
            assert "crystal" in l, "expected crystal positions"
            pos = [(L[i + k].split()[0], *map(float, L[i + k].split()[1:4])) for k in range(1, nat + 1)]
        if "End final coordinates" in l:
            break
    if cell is None:                       # cell printed only at start for some QE versions
        raise RuntimeError("no final CELL_PARAMETERS in relax output")
    return cell, pos


def unit_inputs(s, cell, pos):
    nat, ntyp = len(pos), len(s["species"])
    cellt = "CELL_PARAMETERS angstrom\n" + "\n".join(" ".join(f"{x:.10f}" for x in r) for r in cell) + "\n"
    post = "ATOMIC_POSITIONS crystal\n" + "\n".join(f"{e} {x:.10f} {y:.10f} {z:.10f}" for e, x, y, z in pos) + "\n"
    sysblk = f"&system\n ibrav=0, nat={nat}, ntyp={ntyp}, ecutwfc={s['ecut']}{_extra(s)}\n/\n&electrons\n conv_thr=1d-12\n/\n"
    unit = (_ctrl("scf") + sysblk + _species(s) + post + "K_POINTS automatic\n" +
            " ".join(map(str, s["kpts"])) + " 0 0 0\n" + cellt)
    # supercell template for thirdorder (Gamma point; one prefix per displacement)
    sc = (_ctrl("scf", prefix="sc##NUMBER##") +
          f"&system\n ibrav=0, nat=##NATOMS##, ntyp={ntyp}, ecutwfc={s['ecut']}{_extra(s)}\n/\n&electrons\n conv_thr={s.get('sc_conv_thr', '1d-12')}\n/\n" +
          _species(s) + "##CELL##\n##COORDINATES##\nK_POINTS gamma\n")
    nq = s["nq"]
    ph = (f"ph\n&inputph\n prefix='mat', outdir='./tmp', fildyn='mat.dyn', tr2_ph=1.0d-16, ldisp=.true., "
          f"nq1={nq[0]}, nq2={nq[1]}, nq3={nq[2]}{', epsil=.true.' if s.get('polar') else ''}\n/\n")
    q2r = "&input\n fildyn='mat.dyn', zasr='crystal', flfrc='espresso.ifc2'\n/\n"
    elems = [e for e, _, _ in s["species"]]
    types = [elems.index(e) + 1 for e, *_ in pos]
    nm = cell / 10.0
    ctrl = ("&allocations\n" f" nelements={ntyp}, natoms={nat}, ngrid(:)={' '.join(map(str, s['ngrid']))}, norientations=0\n&end\n"
            "&crystal\n lfactor=1.0,\n" +
            "".join(f" lattvec(:,{k+1})={nm[k,0]:.8f} {nm[k,1]:.8f} {nm[k,2]:.8f},\n" for k in range(3)) +
            " elements=" + " ".join(f'"{e}"' for e in elems) + ",\n types=" + " ".join(map(str, types)) + ",\n" +
            "".join(f" positions(:,{k+1})={x:.10f} {y:.10f} {z:.10f},\n" for k, (_, x, y, z) in enumerate(pos)) +
            f" scell(:)={' '.join(map(str, nq))}\n&end\n"
            f"&parameters\n T={float(s.get('T', 300))}, scalebroad=1.0\n&end\n"
            f"&flags\n isotopes=.true., nonanalytic={'.true.' if s.get('polar') else '.false.'}, espresso=.true.\n&end\n")
    return dict(unit=unit, sc=sc, ph=ph, q2r=q2r, ctrl=ctrl)


def born_block(ph_out, nat):
    """Dielectric tensor and Born charges (acoustic sum rule imposed) from ph.x output, as ShengBTE CONTROL lines.
    Without them ShengBTE adds no long-range dipole term to the (dipole-subtracted) QE force constants, and the
    phonon frequencies of strongly polar crystals come out wrong everywhere in the zone."""
    import re
    t = open(ph_out, errors="replace").read()
    i = t.rfind("Dielectric constant in cartesian axis")
    if i < 0:
        raise SystemExit("no dielectric tensor in " + ph_out)
    rows = re.findall(r"\(\s*([-\d.Ee+]+)\s+([-\d.Ee+]+)\s+([-\d.Ee+]+)\s*\)", t[i:i + 600])[:3]
    eps = np.array(rows, float)
    j = t.rfind("Effective charges (d Force / dE) in cartesian axis")
    blk = t[j:j + 400 * nat]
    Z = np.array(re.findall(r"E\*?[xyz]\s*\(\s*([-\d.Ee+]+)\s+([-\d.Ee+]+)\s+([-\d.Ee+]+)\s*\)", blk)[:3 * nat], float)
    Z = Z.reshape(nat, 3, 3)                       # Z[atom, E_alpha, F_beta]
    Z -= Z.mean(0, keepdims=True)                  # acoustic sum rule: sum over atoms = 0
    out = []
    for a in range(3):
        out.append(f" epsilon(:,{a+1})=" + " ".join(f"{eps[b, a]:.8f}" for b in range(3)) + ",")
    for k in range(nat):
        for a in range(3):
            out.append(f" born(:,{a+1},{k+1})=" + " ".join(f"{Z[k, b, a]:.8f}" for b in range(3)) + ",")
    return "\n".join(out) + "\n", eps, Z


if __name__ == "__main__":
    cmd, spec = sys.argv[1], json.load(open(sys.argv[2]))
    if cmd == "relax":
        open("relax.in", "w").write(relax_input(spec))
    elif cmd == "unit":
        cell, pos = parse_relax(sys.argv[3], len(spec["atoms"]))
        f = unit_inputs(spec, cell, pos)
        for k, name in (("unit", "unit.in"), ("sc", "sc.in"), ("ph", "ph.in"), ("q2r", "q2r.in"), ("ctrl", "CONTROL")):
            open(name, "w").write(f[k])
        md, labels = matdyn_input(spec, cell)
        open("matdyn.in", "w").write(md)
        a = np.linalg.norm(cell, axis=1)
        json.dump(dict(cell_A=cell.tolist(), lengths_A=a.tolist(), positions=pos, path=labels), open("unit.json", "w"), indent=1)
        print("relaxed |a| (A):", np.round(a, 5), "volume A^3:", round(abs(np.linalg.det(cell)), 4))
    elif cmd == "born":
        nat = len(spec["atoms"])
        blk, eps, Z = born_block(sys.argv[3], nat)
        c = open("CONTROL").read()
        if "born(" not in c:
            c = c.replace(" scell(:)=", blk + " scell(:)=")
            open("CONTROL", "w").write(c)
        print("epsilon diag", np.round(np.diag(eps), 4), "| Z* diag per atom", [np.round(np.diag(z), 4).tolist() for z in Z])
    else:
        sys.exit(__doc__)
