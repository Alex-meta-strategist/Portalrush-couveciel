"""Ptéreine : la femelle géante, dorée et rose corail, longue crête et collerette."""
from commun import *
M = ptero("ptereine", 8, dict(dos=[(196, 130, 40), (220, 158, 58), (238, 186, 84), (250, 212, 124)], ventre=[(236, 216, 186), (246, 230, 206), (252, 242, 224), (255, 250, 240)], voile=[(226, 150, 92), (240, 178, 120), (250, 204, 152), (254, 226, 186)], crete=[(190, 52, 96), (216, 74, 116), (236, 106, 142), (248, 152, 176)], bec=[(130, 84, 70), (156, 106, 88), (182, 132, 110), (206, 162, 138)]), k=1.8, femelle=True)
animer(M, 1.8, 1.25); M.enregistrer(SORTIE / "ptereine.bbmodel")
