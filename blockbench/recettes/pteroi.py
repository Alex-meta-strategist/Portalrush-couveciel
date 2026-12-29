"""Ptéroi : le mâle géant, bleu ciel et rouge, haute crête en voile."""
from commun import *
M = ptero("pteroi", 6, dict(dos=[(46, 96, 150), (62, 124, 182), (86, 152, 208), (124, 184, 230)], ventre=[(220, 214, 198), (234, 230, 216), (246, 242, 230), (254, 252, 244)], voile=[(92, 142, 190), (122, 172, 212), (156, 200, 230), (194, 224, 242)], crete=[(176, 34, 30), (208, 50, 38), (232, 78, 52), (246, 122, 84)], bec=[(214, 142, 40), (236, 170, 56), (248, 196, 88), (254, 220, 132)]), k=1.9, crete="voile")
animer(M, 1.9, 1.3); M.enregistrer(SORTIE / "pteroi.bbmodel")
