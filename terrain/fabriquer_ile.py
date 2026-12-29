"""Couveciel : deux palmiers préhistoriques géants, leurs nids, et le grand nid du couple au sommet du second.

    python fabriquer_ile.py [--graine 7] [--sans-monde]
"""
import argparse
import json

import numpy as np
from scipy import ndimage as ni

from chantier import C, ICI, N, NY, Chantier, bruit, le_long, pas

SOL = 60                                    # niveau de la jungle
DEPART = (0, 70)
PIED = {"A": (-36, 8), "B": (40, -8)}
CIME = {"A": (-66, -20, 134), "B": (66, -46, 180)}
PAS = 26                                    # un tour de rampe : 26 blocs de haut
LARG = 5
LUM = "ochre_froglight[axis=y]"
ECORCE = ["stripped_jungle_wood[axis=y]", "jungle_wood[axis=y]", "stripped_jungle_wood[axis=y]", "packed_mud", "stripped_oak_wood[axis=y]"]
PALME = ["lime_wool", "moss_block", "moss_block", "green_wool"]
FEUIL = "jungle_leaves[distance=1,persistent=true,waterlogged=false]"
FEUIL2 = "azalea_leaves[distance=1,persistent=true,waterlogged=false]"
NERVE = "bamboo_block[axis=y]"
PAILLE = ["hay_block[axis=y]", "stripped_oak_wood[axis=x]", "packed_mud", "hay_block[axis=x]", "stripped_spruce_wood[axis=z]"]
COQUE = ["bone_block[axis=y]", "smooth_quartz", "calcite", "white_terracotta"]
nids, oeufs, camps = [], [], []             # remplis pendant le chantier, lus par placer.py


def centre(k, y):
    """L'axe du tronc, qui se penche de plus en plus en montant."""
    (a, b), (c, d, h) = PIED[k], CIME[k]
    t = np.clip((np.asarray(y, float) - SOL) / (h - SOL), 0, 1); f = t ** 1.5
    return a + (c - a) * f, b + (d - b) * f


def rayon(k, y):
    h = CIME[k][2]; t = np.clip((np.asarray(y, float) - SOL) / (h - SOL), 0, 1)
    return 8.2 - 2.0 * t + 6 * np.clip(1 - (np.asarray(y, float) - SOL) / 9, 0, 1) ** 2


def jungle(ch, g):
    """L'île du bas : ronde, bosselée, avec un dessous rocheux."""
    X, Z = np.meshgrid(np.arange(N) - C, np.arange(N) - C)
    b1, b2 = bruit((N, N), 26, g), bruit((N, N), 9, g + 1)
    d = np.hypot(X / 92, (Z - 8) / 84) + .07 * b1 + .02 * b2
    m = d < 1
    haut = np.where(m, SOL + np.round(1.2 * b1 * pas((1 - d) * 5) - 2 * pas((d - .85) / .15)), 0).astype(int)
    plat = pas((np.minimum(np.hypot(X - PIED["A"][0], Z - PIED["A"][1]), np.hypot(X - PIED["B"][0], Z - PIED["B"][1])) - 18) / 8) * pas((np.hypot(X, Z - 66) - 9) / 7)
    haut = np.where(m, np.round(SOL + (haut - SOL) * plat), 0).astype(int)
    prof = np.where(m, 6 + 34 * np.clip(1 - d, 0, 1) ** .7 * (1 + .35 * b2) + 5 * np.maximum(b2, 0), 0)
    Y = np.arange(NY)[:, None, None]
    plein = m & (Y <= haut) & (Y > haut - prof)
    y, z, x = np.nonzero(plein); p = haut[z, x] - y
    q = np.empty(len(y), np.uint16)
    for (lo, hi), blocs in {(0, 1): ["moss_block", "moss_block", "grass_block[snowy=false]", "moss_block", "grass_block[snowy=false]", "podzol[snowy=false]"], (1, 4): ["dirt", "rooted_dirt"], (4, 14): ["granite", "stone", "dripstone_block", "terracotta"], (14, 99): ["stone", "andesite", "tuff"]}.items():
        k = (p >= lo) & (p < hi); q[k] = ch.melange(y[k], z[k], x[k], blocs, 9, .25)
    ch.V[y, z, x] = q
    # le sentier, du départ au pied du premier palmier, avec un détour vers le camp
    for P in ([(0, 76, 0), (-2, 52, 0), (-18, 36, 0), (-34, 26, 0)], [(-2, 50, 0), (16, 40, 0), (30, 30, 0)]):
        D, _, _ = le_long(X, Z, P); k = m & (D < 2.4 + .8 * b2)
        zi, xi = np.nonzero(k); ch.V[haut[zi, xi], zi, xi] = ch.melange(haut[zi, xi], zi, xi, ["dirt_path", "coarse_dirt", "packed_mud", "dirt_path"], 4)
    return m, haut, d


