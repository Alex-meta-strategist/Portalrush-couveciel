"""Couleurs et ptérodactyle communs de Couveciel."""
import sys
from pathlib import Path
from dessiner_monstres import Monstre, dessin, doux, elan, arret, droit, sin, cos
SORTIE = Path(sys.argv[1] if len(sys.argv) > 1 else ".")
def matieres(M):
    M.matiere("coquille", [(206, 190, 158), (226, 212, 182), (242, 232, 206), (252, 247, 230)], "os")
    M.matiere("tache", [(120, 92, 66), (146, 114, 82), (170, 136, 100)], "roche")
    M.matiere("osier", [(126, 88, 46), (154, 110, 60), (182, 136, 78), (206, 162, 100)], "tissu")
    M.matiere("fougere", [(56, 104, 40), (76, 134, 50), (104, 164, 66), (140, 194, 88)], "poil")

def ptero(nom, graine, tons, k=1., crete="longue", femelle=False):
    """Un ptérodactyle à l'échelle k. tons : dos, ventre, voile, crete (4 tons chacun)."""
    M = Monstre(nom, graine=graine); matieres(M)
    M.matiere("dos", tons["dos"], "cuir"); M.matiere("ventre", tons["ventre"], "peau"); M.matiere("voile", tons["voile"], "peau"); M.matiere("crete", tons["crete"], "cuir"); M.matiere("bec", tons["bec"], "os")
    M.genre, M.baisse, M.taille = "flottant", 0, k
    n = lambda v: max(1, round(v * k)); p = lambda *a: tuple(v * k for v in a); C = p(0, 26, 0)
    def cube(g, nm, c, t, m, **o):
        if "pivot" in o: o["pivot"] = p(*o["pivot"])
        M.cube(g, nm, p(*c), tuple(n(v) for v in t), m, **o)
    M.os("root", (0, 0, 0)); M.os("body", C, "root"); M.os("neck", p(0, 28, -8), "body"); M.os("head", p(0, 33, -15), "neck"); M.os("jaw", p(0, 32, -19), "head"); M.os("queue", p(0, 26, 9), "body")
    cube("body", "poitrine", (-5, 20, -9), (10, 11, 10), "ventre", dessus=("dos", n(6)))
    cube("body", "ventre", (-4, 21, 0), (8, 9, 9), "ventre", dessus=("dos", n(5)))
    cube("body", "brechet", (-2, 18.4, -8), (4, 3, 9), "ventre")
    cube("body", "echine", (-2, 30.4, -8), (4, 2, 16), "crete")
    for i, z in enumerate((-7, -3, 1, 5)): cube("body", f"epine_{i}", (-.5, 31.6, z), (1, 3, 3), "crete", tourne=(-24, 0, 0), pivot=(0, 32, z))
    cube("queue", "queue", (-2.5, 23.4, 8), (5, 5, 6), "ventre", dessus=("dos", n(3))); cube("queue", "queue_2", (-1, 24.6, 13), (2, 2, 9), "dos")
    cube("queue", "losange", (-3, 25.2, 20), (6, 1, 6), "crete", tourne=(0, 45, 0), pivot=(0, 25.7, 23))
    M.souple("queue", p(0, 25, 23), raideur=70, amorti=7, bornes=(-24, 24))
    cube("neck", "cou", (-3, 25, -15), (6, 7, 9), "ventre", tourne=(28, 0, 0), pivot=(0, 28, -10), dessus=("dos", n(4)))
    # la tête : crâne, long bec, grands yeux, crête
    Y = [dessin([".nnn.", "nwwbn", "nwwbn", ".nnn."], {"n": ("noir", 0), "w": ("jaune_oeil", 2), "b": ("noir", 0)}, ["west"], u=n(1), v=n(1.5)), dessin([".nnn.", "nbwwn", "nbwwn", ".nnn."], {"n": ("noir", 0), "w": ("jaune_oeil", 2), "b": ("noir", 0)}, ["east"], u=n(8) - 5 - n(1), v=n(1.5))]
    M.matiere("jaune_oeil", [(214, 150, 20), (246, 190, 40), (255, 222, 90), (255, 242, 160)], "uni")
    cube("head", "crane", (-3.5, 31, -22), (7, 7, 8), "dos", dessous=("ventre", n(3)), motifs=Y)
    M.paire("head", "arcade", p(1.6, 36.8, -22.4), (n(3), n(1), n(6)), "crete", tourne=(0, 0, -14))
    cube("head", "bec_1", (-2.5, 32, -30), (5, 4, 9), "bec", dessus=("crete", n(1))); cube("head", "bec_2", (-1.5, 32, -41), (3, 3, 12), "bec"); cube("head", "bec_3", (-.5, 31.2, -46), (1, 2, 6), "bec")
    cube("jaw", "machoire", (-2, 30, -29), (4, 2, 9), "bec"); cube("jaw", "machoire_2", (-1, 30.2, -41), (2, 1, 13), "bec")
    for i, z in enumerate((-35, -32, -29)): M.paire("head", f"dent_{i}", p(.8, 30.9, z), (1, n(1.6), 1), "os")
    if crete == "longue":
        for i, (y, z, h, L) in enumerate(((36, -19, 5, 9), (38.4, -12, 4, 9), (40.4, -5, 3, 8))): cube("head", f"crete_{i}", (-1 if i < 2 else -.5, y, z), (2 if i < 2 else 1, h, L), "crete", tourne=(18, 0, 0), pivot=(0, y, z), motifs=dessin(["c." * n(L)], {"c": ("crete", 0)}, ["east", "west"], v=n(h) - 2))
    else:   # en voile, haute
        for i, (z, h, a) in enumerate(((-21, 9, 8), (-17.6, 13, -8), (-14.2, 11, -26), (-11.4, 7, -44))): cube("head", f"crete_{i}", (-.5, 36, z), (1, h, 4), "crete", tourne=(a * -1, 0, 0), pivot=(0, 36, z + 2), motifs=dessin(["bbbb" * n(1)], {"b": ("jaune_oeil", 2)}, ["east", "west"], v=1))
    for c, s in ((1, "_right"), (-1, "_left")):
        # l'aile : bras et doigt, trois voiles de plus en plus étroites
        X = lambda x, L: (x if c > 0 else -x - L)
        M.os("aile" + s, p(5 * c, 29.5, -5), "body"); M.os("avant" + s, p(20 * c, 29.5, -6), "aile" + s); M.os("pointe" + s, p(37 * c, 29.5, -5), "avant" + s)
        raie = lambda L, P: dessin(["n" * L if i == P - 1 else "".join("n" if (x + i // 2) % 7 == 0 else "." for x in range(L)) for i in range(P)], {"n": ("voile", 0)}, ["up", "down"])
        cube("aile" + s, "bras" + s, (X(4, 16), 28.3, -7.1), (16, 3, 3), "dos", gonfle=.12); cube("aile" + s, "voile_1" + s, (X(4, 16), 29, -5), (16, 1, 15), "voile", motifs=raie(n(16), n(15)))
        cube("avant" + s, "doigt" + s, (X(20, 17), 28.6, -7.1), (17, 2, 2), "dos"); cube("avant" + s, "voile_2" + s, (X(20, 17), 29.1, -5.6), (17, 1, 13), "voile", motifs=raie(n(17), n(13)))
        cube("pointe" + s, "bout" + s, (X(37, 13), 29, -6), (13, 1, 1), "dos", gonfle=.2); cube("pointe" + s, "voile_3" + s, (X(37, 8), 29.2, -5), (8, 1, 9), "voile", motifs=raie(n(8), n(9))); cube("pointe" + s, "voile_4" + s, (X(45, 5), 29.2, -5), (5, 1, 4), "voile")
        for j, dx in enumerate((-1.5, .4)): cube("avant" + s, f"griffe_{j}" + s, (20 * c + dx - .5, 27, -11), (1, 2, 5), "os", tourne=(14, 0, 0))
        M.os("patte" + s, p(2.8 * c, 21.5, 5), "body", rot=(38, 0, 0)); M.os("serre" + s, p(2.8 * c, 14, 5), "patte" + s)
        cube("patte" + s, "cuisse" + s, (2.8 * c - 1.5, 14, 3.4), (3, 9, 3), "dos"); cube("serre" + s, "tibia" + s, (2.8 * c - 1, 8, 4), (2, 7, 2), "ventre")
        for j in (-1, 0, 1): cube("serre" + s, f"ongle_{j}" + s, (2.8 * c - .5 + j * 1.5, 6.6, 1), (1, 2, 4), "os", tourne=(10, -j * 14, 0))
    if femelle:
        for i, (x, z) in enumerate(((-3.4, -7), (2.4, -4), (-2.6, 2))): cube("body", f"collier_{i}", (x, 30.8, z), (1, 1, 1), "coquille", gonfle=.3)
        cube("neck", "collerette", (-4, 26, -13), (8, 7, 2), "crete", tourne=(28, 0, 0), pivot=(0, 28, -10), gonfle=.4)
    M._au_dessus_du_sol = lambda *a: None
    return M

def ailes(a, b=None, d=None, plie=0, rabat=0):
    """a : aile levée (+) ou baissée (-) ; b, d : avant-bras et pointe ; plie : ailes repliées vers l'arrière."""
    b = a * .5 if b is None else b; d = b * .7 if d is None else d
    q = {}
    for s, c in (("_right", 1), ("_left", -1)): q.update({"aile" + s: (0, -(rabat) * c, -a * c), "avant" + s: (0, -(rabat * .4 + plie) * c, -b * c), "pointe" + s: (0, -(plie * .7) * c, -d * c)})
    return q
pat = lambda x, y=0, e=0: {**{"patte" + s: (x, 0, e * c) for s, c in (("_right", 1), ("_left", -1))}, **{"serre" + s: (y, 0, 0) for s in ("_right", "_left")}}

def animer(M, k, lent=1.):
    """Vol sur place, vol vers l'avant, attaques de bec, d'aile et de piqué."""
    def vol(d, n, pen, amp, saute):
        return lambda t: {"body@": (.5 * k * sin(t / d), saute * k * sin(t * n / d + .3), 0), "body": (pen, 0, 3 * sin(t / d)), "neck": (-pen * .5 + 3 * sin(t * n / d + .2), 0, 0), "head": (-pen * .4 - 3 * sin(t * n / d + .3), 7 * sin(t / d), 0), **ailes(8 + amp * sin(t * n / d), 4 + amp * .8 * sin(t * n / d - .16), amp * .7 * sin(t * n / d - .26)), **pat(6 + 6 * sin(t * n / d + .4), 8)}
    M.animation("idle", 3.2 * lent, vol(3.2 * lent, 4, -14, 30, 1.8), boucle=True); M.animation("walk", 1.6 * lent, vol(1.6 * lent, 2, 10, 32, 1.4), boucle=True); M.animation("run", 1.2 * lent, vol(1.2 * lent, 2, 20, 38, 1.2), boucle=True)
    b = lambda i: ailes(38 if i % 2 else -26); g = lambda y, z=0: (0, y * k, z * k)
    M._attaque("bec", 1.1, [(0, {**b(1)}), (.32, {"body@": g(4, 6), "body": (-22, 0, 0), "neck": (-34, 0, 0), "head": (14, 0, 0), "jaw": (16, 0, 0), **b(0), **pat(-16)}, arret), (.48, {"body@": g(-2, -8), "body": (18, 0, 0), "neck": (30, 0, 0), "head": (-8, 0, 0), "jaw": (0, 0, 0), **b(1)}, elan), (.62, {"body@": g(-1, -6), "body": (12, 0, 0), "neck": (22, 0, 0), "jaw": (10, 0, 0), **b(0)}), (1, {**b(1)})], .48)
    M._attaque("serres", 1.2, [(0, {**b(1)}), (.3, {"body@": g(7, 6), "body": (-34, 0, 0), "neck": (16, 0, 0), "head": (16, 0, 0), **b(0), **pat(-30, 20)}, arret), (.46, {"body@": g(2, -7), "body": (-42, 0, 0), "neck": (22, 0, 0), "head": (20, 0, 0), "jaw": (22, 0, 0), **b(1), **pat(-78, -10, 12)}, elan), (.64, {"body@": g(2, -5), "body": (-36, 0, 0), "neck": (20, 0, 0), "head": (16, 0, 0), **b(0), **pat(-60, 26, 4)}), (1, {**b(1)})], .46)
    M._attaque("rafale", 1.6, [(0, {**b(1)}), (.36, {"body@": g(6, 6), "body": (-36, 0, 0), "neck": (18, 0, 0), "head": (14, 0, 0), **ailes(64, 34, 20, rabat=-14), **pat(-20)}, arret), (.5, {"body@": g(3, -3), "body": (-20, 0, 0), "neck": (10, 0, 0), "head": (6, 0, 0), "jaw": (24, 0, 0), **ailes(-30, -24, -20, rabat=34)}, elan), (.66, {"body@": g(5, 2), "body": (-30, 0, 0), "jaw": (12, 0, 0), **ailes(50, 26, 14)}), (.8, {"body@": g(2, -1), "body": (-16, 0, 0), "jaw": (20, 0, 0), **ailes(-28, -20, -16, rabat=26)}, elan), (1, {**b(1)})], .5)
    pique = {"body": (38, 0, 0), "neck": (-14, 0, 0), "head": (-16, 0, 0), "jaw": (12, 0, 0), **ailes(20, 8, 0, plie=-34, rabat=-30), **pat(40, 20)}
    M.par_cles("pounce_prepare", .7, [(0, {}), (.35, {"body@": g(8, 4), "body": (-30, 0, 0), "neck": (-10, 0, 0), "jaw": (26, 0, 0), **ailes(56, 30), **pat(-20)}, arret), (.7, {"body@": g(12, 3), **pique}, doux)], tenir=True)
    M.par_cles("pounce_air", .5, [(0, {"body@": g(12, 3), **pique}), (.4, {"body@": g(2, -2), **pique, "body": (30, 0, 0)}), (.5, {"body@": g(0, -2), **pique, "body": (24, 0, 0)})], tenir=True)
    M.par_cles("pounce_land", .9, [(0, {"body@": g(0, -2), **pique, "body": (24, 0, 0)}), (.16, {"body@": g(-2, 0), "body": (-40, 0, 0), "neck": (24, 0, 0), "head": (18, 0, 0), **ailes(-20, -14, -10, rabat=18), **pat(-60, 0, 10)}, elan), (.45, {"body@": g(3, 2), "body": (-26, 0, 0), **ailes(48, 26), **pat(-30)}), (.9, {})])
    M.par_cles("cri", 1.8, [(0, {}), (.4, {"body@": g(3, 4), "body": (-26, 0, 0), "neck": (-8, 0, 0), **ailes(-14), **pat(-10)}, arret), (.6, {"body@": g(6, -2), "body": (-34, 0, 0), "neck": (22, 0, 0), "head": (-10, 0, 0), "jaw": (34, 0, 0), **ailes(52, 22, 10, rabat=-10)}, elan), (.9, {"body@": g(6, -2), "body": (-32, 0, 5), "neck": (24, 10, 0), "head": (-12, 0, 0), "jaw": (30, 0, 0), **ailes(40, 14, 4)}), (1.2, {"body@": g(6, -2), "body": (-34, 0, -5), "neck": (22, -10, 0), "head": (-10, 0, 0), "jaw": (34, 0, 0), **ailes(54, 22, 10)}), (1.8, {})])
    M.animation("spawn", 1.2, vol(1.2, 2, -14, 34, 1.8))
    sol = -20
    M.par_cles("death", 1.9, [(0, {}), (.25, {"body@": g(4, 4), "body": (-40, 0, 20), "neck": (-24, 0, 0), "jaw": (34, 0, 0), **ailes(60, 40)}, arret), (.8, {"body@": g(sol, 0), "body": (10, 0, -10), "neck": (20, 0, 0), "head": (6, 0, 0), **ailes(26, 20), **pat(66)}, elan), (.95, {"body@": g(sol + 1.6, 0), "body": (4, 0, 6), "neck": (24, 0, 0), **ailes(2, -4), **pat(76)}, arret), (1.2, {"body@": g(sol, 0), "body": (0, 0, 4), "neck": (30, 0, 10), "head": (4, 0, 14), "jaw": (14, 0, 0), **ailes(-12, 8, 6), **pat(80, 0, 10)}), (1.9, {"body@": g(sol, 0), "body": (0, 0, 4), "neck": (32, 0, 12), "head": (6, 0, 16), "jaw": (16, 0, 0), **ailes(-14, 10, 6), **pat(82, 0, 14)})], tenir=True)
    if k > 1.3:
        M.animation("plane", 2.4, lambda t: {"body@": (0, 1.2 * k * sin(t / 2.4), 0), "body": (6, 0, 14 + 3 * sin(t / 2.4)), "neck": (-4, 0, 0), "head": (6 * sin(t / 2.4), -10, 0), **ailes(10 + 4 * sin(t / 1.2), 4 + 3 * sin(t / 1.2 - .2), -6), **pat(34, 10)}, boucle=True)
