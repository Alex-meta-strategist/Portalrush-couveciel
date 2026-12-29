"""Griffaile : ptérodactyle roux, garde les œufs des palmiers."""
from commun import *
M = ptero("griffaile", 4, dict(dos=[(150, 70, 34), (180, 92, 42), (206, 116, 54), (228, 146, 78)], ventre=[(214, 178, 130), (230, 200, 152), (244, 220, 178), (252, 236, 204)], voile=[(188, 96, 62), (212, 124, 80), (230, 154, 104), (242, 182, 132)], crete=[(18, 110, 116), (26, 142, 144), (44, 174, 170), (92, 206, 194)], bec=[(210, 158, 62), (228, 182, 84), (242, 204, 114), (250, 224, 150)]))
animer(M, 1.); M.enregistrer(SORTIE / "griffaile.bbmodel")
