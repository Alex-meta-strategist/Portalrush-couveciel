"""Après fabriquer_monstres.py : en groupe les monstres se relaient, et le couple reste bien visible. Ajoute la marque equilibre.json."""
from base import *
F="datapacks/couveciel-monstres/data/couveciel/function/monstres/"
rep="execute if score #p3 moteur.var matches 0 run return 0\n"
for m in ("griffaile","lezardent","chapardoeuf"):
    f=R/f"{F}{m}/attaquer.mcfunction"; t=f.read_text("utf8")
    if "#encours" in t: continue
    assert t.count(rep)==1
    f.write_text(t.replace(rep,rep+"# en groupe, ils se relaient : au plus une attaque en cours, plus une par joueur proche\n"
     "scoreboard players set #encours moteur.var -1\n"
     "execute on vehicle at @s as @a[tag=moteur.proie,distance=..12] run scoreboard players remove #encours moteur.var 1\n"
     "execute on vehicle at @s as @e[type=minecraft:item_display,tag=moteur.racine,scores={moteur.action=1,moteur.mort=0},distance=..10] run scoreboard players add #encours moteur.var 1\n"
     "execute if score #encours moteur.var matches 0.. run return 0\n"),"utf8",newline="\n")
for m in ("pteroi","ptereine"):         # le corps du chef ne prend pas la clarté de la salle
    f=R/f"{F}{m}/creer.mcfunction"; t=f.read_text("utf8"); f.write_text(t.replace("view_range:2f,item:","view_range:2f,brightness:{sky:15,block:13},item:"),"utf8",newline="\n")
J("equilibre.json",{"version":1})