def disque(ch, x, y, z, r, bloc, vide=False):
    S, Y, Z, X = ch.zone(x - r, x + r, y, y, z - r, z + r); ch.met(S, np.hypot(X - x, Z - z) <= r, bloc, Y, Z, X, vide)


def tronc(ch, k, y0, y1, rampe):
    """Le tronc, en anneaux, et la rampe d'écorce qui tourne autour entre deux hauteurs. Rend l'angle de la rampe selon la hauteur."""
    th0 = {"A": np.pi / 2, "B": np.pi}[k]
    X, Z = np.meshgrid(np.arange(N) - C, np.arange(N) - C)
    for y in range(y0 - 8, y1 + 1):
        cx, cz = (float(v) for v in centre(k, y)); r = float(rayon(k, y))
        d = np.hypot(X - cx, Z - cz); dep = (y % 5 == 0) * .9
        k1 = d < r + dep; zi, xi = np.nonzero(k1)
        ch.V[y, zi, xi] = ch.b("stripped_spruce_wood[axis=y]") if y % 5 == 0 else ch.melange(np.full(len(zi), y * 3), zi, xi, [["jungle_wood[axis=y]", "stripped_spruce_wood[axis=y]"], ["stripped_jungle_wood[axis=y]"] * 4 + ["packed_mud"], ["stripped_jungle_wood[axis=y]"] * 5 + ["stripped_oak_wood[axis=y]"], ["stripped_oak_wood[axis=y]", "stripped_jungle_wood[axis=y]"]][y % 5 - 1], 5, .35)
    a, b = rampe
    for y in range(a - 2, b + 1):
        cx, cz = (float(v) for v in centre(k, y)); r = float(rayon(k, y))
        d, t = np.hypot(X - cx, Z - cz), np.arctan2(Z - cz, X - cx)
        s = ((t - th0) / (2 * np.pi) + .5 * 0) % 1
        n = np.round((y - a - PAS * s) / PAS); q = a + PAS * (s + n) - y                  # écart entre la rampe et cette couche
        bande = (d >= r - .5) & (d < r + LARG) & (y - q * 0 >= a - 2)
        for lo, hi, blocs in ((-.5, .5, ["stripped_jungle_wood[axis=x]", "jungle_planks", "stripped_jungle_wood[axis=z]"]), (.5, 1.5, ["jungle_wood[axis=x]", "stripped_spruce_wood[axis=x]"])):
            c = bande & (q >= lo) & (q < hi) & (a + PAS * (s + n) <= b + .5) & (a + PAS * (s + n) >= a - .5)
            zi, xi = np.nonzero(c & ((ch.V[y] == 0) | (d >= r + 1)) & (d >= r)) if lo < 0 else np.nonzero(c & (ch.V[y] == 0) & (d < r + LARG - 1))
            ch.V[y, zi, xi] = ch.melange(np.full(len(zi), y), zi, xi, blocs, 3, .3)
        # le garde-corps, un bloc de feuilles et de racines au bord
        c = (d >= r + LARG - 1) & (d < r + LARG + .25) & (q >= -1.5) & (q < -.5) & (a + PAS * (s + n) <= b - 1) & (a + PAS * (s + n) >= a + 2)
        zi, xi = np.nonzero(c & (ch.V[y] == 0)); ch.V[y, zi, xi] = ch.melange(np.full(len(zi), y), zi, xi, [FEUIL, FEUIL2, FEUIL], 3, .4)
    # des lueurs dans l'écorce, à hauteur d'yeux le long de la rampe
    for y in np.arange(a + 1, b, 3.0):
        an = th0 + 2 * np.pi * (y - a) / PAS; cx, cz = centre(k, y); r = rayon(k, y + 3)
        ch.un(round(cx + (r - .2) * np.cos(an)), round(y + 3), round(cz + (r - .2) * np.sin(an)), LUM)
    return lambda y: th0 + 2 * np.pi * (y - a) / PAS


