"""Fiches et pouvoirs des monstres de Couveciel (valeurs déjà équilibrées). Ensuite : fabriquer_monstres.py, puis relais.py"""
from base import *
son=lambda *a:{"son":list(a)}
fr=lambda *a:{"frappe":list(a)}
pa=lambda *a:{"particules":list(a)}
pv=lambda n:{"pouvoir":n}
bloc=lambda b:f'block{{block_state:"minecraft:{b}"}}'
A="couveciel.monstres."; V=A+"var"; C="couveciel.var"; M={}
ESP="couveciel:monstres/"; P="datapacks/couveciel-monstres/data/couveciel/function/monstres/"
AIR="#couveciel:transparent"; AF={"sift":10}
FER={"objet":"iron_nugget","min":2,"max":6,"chance":0.5}; EME={"objet":"emerald","min":1,"max":2,"chance":0.35}
M["griffaile"]={"nom":"Griffaile","couleur":"gold","corps":"husk","echelle":1.2,"vie":76,"armure":8,"affinites":{"sift":12},"vitesse":0.3,"vue":36,"stabilite":0.3,"garde":{"reveil":8,"pas":0.22},
 "distances":{"arret":2.0,"proche":2.9,"moyen":5,"loin":22},"sons":{"repos":["entity.parrot.ambient",0.9,0.5],"blesse":["entity.phantom.hurt",1,0.8],"mort":["entity.phantom.death",1.1,0.7]},
 "attaques":{"bec":{"vise":7,"coups":{"2":[son("entity.parrot.imitate.phantom",0.8,0.7)],"11":[fr("^ ^.9 ^1.9",1.7,2.6),son("entity.phantom.bite",1,0.9)]},"repos":[20,34]},
  "serres":{"vise":7,"coups":{"3":[son("entity.phantom.flap",1,0.8)],"11":[fr("^ ^.9 ^1.8",1.8,3),son("entity.player.attack.sweep",0.9,1.1)]},"repos":[22,36]},
  "cri":{"vise":12,"coups":{"12":[son("entity.phantom.swoop",1.6,0.7)],"20":[pv("partir")]},"repos":[20,34],"pause_pouvoir":230},
  "spawn":{"vise":0,"coups":{"2":[son("entity.phantom.flap",1,0.7)]},"repos":[4,10]}},
 "choix":[{"quand":"pouvoir","action":"cri"},{"quand":"proche","chance":55,"action":"bec"},{"quand":"proche","action":"serres"}],
 "butin":[{"objet":"feather","min":1,"max":3},{"objet":"phantom_membrane","min":1,"max":1,"chance":0.3},EME]}
M["lezardent"]={"nom":"Lézardent","couleur":"green","corps":"husk","echelle":0.95,"vie":68,"armure":6,"affinites":{"sift":8},"vitesse":0.31,"vue":34,"stabilite":0.1,"garde":{"reveil":13,"pas":0.24},
 "distances":{"arret":1.6,"proche":2.3,"moyen":4,"loin":11},"sons":{"repos":["entity.fox.sniff",0.9,0.7],"blesse":["entity.turtle.hurt",1,1.3],"mort":["entity.turtle.death",1.1,1.1]},
 "attaques":{"bite":{"vise":5,"coups":{"7":[fr("^ ^.6 ^1.3",1.5,2.2),son("entity.fox.bite",0.9,0.9)]},"repos":[18,30]},
  "fouet":{"vise":5,"coups":{"3":[son("entity.fox.aggro",0.8,0.8)],"10":[fr("^ ^.5 ^1",2,2.4),son("entity.player.attack.sweep",0.9,0.9)]},"repos":[20,32]},
  "menace":{"vise":14,"coups":{"3":[son("entity.fox.screech",0.9,0.6)]},"repos":[8,18],"pause_pouvoir":260}},
 "saut":{"cri":["entity.fox.aggro",1.2,0.7],"morsure":[fr("^ ^.6 ^1.2",1.7,3),son("entity.fox.bite",1.1,0.8)],"choc":[son("block.grass.step",1,0.8),pa(bloc("moss_block"),"~ ~.1 ~",".4 .1 .4",0.1,10)]},
 "choix":[{"quand":"saut","chance":60,"action":"pounce"},{"quand":"proche","chance":55,"action":"bite"},{"quand":"proche","action":"fouet"}],
 "butin":[{"objet":"leather","min":1,"max":2},{"objet":"bone","min":1,"max":3,"chance":0.5},FER]}
M["chapardoeuf"]={"nom":"Chapardœuf","couleur":"yellow","corps":"husk","echelle":1.0,"vie":72,"armure":8,"affinites":{"sift":8},"vitesse":0.28,"vue":38,"stabilite":0.2,"garde":{"reveil":18,"pas":0.2},
 "distances":{"arret":2.0,"proche":2.6,"moyen":5,"loin":17},"sons":{"repos":["entity.pillager.ambient",0.9,1.3],"blesse":["entity.pillager.hurt",1,1.3],"mort":["entity.pillager.death",1,1.3]},
 "attaques":{"gourdin":{"vise":6,"coups":{"9":[fr("^ ^.9 ^1.5",1.6,2.7),son("entity.player.attack.strong",1,0.7)]},"repos":[20,34]},
  "fronde":{"vise":10,"coups":{"3":[son("entity.fishing_bobber.throw",1,0.6)],"12":[pv("lancer"),son("entity.egg.throw",1.2,0.6)]},"repos":[46,72]},
  "ramasse":{"vise":0,"coups":{"14":[pv("prendre")]},"repos":[10,16]},
  "spawn":{"vise":0,"coups":{"2":[son("entity.pillager.celebrate",0.9,1.4)]},"repos":[4,10]}},
 "choix":[{"quand":"proche","action":"gourdin"},{"quand":"loin","chance":60,"action":"fronde"}],
 "butin":[{"objet":"egg","min":1,"max":3},{"objet":"gold_nugget","min":2,"max":6,"chance":0.6},EME]}
