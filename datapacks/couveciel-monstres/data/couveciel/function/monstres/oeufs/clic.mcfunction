# Un joueur prend l'œuf : il l'a dans son sac, et les Griffailes l'ont vu.
tag @p[tag=moteur.proie,distance=..7] add couveciel.preneur
execute unless entity @a[tag=couveciel.preneur] run return run data remove entity @s interaction
execute if entity @s[tag=couveciel.oeuf.0] run scoreboard players set #o0 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.1] run scoreboard players set #o1 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.2] run scoreboard players set #o2 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.3] run scoreboard players set #o3 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.4] run scoreboard players set #o4 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.5] run scoreboard players set #o5 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.6] run scoreboard players set #o6 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.7] run scoreboard players set #o7 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.8] run scoreboard players set #o8 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.9] run scoreboard players set #o9 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.10] run scoreboard players set #o10 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.11] run scoreboard players set #o11 couveciel.var 2
execute if entity @s[tag=couveciel.oeuf.12] run scoreboard players set #o12 couveciel.var 2
loot give @p[tag=couveciel.preneur] loot couveciel:oeuf
scoreboard players add #joueurs couveciel.var 1
execute unless score #lance couveciel.var matches 2 run scoreboard players set #lance couveciel.var 1
tag @a remove couveciel.preneur
execute as @e[type=minecraft:item_display,tag=couveciel.monstres.racine.griffaile,scores={moteur.dort=1,moteur.mort=0},distance=..15] at @s run function gardes:sommeil/reveiller
playsound minecraft:entity.chicken.egg player @a[distance=..32] ~ ~ ~ 1.4 0.7
playsound minecraft:entity.phantom.ambient hostile @a[distance=..32] ~ ~ ~ 1.6 0.7
function couveciel:monstres/oeufs/enlever
function couveciel:monstres/oeufs/compter