def degager(ch, k, a, b):
    """Rouvre le passage au-dessus des vingt derniers blocs de la rampe, à travers le fond de la cime."""
    th0 = {"A": np.pi / 2, "B": np.pi}[k]; X, Z = np.meshgrid(np.arange(N) - C, np.arange(N) - C)
    for y in range(b - 22, b + 1):
        cx, cz = (float(v) for v in centre(k, y)); r = float(rayon(k, y)); d = np.hypot(X - cx, Z - cz); s = ((np.arctan2(Z - cz, X - cx) - th0) / (2 * np.pi)) % 1
        bande = (d >= r) & (d < r + LARG)
        for tour in range(0, 5):
            h = a + PAS * (s + tour); q = h - y; ok = bande & (h <= b + .5) & (h > b - 24)
            ch.V[y][ok & (q < -.5) & (q >= -5.5)] = 0
            ch.V[y][ok & (q >= -.5) & (q < .5)] = ch.b("stripped_jungle_wood[axis=x]")


def oeuf(ch, x, y, z, r, graine=0):
    """Un gros œuf décoratif, moucheté, posé sur y."""
    h = r * 1.35; S, Y, Z, X = ch.zone(x - r - 1, x + r + 1, y, y + 2 * h + 1, z - r - 1, z + r + 1)
    v = (Y - y + .5 - h) / h; e = np.hypot(X - x, Z - z) / (r * (1 - .22 * np.clip(v, 0, 1)))
    k = e ** 2 + v ** 2 <= 1.02
    ch.V[S][k] = ch.melange(Y[k], Z[k], X[k], COQUE, 5, .2)
    rr = np.random.default_rng(int(x * 31 + z * 17 + y) & 0xFFFF); t = k & (rr.random(k.shape) < .13); ch.V[S][t] = ch.b(["brown_terracotta", "cyan_terracotta", "orange_terracotta"][graine % 3])


def nid(ch, x, y, z, r, nom, gros=2, petits=2, bord=2, rampe=None, graine=0):
    """Une coupe de branches et de paille : y est le niveau où l'on marche moins un. Les petits œufs se ramassent."""
    x, y, z = round(x), round(y), round(z)
    S, Y, Z, X = ch.zone(x - r - 3, x + r + 3, y - 4, y + bord, z - r - 3, z + r + 3)
    d = np.hypot(X - x, Z - z) + .5 * np.sin(np.arctan2(Z - z, X - x) * 9)
    fond = (Y <= y) & (d < r + (Y - y) * 1.3 + .5) & ((ch.V[S] == 0) | (Y == y))
    ch.V[S][fond] = ch.melange(Y[fond], Z[fond], X[fond], PAILLE, 3)
    mur = (Y > y) & (d >= r - .8) & (d < r + 1 + .3 * (Y - y)) & (ch.V[S] == 0)
    if rampe is not None: mur &= np.abs((np.arctan2(Z - z, X - x) - rampe + np.pi) % (2 * np.pi) - np.pi) > (3.4 / r)
    ch.V[S][mur] = ch.melange(Y[mur], Z[mur], X[mur], ["stripped_spruce_wood[axis=x]", "hay_block[axis=x]", "stripped_oak_wood[axis=z]", "mangrove_roots[waterlogged=false]"], 2, .5)
    base = (rampe if rampe is not None else 0) + np.pi
    for i in range(gros):
        t = base + (i - (gros - 1) / 2) * 1.4; q = r - 3
        oeuf(ch, x + q * np.cos(t), y + 1, z + q * np.sin(t), 1.6 if i % 2 else 2, graine + i)
    for i in range(petits):
        t = base + (i - (petits - 1) / 2) * 1.5 + .5; q = max(1.2, r * .28); oeufs.append((round(x + q * np.cos(t)), y + 1, round(z + q * np.sin(t))))
    ch.un(x, y, z, LUM)
    nids.append(dict(nom=nom, x=x, y=y + 1, z=z, r=r))


