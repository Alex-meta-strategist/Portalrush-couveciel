"""Lézardent : lézard à collerette, court dans l'écorce et mord les mollets."""
from commun import *
M = Monstre("lezardent", graine=5); matieres(M)
M.matiere("ecaille", [(62, 118, 48), (84, 146, 58), (112, 174, 72), (150, 202, 98)], "cuir")
M.matiere("ventre", [(216, 204, 140), (232, 222, 164), (244, 236, 190), (252, 248, 214)], "peau")
M.matiere("voilette", [(214, 84, 30), (236, 112, 38), (250, 146, 56), (255, 184, 92)], "peau")
M.matiere("raie", [(34, 78, 48), (44, 96, 58), (58, 114, 68)], "cuir")
M.quadrupede(dos=11, avant=-7, arriere=8, ecart=5, cou=(0, 12, -10), tete=(0, 13, -14), queue=(0, 11, 12))
B = lambda L, l: dessin(["".join("r" if (y // 2) % 3 == 0 else "." for x in range(l)) for y in range(L)], {"r": ("raie", 1)}, "up")
M.cube("chest", "poitrail", (-4.5, 6, -11), (9, 8, 9), "ventre", dessus=("ecaille", 5), motifs=B(9, 9))
M.cube("body", "ventre", (-4, 6, -2.6), (8, 7, 9), "ventre", dessus=("ecaille", 4), motifs=B(9, 8))
M.cube("hips", "croupe", (-4.5, 6, 5.6), (9, 8, 8), "ventre", dessus=("ecaille", 5), motifs=B(8, 9))
for i, z in enumerate((-10, -6, -2, 2, 6, 10)): M.cube("chest" if z < -3 else "body" if z < 5 else "hips", f"epine_{i}", (-.5, 13, z), (1, 4, 3), "voilette", tourne=(-30, 0, 0))
prec = None
for i, (z, w, h, L) in enumerate(((12, 6, 6, 9), (20, 4, 4, 10), (29, 2, 3, 11))):
    n = "tail" if i == 0 else f"tail_{i}"
    if i: M.os(n, (0, 10.6 - i, z), prec)
    M.cube(n, f"queue_{i}", (-w / 2, 7.4 - i * .4, z - .6), (w, h, L), "ventre", dessus=("ecaille", h - 1), motifs=B(L, w)); prec = n
M.souple("tail", (0, 10, 20), raideur=60, amorti=6, bornes=(-20, 26)); M.souple("tail_1", (0, 9, 29), raideur=44, amorti=5, bornes=(-26, 26)); M.souple("tail_2", (0, 9, 40), raideur=36, amorti=5, bornes=(-28, 28))
M.cube("neck", "cou", (-3.5, 7.4, -15), (7, 7, 6), "ventre", dessus=("ecaille", 4))
M.cube("head", "crane", (-4, 9.6, -22), (8, 7, 8), "ecaille", dessous=("ventre", 2), motifs=[dessin([".nnn", "nwwn", "nwbn", ".nnn"], {"n": ("raie", 0), "w": ("lampe_oeil", 2), "b": ("noir", 0)}, ["east", "west"], u=2, v=1)])
M.matiere("lampe_oeil", [(236, 170, 30), (252, 204, 60), (255, 230, 120), (255, 246, 190)], "uni")
M.cube("head", "museau", (-3, 10.4, -28), (6, 4, 7), "ecaille", dessous=("ventre", 1), motifs=dessin(["n....n"], {"n": ("noir", 0)}, v=1)); M.paire("head", "dent", (1.2, 9.2, -27.6), (1, 2, 1), "os"); M.paire("head", "dent_b", (1.6, 9.4, -24.6), (1, 1, 1), "os")
M.os("jaw", (0, 10, -19), "head"); M.cube("jaw", "machoire", (-2.5, 8.2, -27), (5, 2, 9), "ventre", motifs=dessin(["rrrrr"] * 9, {"r": ("rouge", 2)}, "up"))
# la collerette s'ouvre quand il attaque
for c, s in ((1, "_right"), (-1, "_left")):
    M.os("collerette" + s, (3.4 * c, 12.6, -14.4), "neck")
    for i, (a, L) in enumerate(((52, 9), (18, 11), (-18, 10), (-50, 7))):
        x = 3 if c > 0 else -3 - L
        M.cube("collerette" + s, f"voile_{i}" + s, (x, 10.6, -14.8 + i * .12), (L, 5, 1), "voilette", tourne=(0, 0, a * c), pivot=(3 * c, 13, -14.4), motifs=dessin(["." * L, "n" * L, "." * L], {"n": ("rouge", 2)}, v=1))
M.membre("leg_front", 3, 4, "ecaille", haut=1, gonfle=.2); M.membre("foreleg", 3, 3, "ecaille", haut=.5, bas=.5); M.membre("leg_back", 4, 5, "ecaille", haut=1, gonfle=.2); M.membre("shin", 3, 3, "ecaille", haut=.5, bas=.5); M.membre("hock", 2, 3, "ventre", haut=.5, bas=.5)
M.pied("paw_front", 4, 5, "ventre", hauteur=1, talon=2); M.pied("paw_back", 4, 6, "ventre", hauteur=1, talon=2)
ferme = 62
M.garde["collerette_right"] = (0, -ferme, 0); M.garde["collerette_left"] = (0, ferme, 0)
M.animer_quadrupede(lourdeur=.1, pas=3)
vrai = M.par_cles; va = M._attaque
ouvre = lambda q: {**q, "collerette_right": (0, 8, 0), "collerette_left": (0, -8, 0)}
M.morsure("bite", .8)
va("fouet", 1., [(0, {}), (.3, {"hips": (0, -26, 0), "tail": (10, -40, 0), "tail_1": (0, -30, 0), "tail_2": (0, -26, 0), "neck": (0, 20, 0)}, arret), (.48, ouvre({"hips": (0, 34, 0), "tail": (6, 70, 0), "tail_1": (0, 44, 0), "tail_2": (0, 40, 0), "neck": (0, -24, 0)}), elan), (.7, {"hips": (0, 14, 0), "tail": (4, 24, 0)}), (1, {})], .48)
vrai("menace", 1.2, [(0, {}), (.25, ouvre({"chest": (-12, 0, 0), "neck": (-20, 0, 0), "head": (10, 0, 0), "jaw": (34, 0, 0)}), elan), (.5, ouvre({"chest": (-12, 0, 4), "neck": (-20, 10, 0), "head": (10, 0, 0), "jaw": (28, 0, 0)})), (.8, ouvre({"chest": (-12, 0, -4), "neck": (-20, -10, 0), "head": (10, 0, 0), "jaw": (34, 0, 0)})), (1.2, {})])
M.bond()
M.enregistrer(SORTIE / "lezardent.bbmodel")
