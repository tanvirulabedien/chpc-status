"""Called by the hourly status job: copy small first-principles results to the status repo (data/fp/<MAT>/)
and write data/fp/summary.md with each material's progress. Copies only known result files under 5 MB."""
import glob, os, re, shutil, sys
W = "/scratch/general/vast/u1477311/giftbte_repro"; D = f"{W}/dft"; R = sys.argv[1]
KEEP = ["spec.json", "unit.json", "matdyn.in", "disp.freq.gp", "CONTROL", "BTE.qpoints", "BTE.omega", "BTE.v",
        "BTE.w", "BTE.w_final", "BTE.w_anharmonic", "BTE.w_isotopic", "BTE.cv", "BTE.kappa_scalar", "BTE.kappa_tensor",
        "BTE.kappa", "BTE.ReciprocalLatticeVectors", "kappa_conv.txt"]
def done(p):
    try:
        return "JOB DONE" in open(p, errors="replace").read()[-4000:]
    except OSError:
        return False
def _read(p, tail=None):
    try:
        t = open(p, errors="replace").read()
    except OSError:
        return ""
    return t if tail is None else t[-tail:]


def diag(c, out):
    """A few hundred lines per case: symmetry, forces, DFPT progress, frequencies at Gamma, q2r/matdyn tails."""
    L = []
    for f in ("relax.out", "scf.out"):
        t = _read(f"{c}/{f}")
        L.append(f"== {f}")
        L += [l for l in t.splitlines() if "Sym. Ops" in l or "sym.ops" in l.lower()][-3:]
        L += [l for l in t.splitlines() if "Total force" in l][-2:]
        i = t.rfind("ATOMIC_POSITIONS")
        if i >= 0:
            L += t[i:i + 600].splitlines()[:8]
    parts = sorted(glob.glob(f"{c}/ph.out.part*")) + [f"{c}/ph.out"]
    ph = "".join(_read(p) for p in parts)
    if ph:
        ls = ph.splitlines()
        L.append(f"== ph.out ({len(parts)} log(s), {len(ph) // 1024} kB)")
        L += [l for l in ls if "Sym.Ops" in l or "Sym. Ops" in l][:3]
        k = next((i for i, l in enumerate(ls) if "Dynamical matrices for" in l), None)
        if k is not None:
            L += ls[k:k + 2]
        L.append("q-points started: %d; representations converged: %d" %
                 (sum("Calculation of q" in l for l in ls), sum("Convergence has been achieved" in l for l in ls)))
        L += [l for l in ls if "Calculation of q" in l][-2:]
        L += [l for l in ls if "Representation #" in l and "modes" in l][-2:]
        k = next((i for i, l in enumerate(ls) if "Diagonalizing the dynamical matrix" in l), None)
        if k is not None:
            L += [l for l in ls[k:k + 80] if "freq (" in l or "q = (" in l][:14]
        L += [l for l in ls if "WALL" in l][-1:]
    L.append("mat.dyn files: %d" % len(glob.glob(f"{c}/mat.dyn*")))
    for f, n in (("q2r.out", 2500), ("matdyn.out", 800)):
        t = _read(f"{c}/{f}", n)
        if t:
            L += [f"== {f} (tail)"] + t.splitlines()[-25:]
    open(f"{out}/diag.txt", "w").write("\n".join(L) + "\n")


rows = ["| material | relax | scf | phonons | dispersion | 3rd-order supercells | ShengBTE kappa (W/mK) |", "|---|---|---|---|---|---|---|"]
for m in sorted(d for d in os.listdir(D) if os.path.isfile(f"{D}/{d}/spec.json")):
    c = f"{D}/{m}"; out = f"{R}/data/fp/{m}"; os.makedirs(out, exist_ok=True)
    for sub in ("", "T300K/"):
        for k in KEEP:
            p = f"{c}/{sub}{k}"
            if os.path.isfile(p) and os.path.getsize(p) < 5e6:
                q = f"{out}/{sub.replace('/', '_')}{k}"
                if not os.path.exists(q) or os.path.getmtime(p) > os.path.getmtime(q):
                    shutil.copy2(p, q)
    eps = ""
    if os.path.isfile(f"{c}/ph.out"):
        t = open(f"{c}/ph.out", errors="replace").read()
        i = t.find("Dielectric constant in cartesian")
        if i >= 0:
            open(f"{out}/dielectric.txt", "w").write(t[i:i + 3000])
    try:
        diag(c, out)
    except Exception as e:                      # diagnostics must never stop the status job
        open(f"{out}/diag.txt", "w").write(f"diag failed: {e}\n")
    disp = [p for p in glob.glob(f"{c}/DISP.sc.in.*") if not p.endswith(".out")]
    ndone = sum(done(p + ".out") for p in disp)
    k = ""
    for p in (f"{c}/T300K/BTE.kappa_scalar", f"{c}/BTE.kappa_scalar"):
        if os.path.isfile(p):
            k = open(p).read().split("\n")[-2].split()[-1] if open(p).read().strip() else ""
            break
    yes = lambda b: "done" if b else ""
    rows.append(f"| {m} | {yes(done(c+'/relax.out'))} | {yes(done(c+'/scf.out'))} | {yes(done(c+'/ph.out'))} | "
                f"{yes(os.path.isfile(c+'/disp.freq.gp'))} | {f'{ndone}/{len(disp)}' if disp else ''} | {k} |")
open(f"{R}/data/fp/summary.md", "w").write("\n".join(rows) + "\n")