def chef(nom,couleur,bec,serre,vol):
    return {"nom":nom,"couleur":couleur,"corps":"ravager","echelle":1.5,"vie":480,"armure":26,"affinites":{"sift":36},"vitesse":0.27,"vue":60,"stabilite":1,"chef":True,"craint_pas_le_feu":True,"garde":{"reveil":17,"pas":0.18},
 "distances":{"arret":3.6,"proche":5,"moyen":8.5,"loin":40},"sons":{"repos":["entity.phantom.ambient",1.8,0.5],"blesse":["entity.phantom.hurt",1.5,0.5],"mort":["entity.ender_dragon.hurt",1.6,0.7]},
 "attaques":{"bec":{"vise":7,"coups":{"2":[son("entity.parrot.imitate.phantom",1.6,0.4)],"11":[fr("^ ^1 ^3.6",2.2,bec),son("entity.phantom.bite",1.8,0.5)]},"repos":[20,34]},
  "serres":{"vise":7,"coups":{"3":[son("entity.phantom.flap",1.8,0.5)],"11":[fr("^ ^1 ^3.2",2.4,serre),son("entity.player.attack.sweep",1.4,0.6)]},"repos":[22,36]},
  "rafale":{"vise":12,"coups":{"3":[son("entity.breeze.inhale",1.8,0.6)],"16":[pv("souffler")],"26":[pv("souffler")]},"repos":[24,40]},
  "cri":{"vise":12,"coups":{"12":[son("entity.ender_dragon.growl",1.5,1.5)],"24":[pv("partir")]},"repos":[20,34],"pause_pouvoir":4000}},
 "choix":[{"quand":"pouvoir","action":"cri"},{"quand":"proche","chance":45,"action":"bec"},{"quand":"proche","chance":80,"action":"serres"},{"quand":"moyen","chance":75,"action":"rafale"}],
 "butin":[{"objet":"golden_apple","min":1,"max":1},{"objet":"feather","min":4,"max":9},{"objet":"emerald","min":1,"max":3},{"objet":"gold_ingot","min":1,"max":3}]}
M["pteroi"]=chef("Ptéroi","red",5.4,4.8,0); M["ptereine"]=chef("Ptéreine","gold",5,5.2,0)
v,o,w,k_=(ESP+x+"/" for x in ("vol","oeufs","voleur","couple"))
ET=lambda *m:[f"@e[type=minecraft:item_display,tag={A}racine.{x},scores={{moteur.mort=0}}]" for x in m]
J("monstres.json",{"monstres":M,
 "charger":[f"scoreboard objectives add {V} dummy",*[f"scoreboard players set #{n} {V} {n}" for n in (2,18,360)],
  "# en vol : temps écoulé, cap, sens du tour, point visé, point de départ ; œuf lancé : vol et vitesse ; voleur : temps",*[f"scoreboard objectives add {A}{k} dummy" for k in ("temps","cap","sens","tx","ty","tz","bx","by","bz","vol","vx","vy","vz","pousse","chute")]],
 "tick":["# ceux qui volent, puis ceux qui se posent",*[f"execute as @e[type=minecraft:{c},tag=couveciel.vole] at @s run function {v}tick" for c in ("husk","ravager")],*[f"execute as @e[type=minecraft:{c},tag=couveciel.pose] at @s run function {v}pose" for c in ("husk","ravager")],
  "# les œufs pourris des Chapardœufs",f"execute as @e[type=minecraft:item_display,tag=couveciel.pourri] at @s run function {ESP}pourri/tick",
  "# le voleur pressé",f"execute as @e[type=minecraft:husk,tag=couveciel.voleur] at @s run function {w}tick",
  "# les joueurs poussés par les ailes",f"execute as @a[scores={{{A}pousse=1..}}] at @s run function {k_}pousser",
  "# les gros œufs des nids",f"execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] if data entity @s interaction at @s run function {o}clic",f"execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] if data entity @s attack at @s run function {o}clic",
  f"execute if score #q20 moteur.var matches 7 run function {o}surveiller",
  "# le couple",f"execute if score #q moteur.var matches 1 run function {k_}tour",
  "# personne ne s'écrase en tombant des palmiers",f"execute if score #q moteur.var matches 3 as @a[tag=moteur.proie] run function {ESP}chute"]})
