"""Pose les monstres et les coffres de Couveciel, là où l'on peut vraiment aller à pied, et remplit ile.json.

    python placer.py        (après fabriquer_ile.py, avant generer_ile.py)
"""
import json
from collections import deque
from pathlib import Path

import numpy as np

from fabriquer_ile import C, CIME, DEPART, PAS, SOL, centre, rayon

ICI = Path(__file__).resolve().parent.parent
LIEUX = json.loads((ICI / "terrain/lieux.json").read_text("utf8"))
MOUS = ("air", "light", "short_grass", "pale_moss_carpet", "hanging_roots", "cobweb", "rail", "fern", "short_grass", "white_carpet", "orange_carpet", "brown_carpet")
SENS = (("east", 1, 0), ("west", -1, 0), ("south", 0, 1), ("north", 0, -1))


def marcher(S, depart):
    N = S.shape[1]
    vu, q = {depart}, deque([depart])
    while q:
        x, z, y = q.popleft()
        for _, a, b in SENS:
            u, w = x + a, z + b
            if not (0 <= u < N and 0 <= w < N):
                continue
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                if v > y and S[y + 2, z, x]:
                    continue
                if S[v - 1, w, u] and not S[v:max(v, y) + 2, w, u].any():
                    if (u, w, v) not in vu:
                        vu.add((u, w, v))
                        q.append((u, w, v))
                    break
    return vu