def corniche(ch, k, y, ang, r, nom, **o):
    """Un nid accroché au tronc, au niveau de la rampe, porté par une console d'écorce."""
    cx, cz = (float(v) for v in centre(k, y)); R = float(rayon(k, y)); t = ang(y); q = R + LARG + r - 1.5
    x, z = cx + q * np.cos(t), cz + q * np.sin(t)
    for j in range(1, 12):                                                       # la console, plus étroite en descendant
        S, Y, Z, X = ch.zone(x - r - 1, x + r + 1, y - j, y - j, z - r - 1, z + r + 1); f = 1 - j / 13
        xx, zz = cx + (R + (q - R) * f) * np.cos(t), cz + (R + (q - R) * f) * np.sin(t); e = np.hypot(X - xx, Z - zz) < r * f
        ch.met(S, e & (np.hypot(X - cx, Z - cz) > R), ["jungle_wood[axis=y]", "stripped_jungle_wood[axis=y]", "packed_mud"], Y, Z, X, True)
    nid(ch, x, y, z, r, nom, rampe=(t + np.pi), **o)


def palme(ch, x, y, z, t, L, larg, monte=7, tombe=16, brut=False):
    """Une palme géante : nervure claire, folioles dentées, qui monte un peu puis retombe. Rend son axe."""
    axe = []
    for s in np.arange(0, L, .25):
        u = s / L; axe.append((x + s * np.cos(t), y + monte * np.sin(np.pi * min(1, u * 1.15) * .62) - tombe * u ** 2.4, z + s * np.sin(t), s))
    nx, nz = -np.sin(t), np.cos(t)
    for px, py, pz, s in axe:
        u = s / L; w = larg * np.clip(1.15 * np.sin(np.pi * np.clip(u * .86 + .12, 0, 1)) ** .7, 0, 1)
        dent = .55 if int(s) % 4 == 3 and u > .15 else 1.
        for e in np.arange(-w * dent, w * dent + .1, .5):
            a, b, h = round(px + e * nx), round(pz + e * nz), round(py - (abs(e) / larg) ** 2 * 2.2)
            bl = NERVE if abs(e) < .8 else FEUIL if abs(e) > w * .8 else PALME[(int(s * 1.0 + abs(e) * .8) // 2) % 2 + (2 if abs(e) > w * .5 else 0)]
            if ch.V[h, b + C, a + C] == 0: ch.un(a, h, b, bl)
            if abs(e) < 2 and s < L * .8: ch.un(a, h - 1, b, "jungle_wood[axis=x]", True)
    return axe


def cime(ch, k, R, angles, L, larg, evite=(), **o):
    cx, cz, y = CIME[k]; cx, cz = (round(float(v)) for v in centre(k, y))
    for j in range(0, 12):                                                       # le cœur, qui s'évase
        disque(ch, cx, y - j, cz, R * (1 - (j / 14) ** 1.4) if j else R, ["jungle_wood[axis=y]", "stripped_jungle_wood[axis=y]", "moss_block"] if j else ["stripped_oak_wood[axis=x]", "hay_block[axis=x]", "packed_mud", "stripped_oak_wood[axis=z]"])
    A = [palme(ch, cx + (R - 2) * np.cos(t), y, cz + (R - 2) * np.sin(t), t, L * (1 if i % 2 else .9), larg, **o) for i, t in enumerate(angles)]
    for i, t in enumerate(angles):                                               # un second rang, plus bas et pendant
        a = t + np.pi / len(angles); palme(ch, cx + (R - 4) * np.cos(a), y - 5, cz + (R - 4) * np.sin(a), a, L * .8, larg - 1.5, monte=2, tombe=26)
    return cx, cz, y, A


def pont(ch, a, b):
    """Un pont de lianes : planches, cordes de feuillage, léger creux au milieu."""
    a, b = np.array(a, float), np.array(b, float); L = np.hypot(*(b - a)[[0, 2]]); n = np.array([-(b - a)[2], 0, (b - a)[0]]) / L
    for s in np.arange(0, L + .1, .25):
        u = s / L; p = a + (b - a) * u; p[1] -= 5 * np.sin(np.pi * u)
        for e in np.arange(-3, 3.1, .5):
            x, y, z = np.round(p + e * n).astype(int); bord = abs(e) >= 3
            ch.un(x, y, z, "jungle_wood[axis=x]" if bord else ["jungle_planks", "bamboo_planks", "stripped_jungle_wood[axis=x]"][int(s) % 3])
            if bord: ch.un(x, y + 1, z, FEUIL if int(s) % 5 else NERVE)
            elif ch.lit(x, y + 1, z) not in ("air",): [ch.un(x, y + h, z, "air") for h in (1, 2, 3)]
        if int(s * 4) % 36 == 0: x, y, z = np.round(p + 3 * n).astype(int); ch.un(x, y + 2, z, LUM)


def fougere(ch, x, y, z, r, h):
    """Fougère arborescente : un petit tronc et une couronne."""
    for j in range(h): ch.un(x, y + j, z, "jungle_log[axis=y]")
    for i in range(8):
        t = i * np.pi / 4 + .2
        for s in np.arange(0, r, .5): ch.un(round(x + s * np.cos(t)), round(y + h + 1.2 * np.sin(np.pi * s / r) - 2.2 * (s / r) ** 2), round(z + s * np.sin(t)), FEUIL2 if s > r * .6 else FEUIL, True)
    ch.un(x, y + h, z, FEUIL)


def squelette(ch, haut):
    """Le squelette d'un très grand reptile, couché dans la mousse entre les deux arbres."""
    os_ = "bone_block[axis=y]"; sy = lambda x, z: int(haut[int(round(z)) + C, int(round(x)) + C]) + 1
    for i in range(34):                                                          # la colonne
        x, z = 6 - 17 + i, -22 - 5 * np.sin(i / 11); y = SOL + 7 - round(abs(i - 14) ** 1.5 / 14)
        for q in (0, 1): ch.un(round(x), max(y + q, sy(x, z)), round(z), os_)
        if 5 < i < 25 and i % 3 == 0:
            for c in (-1, 1):
                for a in np.linspace(0, 2.3, 26): ch.un(round(x), max(sy(x, z) - 1, round(y - 7 * (1 - np.cos(a)) / 1.7)), round(z + c * 5.5 * np.sin(a)), os_)
    for dx in range(-7, 0):
        for dz in range(-2, 3):
            for dy in range(0, 5):
                if (dx < -4 and dy > 2) or (abs(dz) == 2 and dy == 4): continue
                creux = dy == 3 and dx in (-3, -2) and abs(dz) == 2 or dy == 1 and dx < -1
                if not creux: ch.un(-12 + dx, SOL + 1 + dy, -22 + dz, os_)


def camp(ch, haut, r):
    """Le camp des voleurs d'œufs : tentes de peau, marmite, hottes, treuil et œufs volés."""
    cx, cz = 34, 34; sy = lambda x, z: int(haut[z + C, x + C]) + 1
    for (a, b), c in (((28, 44), "orange_wool"), ((44, 40), "brown_wool"), ((46, 26), "orange_wool")):
        y = sy(a, b)
        for j in range(6):
            for dz in range(-3, 4):
                for s in (-1, 1): ch.un(a + s * (5 - j), y + j - (j > 0) * 0, b + dz, c if (dz + j) % 4 else "white_wool")
        for dz in (-4, 4): [ch.un(a, y + j, b + dz, "stripped_spruce_log[axis=y]") for j in range(7)]
        ch.un(a, y + 4, b, "lantern[hanging=true,waterlogged=false]"); ch.un(a, y + 5, b, c)
        for dx in (-3, 3): ch.un(a + dx, y, b + 2, "hay_block[axis=x]")
        camps.append((a, y, b))
    y = sy(cx, cz)
    for dx, dz in ((0, 0), (1, 0), (0, 1), (1, 1)): ch.un(cx + dx, y, cz + dz, "campfire[facing=north,lit=true,signal_fire=false,waterlogged=false]")
    for dx, dz in ((-1, -1), (2, 2), (-1, 2), (2, -1)): [ch.un(cx + dx, y + j, cz + dz, "spruce_fence[east=false,north=false,south=false,waterlogged=false,west=false]") for j in range(3)]
    for q, (a, b) in enumerate(((37, 45), (26, 28), (40, 32), (51, 33))):
        for i in range(3): ch.un(a + i % 2, sy(a, b) + i // 2, b, "barrel[facing=up,open=false]")
    oeuf(ch, 39, sy(39, 27), 27, 1.8, 1); oeuf(ch, 23, sy(23, 36), 36, 1.6, 2)
    # l'échelle cassée au pied du second palmier : par là, on ne monte plus
    a, b = PIED["B"]
    for j in range(16): ch.un(a, SOL + 1 + j, b + 13, "jungle_planks" if j % 3 == 0 else "stripped_spruce_log[axis=y]" if j < 11 else "air")


def grand_nid(ch, r):
    """L'arène : le nid du couple. Un sol clair de paille tressée, un bord haut, quatre œufs géants et des plumes de lumière."""
    x, y, z = round(float(centre("B", CIME["B"][2])[0])), CIME["B"][2], round(float(centre("B", CIME["B"][2])[1])); R = 27
    S, Y, Z, X = ch.zone(x - R - 6, x + R + 6, y - 9, y + 12, z - R - 6, z + R + 6)
    d, t = np.hypot(X - x, Z - z), np.arctan2(Z - z, X - x); on = .8 * np.sin(t * 14) + .5 * np.sin(t * 23 + 1)
    coupe = (Y <= y) & (d < R + 1 - np.maximum(0, y - Y - 1) ** 1.35 * 1.1 + on * .5)
    ch.V[S][coupe] = ch.melange(Y[coupe], Z[coupe], X[coupe], PAILLE + ["jungle_wood[axis=x]"], 3)
    ch.V[S][(Y > y) & (d < R + 5)] = 0
    f = (Y == y) & (d < R)
    ch.V[S][f] = ch.melange(Y[f], Z[f], X[f], ["hay_block[axis=x]", "stripped_oak_wood[axis=x]", "stripped_birch_wood[axis=z]", "hay_block[axis=z]"], 4, .35)
    for q in (7, 14, 21): ch.V[S][f & (np.abs(d - q) < .6)] = ch.b("stripped_jungle_wood[axis=x]")
    for q in range(24): a = q * np.pi / 12; [ch.un(round(x + e * np.cos(a)), y, round(z + e * np.sin(a)), LUM) for e in ((10.5, 24.5) if q % 2 else (17.5,))]
    h = 5 + 2 * np.sin(t * 7) + on
    b = (Y > y) & (Y <= y + h) & (d >= R - .5) & (d < R + 3.5 + on * .4)
    ch.V[S][b] = ch.melange(Y[b], Z[b], X[b], ["stripped_spruce_wood[axis=x]", "stripped_oak_wood[axis=z]", "mangrove_roots[waterlogged=false]", "hay_block[axis=x]", "stripped_jungle_wood[axis=y]"], 2, .5)
    for a in (-2.4, -1.75, -1.1, -.45): oeuf(ch, x + (R - 4.5) * np.cos(a), y + 1, z + (R - 4.5) * np.sin(a), 3.2, int(a * 7) % 3)
    nids.append(dict(nom="Le grand nid", x=x, y=y + 1, z=z, r=R))
    return x, y, z, R


# ============================================================ la lumière (reprise de Clignombre et de Termitaille)
LUEURS = {"lantern": 15, "ochre_froglight": 15, "campfire": 15}
AJOURES = ("air", "light", "lantern", "leaves", "campfire", "fence", "roots", "short_grass", "fern", "carpet")


def clarte(ch, S):
    base = [n.split("[")[0] for n in ch.noms]
    passe = np.array([any(k in b for k in AJOURES) and "froglight" not in b for b in base])[ch.V[S]]
    L = np.array([int(n.split("level=")[1].split(",")[0].rstrip("]")) if b == "light" else LUEURS.get(b, 0) for n, b in zip(ch.noms, base)], np.int8)[ch.V[S]]
    for _ in range(14):
        v = np.zeros_like(L)
        for axe in range(3):
            a, b = [slice(None)] * 3, [slice(None)] * 3
            a[axe], b[axe] = slice(1, None), slice(None, -1); a, b = tuple(a), tuple(b)
            np.maximum(v[a], L[b], out=v[a]); np.maximum(v[b], L[a], out=v[b])
        v -= 1; v[~passe] = 0; np.maximum(L, v, out=L)
    return L, passe


def eclaircir(ch):
    """Sous les palmes et le long du tronc : de la lumière invisible, on doit bien voir partout où l'on marche (règle du créateur)."""
    V, lum = ch.V, ch.b("light[level=15,waterlogged=false]")
    L, passe = clarte(ch, (slice(None),) * 3); libre = V == 0; ciel = np.logical_and.accumulate(libre[::-1], 0)[::-1]
    debout = libre.copy(); debout[1:] &= ~libre[:-1]; debout[0] = False; debout[:-1] &= libre[1:]
    y, z, x = np.nonzero(debout & ~ciel & (L < 11) & (np.arange(NY)[:, None, None] > SOL - 6)); pris = np.zeros(V.shape, bool); n = 0
    for k in ch.r.permutation(len(y)):
        a, b, c = y[k], z[k], x[k]
        if pris[a, b, c]: continue
        h = a + 1 if V[a + 1, b, c] == 0 else a
        V[h, b, c] = lum; n += 1; pris[max(0, a - 4):a + 5, max(0, b - 4):b + 5, max(0, c - 4):c + 5] = True
    print("lumières invisibles :", n)


def fabriquer(g):
    ch = Chantier(g + 100); r = np.random.default_rng(g)
    for l in (nids, oeufs, camps): l.clear()
    m, haut, d = jungle(ch, g)
    angA = tronc(ch, "A", SOL, CIME["A"][2] - 2, (SOL, CIME["A"][2]))
    yb = 121; angB = tronc(ch, "B", SOL, CIME["B"][2] - 2, (yb, CIME["B"][2]))
    # la cime du premier palmier : une grande pouponnière
    fin = angA(CIME["A"][2])
    bx, bz = (float(v) for v in centre("B", yb)); ax, az = (float(v) for v in centre("A", CIME["A"][2])); vers = np.arctan2(bz - az, bx - ax)
    ouv = [vers + i * 2 * np.pi / 7 for i in range(7)]
    cx, cz, cy, A = cime(ch, "A", 15, ouv, 38, 6.5)
    nid(ch, cx + 5 * np.cos(vers + 2.6), cy + 1, cz + 5 * np.sin(vers + 2.6), 7, "La pouponnière", 3, 3, 2, rampe=vers + .3)
    degager(ch, "A", SOL, cy)
    # la palme qui mène au pont, puis le pont jusqu'à la rampe du second palmier
    P = A[0]; k = min(range(len(P)), key=lambda i: abs(P[i][3] - 30)); a = P[k][:3]
    Rb = float(rayon("B", yb)); tb = angB(yb); arr = (bx + (Rb + 2.5) * np.cos(tb), yb, bz + (Rb + 2.5) * np.sin(tb))
    pont(ch, a, arr); disque(ch, round(arr[0]), yb, round(arr[2]), 4, ["jungle_planks", "stripped_jungle_wood[axis=x]"]); 
    # les nids accrochés aux troncs
    for y, n in ((79, "Le premier nid"), (98, "Le nid du milieu"), (115, "Le nid haut")): corniche(ch, "A", y, angA, 7, n, gros=2, petits=2, graine=y)
    for y, n in ((136, "Le nid du vent"), (155, "Le dernier nid")): corniche(ch, "B", y, angB, 7, n, gros=2, petits=2, graine=y)
    # la cime du second : l'arène
    t0 = angB(CIME["B"][2]); cime(ch, "B", 17, [t0 + .5 + i * 2 * np.pi / 9 for i in range(9)], 48, 6, monte=3, tombe=24)
    arene = grand_nid(ch, r)
    degager(ch, "B", yb, CIME["B"][2])
    camp(ch, haut, r); squelette(ch, haut)
    # la végétation du bas
    zi, xi = np.nonzero(m & (d < .93)); X, Z = xi - C, zi - C
    loin = np.minimum(np.hypot(X - PIED["A"][0], Z - PIED["A"][1]), np.hypot(X - PIED["B"][0], Z - PIED["B"][1])) > 17
    libre = loin & (np.hypot(X, Z - 66) > 9) & (np.hypot(X - 36, Z - 34) > 20) & (np.hypot(X - 4, (Z + 24) * 1.4) > 22)
    o = np.nonzero(libre)[0]; poses = []
    for k in r.permutation(o):
        x, z = X[k], Z[k]; y = haut[zi[k], xi[k]] + 1
        if len(poses) >= 46: break
        if any(np.hypot(x - a, z - b) < 9 for a, b in poses) or ch.lit(x, y - 1, z) in ("dirt_path", "coarse_dirt", "packed_mud", "air") or ch.lit(x, y, z) != "air": continue
        poses.append((x, z)); fougere(ch, x, y, z, r.uniform(4, 6.5), int(r.integers(3, 8)))
    for k in r.permutation(len(X))[:2600]:
        x, z = X[k], Z[k]; y = haut[zi[k], xi[k]] + 1
        if ch.lit(x, y - 1, z) in ("moss_block", "grass_block", "podzol"): ch.un(x, y, z, "fern" if r.random() < .55 else "short_grass", True)
    eclaircir(ch)
    return ch, haut, arene


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--graine", type=int, default=7); p.add_argument("--sans-monde", action="store_true")
    a = p.parse_args()
    ch, haut, arene = fabriquer(a.graine)
    np.savez_compressed(ICI.parent / "terrain-couveciel.npz", volume=ch.V, noms=np.array(ch.noms), haut=haut, coin=np.array([-C, 0, -C]))
    y0 = int(haut[DEPART[1] + C, DEPART[0] + C]) + 1
    lieux = dict(depart=(DEPART[0], y0, DEPART[1]), nids=nids, oeufs=[tuple(int(v) for v in o) for o in oeufs], camps=[tuple(int(v) for v in o) for o in camps], arene=[int(v) for v in arene])
    (ICI / "terrain/lieux.json").write_text(json.dumps(lieux, ensure_ascii=False, indent=1, default=int), "utf8")
    fiche = json.loads((ICI / "ile.json").read_text("utf8")); fiche["depart"] = {"x": DEPART[0], "y": y0, "z": DEPART[1], "yaw": 180}
    (ICI / "ile.json").write_text(json.dumps(fiche, ensure_ascii=False, indent=2) + "\n", "utf8")
    print(int((ch.V > 0).sum()), "blocs")
    if not a.sans_monde:
        from monde import ecrire_monde
        ecrire_monde(ch.V, ch.noms, ICI.parent / "Portalrush-pierrame/monde", ICI / "monde", "Couveciel", (DEPART[0], y0, DEPART[1], 180), (-C, 0, -C), biome="couveciel:canopee")


if __name__ == "__main__":
    main()
