"""Les quatre armes de Couveciel.   python armes.py   puis   fabriquer_armes.py"""
import os, sys
from pathlib import Path
ICI = Path(__file__).resolve().parent
sys.path.insert(0, os.environ.get("PORTALRUSH_OUTILS", str(ICI.parents[2] / "outils_ile")))
import dessiner_armes as D                                                      # noqa: E402
from dessiner_armes import Arme                                                 # noqa: E402
ARMES = ICI.parent / "armes"; ARMES.mkdir(parents=True, exist_ok=True)
for f in ARMES.glob("*.bbmodel"): f.unlink()
D.MATIERES.update({k: D.T(*v) for k, v in {
    "corne": ((150, 112, 58), (190, 148, 80), (222, 184, 108), (244, 214, 146), (255, 236, 186)), "ivoire": ((178, 164, 128), (210, 198, 162), (234, 226, 198), (250, 246, 228)),
    "rouille": ((150, 70, 34), (180, 92, 42), (206, 116, 54), (228, 146, 78)), "crete": ((18, 110, 116), (26, 142, 144), (44, 174, 170), (92, 206, 194)),
    "ecaille": ((58, 104, 48), (80, 134, 60), (108, 164, 76), (146, 194, 104)), "creme": ((196, 184, 142), (220, 210, 170), (240, 232, 200), (252, 246, 222)), "rose": ((190, 84, 112), (222, 112, 142), (246, 150, 172), (255, 196, 208))}.items()})
brille = dict(lumiere=15)

# ---- Serre de Griffaile : trois griffes recourbées sur un tibia
A = Arme("serre_griffaile", graine=3)
A.centre("noeud", 8, -9, -6.4, 3, 3, "rouille"); A.centre("manche", 8, -6.4, 5, 2, 2, "ivoire"); A.centre("lien", 8, -3, 2, 2.6, 2.6, "cuir"); A.centre("paume", 8, 5, 9, 5, 4, "rouille")
for s, a, n in ((-1.7, 22.5, "a"), (0, 0, "b"), (1.7, -22.5, "c")):
    p = A.segment(f"doigt_{n}", (8 + s, 8.6), -a, 6, 1.8, 1.8, "rouille"); p = A.segment(f"griffe_{n}", p, -a + 22.5, 5, 1.5, 1.4, "corne"); A.segment(f"pointe_{n}", p, -a + 45, 3.4, .9, .9, "corne")
A.enregistrer(ARMES / "serre_griffaile.bbmodel", poignee=-1, echelle=.6, angle=-12)

# ---- Queue de Lézardent : une lame d'écailles qui ondule
A = Arme("queue_lezardent", graine=5)
A.centre("pommeau", 8, -10, -7.4, 3, 3, "corne"); A.centre("poignee", 8, -7.4, 2, 2.2, 2.2, "cuir"); A.centre("garde", 8, 2, 4.4, 6, 3.4, "ecaille")
p = (8, 4.2)
for i, (a, l) in enumerate(((0, 4.6), (22.5, 4.6), (0, 4.6), (-22.5, 4.6), (0, 4), (22.5, 3))):
    q = p; p = A.segment(f"anneau_{i}", p, a, l, 3.4 - .42 * i, 2.4 - .3 * i, "ecaille" if i % 2 == 0 else "creme")
    if i < 5: A.segment(f"epine_{i}", (q[0] - 1.2, q[1] + 1.6), a + 45, 2.6, 1, .9, "corne")
A.segment("pointe", p, 0, 2, .9, .8, "corne")
A.enregistrer(ARMES / "queue_lezardent.bbmodel", poignee=-1, echelle=.56, angle=-10)

# ---- Gourdin à crocs : une racine, une coquille, des dents
A = Arme("gourdin_crocs", graine=7)
A.centre("manche", 8, -12, 8, 2.4, 2.4, "bois"); A.centre("prise", 8, -7, 0, 3, 3, "cuir"); A.centre("tete", 8, 8, 20, 6.4, 6.4, "bois_noir"); A.centre("sommet", 8, 20, 21.6, 4.6, 4.6, "bois_noir"); A.centre("corde", 8, 9.6, 11.2, 7, 7, "cuir"); A.centre("coquille", 8, 16.6, 19, 7, 7, "ivoire")
for i, y in enumerate((12.6, 15.2)):
    for s in (-1, 1): A.segment(f"croc_{i}{'ab'[s > 0]}", (8 + 2.8 * s, y), -67.5 * s, 3.4, 1.5, 1.5, "ivoire")
for i, y in enumerate((12.2, 14.6)): A.cube(f"dent_{i}", (7.3, y, 2.6), (8.7, y + 1.4, 5), "ivoire"); A.cube(f"dent_ar_{i}", (7.3, y, 11), (8.7, y + 1.4, 13.4), "ivoire")
A.enregistrer(ARMES / "gourdin_crocs.bbmodel", poignee=0, echelle=.52, angle=-12)

# ---- Bec du couple : un long bec doré, crête bleue et rouge
A = Arme("bec_couple", graine=11)
A.centre("pommeau", 8, -12, -8.8, 3.4, 3.4, "rose", **brille); A.centre("poignee", 8, -8.8, 2, 2.3, 2.3, "cuir"); A.centre("crane", 8, 2, 7, 6.4, 5, "rouille"); A.cube("oeil", (6.2, 4, 5.1), (8.2, 6, 10.9), "or", **brille)
for i, (a, l, m) in enumerate(((67.5, 7, "crete"), (45, 8, "rose"), (22.5, 6.6, "crete"))): A.segment(f"plume_{i}", (5.8, 3.4 + 1.2 * i), -a, l, 1.6, 1.2, m)
for i, (y, w) in enumerate(((7, 4.4), (12.6, 3.5), (18.2, 2.6), (23.8, 1.7))): A.centre(f"bec_{i}", 8, y, y + 5.8, w, w * .62, "corne")
A.centre("pointe", 8, 29.4, 32, .9, .8, "ivoire"); A.cube("arete", (7.6, 7, 5.9), (8.4, 24, 6.8), "ivoire")
for i, y in enumerate((9, 12, 15, 18)): A.segment(f"dent_{i}", (9.9 - .3 * i, y), -45, 1.8, .8, .8, "ivoire")
A.enregistrer(ARMES / "bec_couple.bbmodel", poignee=-1, echelle=.52, angle=-12)
