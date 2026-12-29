# Une fois par seconde : montre les œufs proches, puis fait avancer les voleurs.
execute unless score #o0 couveciel.var matches 1.. positioned -70.5 136 -15.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/0
execute unless score #o1 couveciel.var matches 1.. positioned -70.5 136 -17.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/1
execute unless score #o2 couveciel.var matches 1.. positioned -68.5 136 -17.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/2
execute unless score #o3 couveciel.var matches 1.. positioned -19.5 80 1.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/3
execute unless score #o4 couveciel.var matches 1.. positioned -20.5 80 4.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/4
execute unless score #o5 couveciel.var matches 1.. positioned -51.5 99 -20.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/5
execute unless score #o6 couveciel.var matches 1.. positioned -48.5 99 -19.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/6
execute unless score #o7 couveciel.var matches 1.. positioned -67.5 116 5.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/7
execute unless score #o8 couveciel.var matches 1.. positioned -68.5 116 2.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/8
execute unless score #o9 couveciel.var matches 1.. positioned 71.5 137 -18.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/9
execute unless score #o10 couveciel.var matches 1.. positioned 69.5 137 -16.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/10
execute unless score #o11 couveciel.var matches 1.. positioned 64.5 156 -52.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/11
execute unless score #o12 couveciel.var matches 1.. positioned 66.5 156 -50.5 if entity @a[gamemode=!spectator,distance=..48] run function couveciel:monstres/oeufs/naitre/12
execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] at @s if entity @a[distance=..20] run particle minecraft:wax_on ~ ~.7 ~ .4 .4 .4 0 1 normal @a[distance=..24]
# (le serveur met tous ces nombres à 0 au départ de chaque copie : 0 veut dire « pas encore lancé »)
execute unless score #course couveciel.var matches 1.. run scoreboard players set #course couveciel.var 75
execute unless score #presse couveciel.var matches 1.. run scoreboard players set #presse couveciel.var 9
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf] as @e[type=minecraft:interaction,tag=couveciel.oeuf] at @s if entity @a[tag=moteur.proie,distance=..12] run tag @s add couveciel.vu
execute unless score #lance couveciel.var matches 2 if entity @e[type=minecraft:interaction,tag=couveciel.vu] unless entity @e[type=minecraft:husk,tag=couveciel.voleur] run scoreboard players remove #presse couveciel.var 1
execute if score #presse couveciel.var matches ..1 at @n[type=minecraft:interaction,tag=couveciel.vu] run function couveciel:monstres/voleur/arriver
tag @e[type=minecraft:interaction,tag=couveciel.vu] remove couveciel.vu
# loin des joueurs aussi, les nids se vident, une fois la course lancée
execute if score #lance couveciel.var matches 1 run scoreboard players remove #course couveciel.var 1
execute if score #course couveciel.var matches ..1 run function couveciel:monstres/oeufs/au_loin