J("datapacks/couveciel-monstres/data/couveciel/tags/block/transparent.json",{"values":TRANSPARENT})
racine="execute on passengers if entity @s[tag=moteur.racine] run "
CERCLE=lambda r,c,n=16,y=.15,t=1.6:"\n".join(f"execute rotated {a:g} 0 run particle minecraft:dust{{color:{c},scale:{t}}} ^ ^{y} ^{r} .05 0 .05 0 1 force @a[distance=..64]" for a in [360*i/n for i in range(n)])
W(P+"chute.mcfunction",f"""
# Une longue chute devient un vol plané : de grandes feuilles ralentissent le joueur.
execute store result score @s {A}chute run data get entity @s fall_distance
execute if score @s {A}chute matches 7.. run effect give @s minecraft:slow_falling 3 0 true
execute if score @s {A}chute matches 7.. at @s run particle minecraft:cherry_leaves ~ ~1.5 ~ .5 .3 .5 0 4 normal @a[distance=..48]
""")
# ================================================================ le vol : tourner, viser, piquer, se poser
S=P+"vol/"
for m in ("griffaile","pteroi","ptereine"): W(P+m+"/pouvoir/partir.mcfunction",f"function {v}partir\n"+(f"function {k_}decolle" if m!="griffaile" else ""))
W(S+"partir.mcfunction",f"""
# Le corps quitte le sol. Il retient d'où il part.
tag @s add couveciel.vole
tag @s remove couveciel.pique
data merge entity @s {{NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}}
scoreboard players set @s {A}temps 0
"""+"\n".join(f"execute store result score @s {A}b{k} run data get entity @s Pos[{i}] 100" for i,k in enumerate("xyz"))+f"""
execute store result score @s {A}sens run random value 0..1
execute if score @s {A}sens matches 0 run scoreboard players set @s {A}sens -1
execute if entity @s[tag=!{A}griffaile] facing 66.5 181 -45.5 run rotate @s ~ 0
execute store result score @s {A}cap run data get entity @s Rotation[0]
scoreboard players add @s {A}cap 180
{racine}scoreboard players set @s moteur.recharge 2000000000
execute if entity @s[tag={A}griffaile] on passengers if entity @s[tag=moteur.racine] run function {ESP}griffaile/anim/run
execute if entity @s[tag={A}pteroi] on passengers if entity @s[tag=moteur.racine] run function {ESP}pteroi/anim/plane
execute if entity @s[tag={A}ptereine] on passengers if entity @s[tag=moteur.racine] run function {ESP}ptereine/anim/plane
particle minecraft:cloud ~ ~.3 ~ 1 .1 1 0.08 24 normal @a[distance=..64]
playsound minecraft:entity.phantom.flap hostile @a[distance=..48] ~ ~ ~ 1.6 0.6
""")
W(S+"vivant.mcfunction",f"""
# 1 s'il porte encore son modèle, en vie.
scoreboard players set #o {V} 0
{racine}execute if score @s moteur.mort matches 0 run scoreboard players set #o {V} 1
execute if score #o {V} matches 1 run return 1
tag @s remove couveciel.vole
tag @s remove couveciel.pose
return fail
""")
W(S+"tick.mcfunction",f"""
execute unless function {v}vivant run return 0
scoreboard players add @s {A}temps 1
execute if entity @s[tag=couveciel.pique] run return run function {v}piquer
# #vise : quand il choisit sa cible ; #part : quand il pique
scoreboard players set #vise {V} 40
scoreboard players set #part {V} 56
execute if entity @s[tag=!{A}griffaile] run scoreboard players set #vise {V} 120
execute if entity @s[tag=!{A}griffaile] run scoreboard players set #part {V} 146
execute if score @s {A}temps = #vise {V} run function {v}viser
execute if score @s {A}temps >= #vise {V} if score #q moteur.var matches 0 run function {v}menacer
execute if score @s {A}temps >= #part {V} run return run function {v}plonger
# il avance sur son cercle, un peu en retard sur le point qu'il suit
scoreboard players set #pas {V} 5
execute if entity @s[tag=!{A}griffaile] run scoreboard players set #pas {V} 3
scoreboard players operation #pas {V} *= @s {A}sens
scoreboard players operation @s {A}cap += #pas {V}
scoreboard players operation @s {A}cap %= #360 {V}
execute store result storage couveciel:tmp v.cap int 1 run scoreboard players get @s {A}cap
execute if entity @s[tag={A}griffaile] run return run function {v}tourner with storage couveciel:tmp v
function {v}tourner_chef with storage couveciel:tmp v
""")
W(S+"tourner.mcfunction",f"""
# Argument : cap. Autour de sa proie, cinq blocs au-dessus.
$execute at @p[tag=moteur.proie,distance=..30] rotated $(cap) 0 positioned ^ ^5 ^6 facing entity @s feet positioned as @s run function {v}avancer
""")
W(S+"tourner_chef.mcfunction",f"# Argument : cap. Autour du grand nid.\n$execute positioned 66.5 191 -45.5 rotated $(cap) 0 positioned ^ ^ ^17 facing entity @s feet positioned as @s run function {v}avancer")
W(S+"avancer.mcfunction",f"""
# La direction d'exécution tourne le dos au point à suivre.
execute rotated ~180 0 run rotate @s ~ ~
rotate @s ~180 0
execute at @s rotated as @s on passengers on passengers run rotate @s ~ 0
execute if entity @s[tag=!{A}griffaile] run return run tp @s ^ ^ ^-.85
# le tronc ou une palme : il passe de l'autre côté
execute if block ^ ^ ^-1.1 {AIR} if block ^ ^1.4 ^-1.1 {AIR} run return run tp @s ^ ^ ^-.55
execute if score @s {A}temps matches 6.. run scoreboard players operation @s {A}sens *= #moins {V}
execute if block ~ ~2.2 ~ {AIR} if score @s {A}temps matches ..40 run tp @s ~ ~.25 ~
""".replace("execute rotated ~180 0 run rotate @s ~ ~\n",""))
W(S+"viser.mcfunction",f"""
# Il choisit un joueur. Sans joueur, il revient d'où il est parti.
"""+"\n".join(f"scoreboard players operation @s {A}t{k} = @s {A}b{k}" for k in "xyz")+f"""
tag @s add couveciel.viseur
execute at @r[tag=moteur.proie,distance=..44] run function {v}sol
execute if entity @s[tag={A}griffaile] at @p[tag=moteur.proie,distance=..30] run function {v}sol
tag @s remove couveciel.viseur
playsound minecraft:entity.phantom.swoop hostile @a[distance=..64] ~ ~ ~ 2 0.6
""")
W(S+"sol.mcfunction",f"scoreboard players set #n {V} 0\nexecute align y run function {v}sol_pas")
W(S+"sol_pas.mcfunction",f"""
# Descend jusqu'au sol sous le joueur, huit blocs au plus.
scoreboard players add #n {V} 1
execute if score #n {V} matches 9.. run return 0
execute if block ~ ~-1 ~ {AIR} positioned ~ ~-1 ~ run return run function {v}sol_pas
summon minecraft:marker ~ ~ ~ {{Tags:["couveciel.point"]}}
"""+"\n".join(f"execute store result score @s {A}t{k} run data get entity @n[type=minecraft:marker,tag=couveciel.point,distance=..1] Pos[{i}] 100" for i,k in enumerate("xyz"))+"\nkill @e[type=minecraft:marker,tag=couveciel.point,distance=..1]")
POINT="\n".join(f"execute store result storage couveciel:tmp p.{k} double .01 run scoreboard players get @s {A}t{k}" for k in "xyz")
W(S+"menacer.mcfunction",f"""
# Le cercle rouge au sol montre où il va tomber.
{POINT}
execute if entity @s[tag={A}griffaile] run return run function {v}cercle_petit with storage couveciel:tmp p
function {v}cercle_grand with storage couveciel:tmp p
""")
W(S+"cercle_petit.mcfunction",f"$execute positioned $(x) $(y) $(z) run function {v}cercle_petit_ici"); W(S+"cercle_grand.mcfunction",f"$execute positioned $(x) $(y) $(z) run function {v}cercle_grand_ici")
W(S+"cercle_petit_ici.mcfunction",CERCLE(1.9,"[1.0,0.35,0.1]",10,t=1.2)); W(S+"cercle_grand_ici.mcfunction",CERCLE(3.6,"[1.0,0.2,0.1]",20)+"\n"+CERCLE(1.8,"[1.0,0.45,0.1]",8))
W(S+"plonger.mcfunction",f"""
tag @s add couveciel.pique
scoreboard players set @s {A}temps 0
"""+"\n".join(f"execute if entity @s[tag={A}{m}] on passengers if entity @s[tag=moteur.racine] run function {ESP}{m}/anim/pounce_air" for m in ("griffaile","pteroi","ptereine"))+"""
playsound minecraft:entity.phantom.swoop hostile @a[distance=..64] ~ ~ ~ 2 1.1
""")
W(S+"piquer.mcfunction",f"""
{POINT}
execute if score @s {A}temps matches 40.. run return run function {v}toucher with storage couveciel:tmp p
execute if entity @s[tag={A}griffaile] run return run function {v}foncer with storage couveciel:tmp p
function {v}foncer_chef with storage couveciel:tmp p
""")
for n,pas,r in (("foncer",1.05,1.3),("foncer_chef",1.7,2)):
    W(S+n+".mcfunction",f"""
$execute positioned $(x) $(y) $(z) if entity @s[distance=..{r}] run return run function {v}toucher {{x:$(x),y:$(y),z:$(z)}}
$execute facing $(x) $(y) $(z) run tp @s ^ ^ ^{pas}
$execute facing $(x) $(y) $(z) run rotate @s ~ 0
execute rotated as @s on passengers on passengers run rotate @s ~ 0
""")
W(S+"toucher.mcfunction",f"""
$tp @s $(x) $(y) $(z)
execute at @s run function {v}choc
""")
W(S+"choc.mcfunction",f"""
# Il touche le sol : tout ce qui est dans le cercle encaisse, les voleurs aussi.
tag @s remove couveciel.vole
tag @s remove couveciel.pique
tag @s add couveciel.pose
scoreboard players set @s {A}temps 0
data merge entity @s {{NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}}
"""+"\n".join(f"execute if entity @s[tag={A}{m}] on passengers if entity @s[tag=moteur.racine] run function {ESP}{m}/anim/pounce_land" for m in ("griffaile","pteroi","ptereine"))+f"""
tag @s add moteur.frappeur
execute if entity @s[tag={A}griffaile] as @a[tag=moteur.proie,distance=..2.2] run function moteur:frapper {{degats:4.4,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}}
execute if entity @s[tag=!{A}griffaile] as @a[tag=moteur.proie,distance=..3.8] run function moteur:frapper {{degats:7,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}}
tag @s remove moteur.frappeur
execute as @e[type=minecraft:husk,tag={A}chapardoeuf,distance=..3.4] run damage @s 16 minecraft:mob_attack
execute if entity @s[tag={A}griffaile] run return run function {v}poussiere
function {v}poussiere
particle minecraft:explosion ~ ~.5 ~ 1.2 .2 1.2 0 4 force @a[distance=..64]
particle minecraft:block{{block_state:"minecraft:hay_block"}} ~ ~.3 ~ 1.8 .2 1.8 0.3 70 normal @a[distance=..64]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1 0.8
""")
W(S+"poussiere.mcfunction","particle minecraft:cloud ~ ~.2 ~ .8 .1 .8 0.1 16 normal @a[distance=..64]\nplaysound minecraft:entity.phantom.bite hostile @a[distance=..48] ~ ~ ~ 1.6 0.6")
W(S+"pose.mcfunction",f"""
# Il reprend son équilibre : le moment de frapper.
execute unless function {v}vivant run return 0
scoreboard players add @s {A}temps 1
execute if score @s {A}temps matches ..23 run return 0
tag @s remove couveciel.pose
{racine}scoreboard players operation @s moteur.recharge = #t moteur.var
{racine}scoreboard players add @s moteur.recharge 16
"""+"\n".join(f"execute if entity @s[tag={A}{m}] on passengers if entity @s[tag=moteur.racine] run function {ESP}{m}/fin_action" for m in ("griffaile","pteroi","ptereine"))+f"""
# seul et furieux, il repart aussitôt, une fois sur deux
execute if entity @s[tag=couveciel.furieux,tag=!couveciel.redouble] run return run function {v}redoubler
tag @s remove couveciel.redouble
""")
W(S+"redoubler.mcfunction",f"""
tag @s add couveciel.redouble
{racine}scoreboard players set @s moteur.action 1
execute on passengers if entity @s[tag=moteur.racine] on vehicle run function moteur:deplacement/figer
function {v}partir
scoreboard players set @s {A}temps 80
""")
# ================================================================ le couple : l'un vole pendant que l'autre se bat
S=P+"couple/"
W(S+"decolle.mcfunction",f"""
# Au suivant.
scoreboard players set #suivant {C} 0
execute if entity @s[tag={A}pteroi] run scoreboard players set #suivant {C} 1
scoreboard players set #attente {C} 22
title @a[distance=..64] actionbar {{text:"Il s'envole ! Surveille le cercle rouge au sol",color:"gold",bold:true}}
""")
R1,R2=ET("pteroi","ptereine")
W(S+"tour.mcfunction",f"""
# Cinq fois par seconde. #a et #b : Ptéroi et Ptéreine sont éveillés et en vie.
execute store success score #a {V} if entity {R1[:-2]},moteur.dort=0}}]
execute store success score #b {V} if entity {R2[:-2]},moteur.dort=0}}]
execute if score #a {V} matches 0 if score #b {V} matches 0 run return 0
# la victoire vient avec le dernier des deux
execute store success score #c {V} if entity {R1}
execute store success score #d {V} if entity {R2}
execute if score #a {V} matches 1 if score #d {V} matches 1 run tag {R1} remove gardes.chef
execute if score #b {V} matches 1 if score #c {V} matches 1 run tag {R2[:-2]},moteur.dort=0}}] remove gardes.chef
execute if score #a {V} matches 1 if score #d {V} matches 0 run tag {R1} add gardes.chef
execute if score #b {V} matches 1 if score #c {V} matches 0 run tag {R2} add gardes.chef
# qui peut s'envoler ? un seul à la fois, chacun son tour
execute if entity @e[type=minecraft:ravager,tag=couveciel.vole] run return run function {k_}attendre
execute if entity @e[type=minecraft:ravager,tag=couveciel.pose] run return run function {k_}attendre
execute unless score #attente {C} matches 0.. run scoreboard players set #attente {C} 12
execute if score #attente {C} matches 1.. run scoreboard players remove #attente {C} 1
execute if score #attente {C} matches 1.. run return run function {k_}attendre
execute unless score #suivant {C} matches 0..1 run scoreboard players set #suivant {C} 0
execute if score #a {V} matches 0 run scoreboard players set #suivant {C} 1
execute if score #b {V} matches 0 run scoreboard players set #suivant {C} 0
function {k_}attendre
execute if score #suivant {C} matches 0 run scoreboard players set {R1} moteur.recharge2 0
execute if score #suivant {C} matches 1 run scoreboard players set {R2} moteur.recharge2 0
""")
W(S+"attendre.mcfunction",f"# Personne ne décolle pour l'instant.\nscoreboard players set {R1} moteur.recharge2 2000000000\nscoreboard players set {R2} moteur.recharge2 2000000000")
for m in ("pteroi","ptereine"): W(P+m+"/pouvoir/souffler.mcfunction",f"function {k_}souffler")
W(S+"souffler.mcfunction",f"""
# Un grand coup d'ailes : dégâts légers, et on recule.
tag @s add moteur.frappeur
execute positioned ^ ^ ^4.5 as @a[tag=moteur.proie,distance=..4.8] run function moteur:frapper {{degats:2.6,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}}
execute positioned ^ ^ ^4.5 run scoreboard players set @a[tag=moteur.proie,distance=..4.8] {A}pousse 6
tag @s remove moteur.frappeur
particle minecraft:cloud ^ ^1.2 ^3 1.6 .6 1.6 0.25 40 normal @a[distance=..64]
particle minecraft:gust ^ ^1.2 ^4 1 .4 1 0 3 normal @a[distance=..64]
playsound minecraft:entity.breeze.wind_burst hostile @a[distance=..48] ~ ~ ~ 1.8 0.6
""")
W(S+"pousser.mcfunction",f"""
# Le vent pousse le joueur, sans jamais le faire entrer dans un bloc.
scoreboard players remove @s {A}pousse 1
execute facing entity @n[type=minecraft:ravager,tag=moteur.monstre,distance=..16] feet rotated ~180 0 positioned ^ ^ ^.7 if block ~ ~.1 ~ {AIR} if block ~ ~1.5 ~ {AIR} positioned ^ ^ ^-.3 run tp @s ~ ~.05 ~
""")
W(S+"deuil.mcfunction",f"""
# L'un des deux tombe. L'autre devient furieux.   @s : la racine de celui qui meurt
execute if entity @s[tag={A}racine.pteroi] unless entity {R2} run return 0
execute if entity @s[tag={A}racine.ptereine] unless entity {R1} run return 0
execute if entity @s[tag={A}racine.pteroi] as {R2} on vehicle run function {k_}furieux
execute if entity @s[tag={A}racine.ptereine] as {R1} on vehicle run function {k_}furieux
execute if entity @s[tag={A}racine.pteroi] run title @a[distance=..64] actionbar {{text:"Ptéreine est furieuse !",color:"red",bold:true}}
execute if entity @s[tag={A}racine.ptereine] run title @a[distance=..64] actionbar {{text:"Ptéroi est furieux !",color:"red",bold:true}}
playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 2 1.3
""")
W(S+"furieux.mcfunction","tag @s add couveciel.furieux\nattribute @s minecraft:movement_speed base set 0.32\nexecute at @s run particle minecraft:angry_villager ~ ~2.5 ~ 1 .6 1 0 12 normal @a[distance=..64]")
W(S+"reveil.mcfunction",f"""
# Qui réveille l'un réveille l'autre (appelée par #gardes:reveil).
execute if entity @s[tag={A}racine.pteroi] as {R2[:-2]},moteur.dort=1}}] at @s run function gardes:sommeil/reveiller
execute if entity @s[tag={A}racine.ptereine] as {R1[:-2]},moteur.dort=1}}] at @s run function gardes:sommeil/reveiller
""")
J("datapacks/couveciel-monstres/data/gardes/tags/function/reveil.json",{"values":[k_+"reveil"]})
# ================================================================ l'œuf pourri des Chapardœufs
S=P+"pourri/"; s=ESP+"pourri/"
W(P+"chapardoeuf/pouvoir/lancer.mcfunction",f"execute if entity @a[tag=moteur.proie,distance=..30] positioned ^-.4 ^1.7 ^.7 run function {s}naitre")
W(S+"naitre.mcfunction",f"""
summon minecraft:item_display ~ ~ ~ {{Tags:["couveciel.pourri","couveciel.neuf"],teleport_duration:1,view_range:2f,brightness:{{sky:15,block:13}},item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"couveciel:oeuf_pourri"}}}},transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}}}
"""+"\n".join(f"execute as @p[tag=moteur.proie,distance=..32] store result score #{k} {V} run data get entity @s Pos[{i}] 1000" for i,k in enumerate("xyz"))+f"""
execute as @e[type=minecraft:item_display,tag=couveciel.neuf,distance=..1] run function {s}viser
""")
W(S+"viser.mcfunction",f"# Dix-huit ticks de vol, en cloche.\nscoreboard players set @s {A}vol 0\n"+"\n".join(f"""execute store result score #p {V} run data get entity @s Pos[{i}] 1000
scoreboard players operation #{k} {V} -= #p {V}
scoreboard players operation #{k} {V} /= #18 {V}
scoreboard players operation @s {A}v{k} = #{k} {V}""" for i,k in enumerate("xyz"))+f"\nscoreboard players add @s {A}vy 590\ntag @s remove couveciel.neuf")
W(S+"tick.mcfunction",f"scoreboard players add @s {A}vol 1\n"+"\n".join(f"execute store result storage couveciel:tmp t.{k} double .001 run scoreboard players get @s {A}v{k}" for k in "xyz")+f"""
scoreboard players remove @s {A}vy 60
execute if score @s {A}vol matches 60.. run return run kill @s
execute if entity @a[tag=moteur.proie,distance=..1.1] run return run function {s}eclater
function {s}voler with storage couveciel:tmp t
""")
W(S+"voler.mcfunction",f"$execute positioned ~$(x) ~$(y) ~$(z) unless block ~ ~ ~ {AIR} run return run function {s}eclater\n$tp @s ~$(x) ~$(y) ~$(z)\nparticle minecraft:item_slime ~ ~ ~ 0 0 0 0 1 normal @a[distance=..48]")
W(S+"eclater.mcfunction","""
execute as @a[tag=moteur.proie,distance=..2] run function moteur:frapper {degats:3.2,magie:50,element:"sift",par:""}
effect give @a[tag=moteur.proie,distance=..2] minecraft:slowness 2 0 true
particle minecraft:item_slime ~ ~.2 ~ .7 .2 .7 0.1 30 normal @a[distance=..64]
particle minecraft:sneeze ~ ~.4 ~ .6 .2 .6 0.02 12 normal @a[distance=..64]
playsound minecraft:entity.turtle.egg_break hostile @a[distance=..48] ~ ~ ~ 1.6 0.7
kill @s
""")
# ================================================================ les gros œufs : #oN vaut 0 (dans le nid, pas encore affiché), 1 (affiché), 2 (aux joueurs), 3 (aux voleurs)
S=P+"oeufs/"; OE=json.loads((R/"terrain/lieux.json").read_text())["oeufs"]; NB=len(OE)
W(S+"surveiller.mcfunction",f"""
# Une fois par seconde : montre les œufs proches, puis fait avancer les voleurs.
"""+"\n".join(f"execute unless score #o{n} {C} matches 1.. positioned {x+.5} {y} {z+.5} if entity @a[gamemode=!spectator,distance=..48] run function {o}naitre/{n}" for n,(x,y,z) in enumerate(OE))+f"""
execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] at @s if entity @a[distance=..20] run particle minecraft:wax_on ~ ~.7 ~ .4 .4 .4 0 1 normal @a[distance=..24]
# (le serveur met tous ces nombres à 0 au départ de chaque copie : 0 veut dire « pas encore lancé »)
execute unless score #course {C} matches 1.. run scoreboard players set #course {C} 75
execute unless score #presse {C} matches 1.. run scoreboard players set #presse {C} 9
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf] as @e[type=minecraft:interaction,tag=couveciel.oeuf] at @s if entity @a[tag=moteur.proie,distance=..12] run tag @s add couveciel.vu
execute unless score #lance {C} matches 2 if entity @e[type=minecraft:interaction,tag=couveciel.vu] unless entity @e[type=minecraft:husk,tag=couveciel.voleur] run scoreboard players remove #presse {C} 1
execute if score #presse {C} matches ..1 at @n[type=minecraft:interaction,tag=couveciel.vu] run function {w}arriver
tag @e[type=minecraft:interaction,tag=couveciel.vu] remove couveciel.vu
# loin des joueurs aussi, les nids se vident, une fois la course lancée
execute if score #lance {C} matches 1 run scoreboard players remove #course {C} 1
execute if score #course {C} matches ..1 run function {o}au_loin
""")
VUE='brightness:{sky:15,block:13}'
for n,(x,y,z) in enumerate(OE): W(S+f"naitre/{n}.mcfunction",f"""
scoreboard players set #o{n} {C} 1
summon minecraft:item_display ~ ~.62 ~ {{Tags:["couveciel.coquille"],view_range:1.5f,{VUE},Rotation:[{n*67%360}f,0f],item:{{id:"minecraft:paper",count:1,components:{{"minecraft:item_model":"couveciel:oeuf_nid"}}}},item_display:"none",transformation:{{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.25f,1.25f,1.25f],right_rotation:[0f,0f,0f,1f]}}}}
summon minecraft:interaction ~ ~ ~ {{Tags:["couveciel.oeuf","couveciel.oeuf.{n}"],width:1.2f,height:1.4f,response:1b}}
""")
W(S+"clic.mcfunction",f"""
# Un joueur prend l'œuf : il l'a dans son sac, et les Griffailes l'ont vu.
tag @p[tag=moteur.proie,distance=..7] add couveciel.preneur
execute unless entity @a[tag=couveciel.preneur] run return run data remove entity @s interaction
{chr(10).join(f"execute if entity @s[tag=couveciel.oeuf.{n}] run scoreboard players set #o{n} {C} 2" for n in range(NB))}
loot give @p[tag=couveciel.preneur] loot couveciel:oeuf
scoreboard players add #joueurs {C} 1
execute unless score #lance {C} matches 2 run scoreboard players set #lance {C} 1
tag @a remove couveciel.preneur
execute as @e[type=minecraft:item_display,tag={A}racine.griffaile,scores={{moteur.dort=1,moteur.mort=0}},distance=..15] at @s run function gardes:sommeil/reveiller
playsound minecraft:entity.chicken.egg player @a[distance=..32] ~ ~ ~ 1.4 0.7
playsound minecraft:entity.phantom.ambient hostile @a[distance=..32] ~ ~ ~ 1.6 0.7
function {o}enlever
function {o}compter
""")
W(S+"enlever.mcfunction","particle minecraft:poof ~ ~.6 ~ .3 .4 .3 0.05 16 normal @a[distance=..48]\nkill @n[type=minecraft:item_display,tag=couveciel.coquille,distance=..1.2]\nkill @s")
W(S+"compter.mcfunction",f"""
execute unless score #joueurs {C} matches 0.. run scoreboard players set #joueurs {C} 0
execute unless score #voleurs {C} matches 0.. run scoreboard players set #voleurs {C} 0
scoreboard players operation #vuj {V} = #joueurs {C}
scoreboard players operation #vuv {V} = #voleurs {C}
title @a actionbar ["",{{text:"Œufs   ",color:"white"}},{{text:"toi et ton groupe ",color:"green"}},{{score:{{name:"#vuj",objective:"{V}"}},color:"green",bold:true}},{{text:"   voleurs ",color:"red"}},{{score:{{name:"#vuv",objective:"{V}"}},color:"red",bold:true}}]
""")
W(S+"au_loin.mcfunction",f"""
# Un œuf d'un nid sans joueur part dans une hotte.
scoreboard players set #course {C} 75
execute store result score #n {V} run random value 0..{NB-1}
"""+"\n".join(f"execute if score #n {V} matches {n} unless score #o{n} {C} matches 2.. positioned {x+.5} {y} {z+.5} unless entity @a[gamemode=!spectator,distance=..26] run return run function {o}perdre/{n}" for n,(x,y,z) in enumerate(OE)))
for n in range(NB): W(S+f"perdre/{n}.mcfunction",f"""
scoreboard players set #o{n} {C} 3
scoreboard players add #voleurs {C} 1
execute as @n[type=minecraft:interaction,tag=couveciel.oeuf.{n},distance=..3] at @s run function {o}enlever
tellraw @a {{text:"Les Chapardœufs viennent de vider un nid. Dépêche-toi !",color:"yellow"}}
function {o}compter
""")
W(S+"bilan.mcfunction",f"""
# Le couple est vaincu : qui a gagné la course aux œufs ? Les voleurs s'arrêtent là.
scoreboard players set #lance {C} 2
execute unless score #joueurs {C} matches 0.. run scoreboard players set #joueurs {C} 0
execute unless score #voleurs {C} matches 0.. run scoreboard players set #voleurs {C} 0
scoreboard players operation #vuj {V} = #joueurs {C}
scoreboard players operation #vuv {V} = #voleurs {C}
execute if score #joueurs {C} > #voleurs {C} run tellraw @a ["",{{text:"Course aux œufs gagnée, ",color:"green",bold:true}},{{score:{{name:"#vuj",objective:"{V}"}},color:"green"}},{{text:" à "}},{{score:{{name:"#vuv",objective:"{V}"}},color:"red"}},{{text:" ! Une récompense est dans ton sac."}}]
execute if score #joueurs {C} > #voleurs {C} as @a[tag=moteur.proie] run loot give @s loot couveciel:coffres/course
execute unless score #joueurs {C} > #voleurs {C} run tellraw @a ["",{{text:"Les Chapardœufs gagnent la course aux œufs, ",color:"red",bold:true}},{{score:{{name:"#vuv",objective:"{V}"}},color:"red"}},{{text:" à "}},{{score:{{name:"#vuj",objective:"{V}"}},color:"green"}},{{text:". Il y aura une revanche."}}]
""")
# ================================================================ le voleur pressé : il va à l'œuf, le prend, court, puis s'envole sous une feuille
S=P+"voleur/"
W(S+"arriver.mcfunction",f"""
# Exécutée à un œuf : le voleur sort d'une cachette, à quelques pas.
scoreboard players set #presse {C} 34
execute store result storage couveciel:tmp a.cap int 1 run random value 0..359
function {w}chercher with storage couveciel:tmp a
""")
W(S+"chercher.mcfunction","scoreboard players set #n "+V+" 0\n"+"\n".join(f"$execute if score #n {V} matches 0 rotated $(cap) 0 rotated ~{a} 0 positioned ^ ^ ^{d} unless block ~ ~-1 ~ {AIR} if block ~ ~ ~ {AIR} if block ~ ~1 ~ {AIR} run function {w}naitre" for d in (5,3.5,2.5) for a in range(0,360,45)))
W(S+"naitre.mcfunction",f"""
scoreboard players set #n {V} 1
function {ESP}chapardoeuf/creer
execute as @e[type=minecraft:husk,tag=moteur.neuf,distance=..3] run function {w}preparer
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..6] at @s run function {ESP}chapardoeuf/init
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..6] run function {w}modele
tag @e[tag=moteur.neuf,distance=..6] remove moteur.neuf
particle minecraft:poof ~ ~.8 ~ .3 .5 .3 0.03 20 normal @a[distance=..48]
playsound minecraft:entity.pillager.celebrate hostile @a[distance=..32] ~ ~ ~ 1.4 1.5
title @a[distance=..32] actionbar {{text:"Un Chapardœuf veut cet œuf ! Prends-le avant, ou rattrape le voleur",color:"yellow",bold:true}}
""")
W(S+"preparer.mcfunction",f"tag @s add couveciel.voleur\nscoreboard players set @s {A}temps 0\nattribute @s minecraft:max_health base set 30\ndata modify entity @s Health set value 30f\ndata modify entity @s CustomName set value \"Chapardœuf pressé\"")
W(S+"modele.mcfunction",f"scoreboard players set @s moteur.vie 3000\nscoreboard players set @s moteur.rentre 1\nfunction {ESP}chapardoeuf/anim/run\nscoreboard players set #g moteur.var 1\nfunction moteur:deplacement/allure")
PRES=f"unless block ^ ^-1 ^.8 {AIR} if block ^ ^ ^.8 {AIR} if block ^ ^1 ^.8 {AIR}"
W(S+"tick.mcfunction",f"""
execute unless function {v}vivant run return 0
scoreboard players add @s {A}temps 1
execute if entity @s[tag=couveciel.plane] run return run function {w}planer
execute if entity @s[tag=couveciel.porte] run return run function {w}fuir
# il ramasse : on ne le déplace pas
scoreboard players set #o {V} 0
{racine}scoreboard players operation #o {V} = @s moteur.action
execute if score #o {V} matches 1 run return 0
execute unless entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] run return run function {w}disparaitre
execute if score @s {A}temps matches 240.. run return run function {w}disparaitre
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..1.7] on passengers if entity @s[tag=moteur.racine] run return run function {ESP}chapardoeuf/action/ramasse
# droit vers l'œuf, en contournant ce qui gêne
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.6] facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~ 0 run return run function {w}pas
"""+"\n".join(f"execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~{a} 0 {PRES} run return run function {w}pas" for a in (0,35,70,105,-35,-70)))
W(S+"pas.mcfunction",f"""
# Un pas dans la direction d'exécution.
rotate @s ~ 0
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^.23 {{Tags:["moteur.vecteur"]}}
data modify entity @s Motion[0] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[0]
data modify entity @s Motion[2] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[2]
kill @e[type=minecraft:marker,tag=moteur.vecteur]
""")
W(P+"chapardoeuf/pouvoir/prendre.mcfunction",f"""
# L'œuf est dans la hotte.
execute unless entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.4] run return 0
execute as @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.4] at @s run function {o}vole
tag @s add couveciel.porte
scoreboard players set @s {A}temps 0
title @a[distance=..32] actionbar {{text:"Il a l'œuf ! Rattrape-le",color:"red",bold:true}}
playsound minecraft:entity.pillager.celebrate hostile @a[distance=..32] ~ ~ ~ 1.6 1.7
""")
W(P+"oeufs/vole.mcfunction","\n".join(f"execute if entity @s[tag=couveciel.oeuf.{n}] run scoreboard players set #o{n} {C} 3" for n in range(NB))+f"\nexecute unless score #lance {C} matches 2 run scoreboard players set #lance {C} 1\nfunction {o}enlever")
LIBRE=f"unless block ^ ^-1 ^1.3 {AIR} if block ^ ^ ^1.3 {AIR} if block ^ ^1 ^1.3 {AIR}"
W(S+"fuir.mcfunction",f"""
# Il court loin du joueur, sans tomber du nid. Au bout de sept secondes, il ouvre sa feuille.
scoreboard players set #o {V} 0
{racine}scoreboard players operation #o {V} = @s moteur.action
execute if score #o {V} matches 1 run return 0
execute if score @s {A}temps matches 150.. run return run function {w}feuille
execute if score #q moteur.var matches 0 run particle minecraft:wax_on ~ ~2 ~ .2 .2 .2 0 2 normal @a[distance=..48]
execute unless entity @p[tag=moteur.proie,distance=..30] run return 0
"""+"\n".join(f"execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~{a} 0 {LIBRE} run return run function {w}pas" for a in (0,40,-40,80,-80,115,-115)))
W(S+"feuille.mcfunction",f"""
tag @s add couveciel.plane
scoreboard players set @s {A}temps 0
data merge entity @s {{NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}}
summon minecraft:block_display ~ ~2.5 ~ {{Tags:["couveciel.feuille"],teleport_duration:2,{VUE},block_state:{{Name:"minecraft:big_dripleaf"}},transformation:{{translation:[-1.1f,-1.4f,-1.1f],left_rotation:[0f,0f,0f,1f],scale:[2.2f,1.8f,2.2f],right_rotation:[0f,0f,0f,1f]}}}}
execute if entity @p[distance=..40] facing entity @p[distance=..40] feet run rotate @s ~180 0
playsound minecraft:block.big_dripleaf.tilt_up hostile @a[distance=..40] ~ ~ ~ 2 0.8
""")
W(S+"planer.mcfunction",f"""
execute rotated as @s rotated ~ 0 run tp @s ^ ^.13 ^.2
execute rotated as @s on passengers on passengers run rotate @s ~ 0
execute at @s run tp @n[type=minecraft:block_display,tag=couveciel.feuille,distance=..6] ~ ~2.5 ~
execute if score #q moteur.var matches 0 run particle minecraft:cherry_leaves ~ ~2 ~ .5 .2 .5 0 3 normal @a[distance=..48]
execute if score @s {A}temps matches ..70 run return 0
scoreboard players add #voleurs {C} 1
tellraw @a[distance=..64] {{text:"Le voleur s'est envolé avec l'œuf.",color:"yellow"}}
function {o}compter
function {w}disparaitre
""")
W(S+"disparaitre.mcfunction",f"""
particle minecraft:poof ~ ~.8 ~ .3 .5 .3 0.03 20 normal @a[distance=..48]
kill @e[type=minecraft:block_display,tag=couveciel.feuille,distance=..6]
execute on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/effacer
""")
W(S+"rattrape.mcfunction",f"""
# Le voleur tombe avec son œuf : on le récupère.   @s : le corps
kill @e[type=minecraft:block_display,tag=couveciel.feuille,distance=..6]
execute unless entity @s[tag=couveciel.porte] run return 0
tag @s remove couveciel.porte
loot give @p[tag=moteur.proie,distance=..40] loot couveciel:oeuf
scoreboard players add #joueurs {C} 1
playsound minecraft:entity.player.levelup player @a[distance=..40] ~ ~ ~ 1 1.4
function {o}compter
""")
W(P+"evenement/tomber.mcfunction",f"""
# Un habitant de Couveciel tombe (appelée par #moteur:mort).
execute on vehicle run data modify entity @s NoGravity set value 0b
execute on vehicle if entity @s[tag=couveciel.voleur] at @s run function {w}rattrape
execute if entity @s[tag=!{A}racine.pteroi,tag=!{A}racine.ptereine] run return 0
execute if entity @s[tag=gardes.chef] run function {o}bilan
function {k_}deuil
""")
J("datapacks/couveciel-monstres/data/moteur/tags/function/mort.json",{"values":[ESP+"evenement/tomber"]})
f=R/"monstres.json"; d=json.loads(f.read_text("utf8")); d["charger"].insert(1,f"scoreboard players set #moins {V} -1"); f.write_text(json.dumps(d,ensure_ascii=False,indent=2)+"\n","utf8")