def main():
    T = np.load(ICI.parent / "terrain-couveciel.npz")
    V, noms = T["volume"], [str(n) for n in T["noms"]]
    S = ~np.isin(V, [i for i, b in enumerate(noms) if b.split("[")[0] in MOUS])
    fiche = json.loads((ICI / "ile.json").read_text("utf8"))
    d = (DEPART[0] + C, DEPART[1] + C, LIEUX['depart'][1])
    vu = marcher(S, d)
    etages = {}
    for x, z, y in vu:
        etages.setdefault((x, z), []).append(y)
    pris, postes, coffres = [], [], []

    def niveau(u, w, y0, tolere):
        return next((y for y in etages.get((u, w), ()) if y0 is None or abs(y - y0) <= tolere), None)

    def poste(m, x, z, regarde, y0, r=1, haut=3, ecart=3.5, loin=8, tolere=2):
        for _, u, w in sorted((a * a + b * b, int(x + C) + a, int(z + C) + b) for a in range(-loin, loin + 1) for b in range(-loin, loin + 1)):
            y = niveau(u, w, y0, tolere)
            if y is None or any(np.hypot(u - a, w - b) < max(ecart, e) and abs(y - v) < 6 for a, b, v, e in pris):
                continue
            if S[y + 1:y + haut, w - r:w + r + 1, u - r:u + r + 1].any() or any(niveau(u + a, w + b, y, 1) is None for a in range(-r, r + 1) for b in range(-r, r + 1)):
                continue
            pris.append((u, w, y, ecart))
            yaw = (round(np.degrees(np.arctan2(-(regarde[0] - u + C), regarde[1] - w + C)) / 5) * 5 + 180) % 360 - 180
            postes.append({"monstre": m, "x": u - C + .5, "y": int(y), "z": w - C + .5, "yaw": int(yaw)})
            return
        raise SystemExit(f"Pas de place pour {m} près de {x}, {z}")

    def coffre(contenu, x, z, y0, loin=11, tolere=1):
        choix = []
        for a in range(-loin, loin + 1):
            for b in range(-loin, loin + 1):
                u, w = int(x + C) + a, int(z + C) + b
                y = niveau(u, w, y0, tolere)
                if y is None or V[y, w, u] and noms[V[y, w, u]].split("[")[0] != "light" or S[y + 1, w, u] or any(np.hypot(u - i, w - j) < 2 and abs(y - v) < 4 for i, j, v, e in pris):
                    continue
                for sens, dx, dz in SENS:
                    if S[y, w - dz, u - dx] and niveau(u + dx, w + dz, y, 0) and niveau(u + 2 * dx, w + 2 * dz, y, 1):
                        choix.append((a * a + b * b, u, y, w, sens))
        if not choix:
            raise SystemExit(f"Pas de mur pour un coffre près de {x}, {z}")
        _, u, y, w, sens = min(choix)
        pris.append((u, w, y, 0))
        coffres.append({"x": u - C, "y": int(y), "z": w - C, "sens": sens, "contenu": contenu})

    N = LIEUX["nids"]; G, L, K = "griffaile", "lezardent", "chapardoeuf"
    ax, ay, az, R = LIEUX["arene"]
    # --- le couple, devant ses œufs
    poste("ptereine", ax - 7, az - 10, (ax, az + 20), ay + 1, 2, 5, 9); poste("pteroi", ax + 7, az - 10, (ax, az + 20), ay + 1, 2, 5, 9)
    # --- chaque nid a ses gardiens, tout contre les œufs
    for n in N[:-1]:
        k = 4 if n["nom"] == "La pouponnière" else 2
        for i in range(k):
            t = i * 2 * np.pi / k + .8; poste(G, n["x"] + 2.6 * np.cos(t), n["z"] + 2.6 * np.sin(t), (n["x"], n["z"]), n["y"], 1, 4, 3, 7, 1)
    # --- la jungle : le camp des voleurs, puis les lézards autour du squelette et au pied de l'arbre
    s = SOL + 1
    for x, z in ((24, 30), (34, 42), (40, 36), (44, 32), (32, 27)): poste(K, x, z, (0, 66), s, 0, 3, 5, 9, 3)
    for x, z in ((0, -14), (5, -30), (-10, -30), (-18, 30), (-22, 34)): poste(L, x, z, (0, 40), s, 1, 3, 4, 9, 3)
    # --- le long des rampes
    for k, (y0, y1), hs in (("A", (SOL, CIME["A"][2]), ((70, L), (74, L), (88, L), (92, L), (106, L), (110, L), (125, K))), ("B", (121, CIME["B"][2]), ((130, L), (134, L), (146, K), (150, L), (163, L), (168, L), (171, K)))):
        for y, m in hs:
            t = {"A": np.pi / 2, "B": np.pi}[k] + 2 * np.pi * (y - y0) / PAS; x, z = (float(v) for v in centre(k, y)); q = float(rayon(k, y)) + 2.3; u = t - .5
            poste(m, x + q * np.cos(t), z + q * np.sin(t), (x + q * np.cos(u), z + q * np.sin(u)), y + 1, 0, 3, 3, 4, 2)
    # --- les voleurs à l'assaut de la pouponnière, et deux sur le pont
    x, z = CIME["A"][0], CIME["A"][1]; bx, bz = (float(v) for v in centre("B", 121))
    for q in (18, 24): poste(K, x + q, z - q * .1, (x, z), None, 0, 3, 3, 9)
    for f in (.5, .72): poste(K, x + 44 + (bx - x - 58) * f, z + (bz - z) * f, (x, z), None, 0, 3, 3, 9)
    # --- les coffres
    coffre("camp", 28, 44, s, 9, 3); coffre("camp", 46, 28, s, 9, 3); coffre("os", -10, -22, s, 9, 3)
    for n in N[:-1]:
        c = "couvee" if n["nom"] == "La pouponnière" else "nid"
        coffre(c, n["x"], n["z"], n["y"], 9, 1)
        if c == "couvee": coffre(c, n["x"] + 4, n["z"] + 4, n["y"], 12, 2)
    for k in (-.05, -3.1, 2.2): coffre("couple", ax + (R - 2) * np.cos(k), az + (R - 2) * np.sin(k), ay + 1, 6)

    fiche["devise"] = "Ne touchez pas aux œufs"
    fiche["chef"] = {"monstre": "ptereine", "nom": "Ptéroi et Ptéreine", "reveil": "Vous êtes trop près des œufs", "victoire": "Le nid est à toi. Les œufs aussi",
                     "zone": {"x": ax + .5, "y": ay + 1, "z": az + .5, "rayon": R - 2}}
    lieux = [("Le camp des voleurs", (36, 34, SOL, 16)), ("Le squelette", (4, -14, SOL, 16))] + [(n["nom"], (n["x"], n["z"], n["y"] - 1, n["r"])) for n in N]
    fiche["tentes"] = [{"nom": n, "x": int(q[0]), "y": int(q[2]) + 1, "z": int(q[1]), "rayon": q[3]} for n, q in lieux]
    fiche["postes"], fiche["coffres"] = postes, coffres
    t = json.dumps({k: v for k, v in fiche.items() if k not in ("tentes", "postes", "coffres")}, ensure_ascii=False, indent=2)[:-2]
    ligne = lambda k: f'  "{k}": [\n' + ",\n".join("    " + json.dumps(e, ensure_ascii=False) for e in fiche[k]) + "\n  ]"
    (ICI / "ile.json").write_text(t + ",\n" + ",\n".join(ligne(k) for k in ("tentes", "postes", "coffres")) + "\n}\n", "utf8")
    compte = {}
    for p in postes:
        compte[p["monstre"]] = compte.get(p["monstre"], 0) + 1
    print(compte, len(postes), "monstres,", len(coffres), "coffres")
    print("œufs à ramasser :", len(LIEUX["oeufs"]), "; hors d'atteinte :", [o for o in LIEUX["oeufs"] if not any(abs(y - o[1]) < 2 for a in (-1, 0, 1) for b in (-1, 0, 1) for y in etages.get((o[0] + C + a, o[2] + C + b), ()))])
    prof = parcours(vu, d)
    for n, q in lieux:
        print(f"  {n} :", min((prof[(q[0] + C + a, q[1] + C + b, y)] for a in range(-6, 7) for b in range(-6, 7) for y in etages.get((q[0] + C + a, q[1] + C + b), ()) if abs(y - q[2] - 1) < 3), default="PAS ACCESSIBLE"), "pas depuis le départ")


def parcours(vu, d):
    prof, q = {d: 0}, deque([d])
    while q:
        x, z, y = c = q.popleft()
        for _, a, b in SENS:
            for v in (y + 1, y, y - 1, y - 2, y - 3):
                n = (x + a, z + b, v)
                if n in vu:
                    if n not in prof:
                        prof[n] = prof[c] + 1; q.append(n)
                    break
    return prof


if __name__ == "__main__":
    main()
