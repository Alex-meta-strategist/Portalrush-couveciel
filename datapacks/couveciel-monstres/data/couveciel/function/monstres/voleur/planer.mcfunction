execute rotated as @s rotated ~ 0 run tp @s ^ ^.13 ^.2
execute rotated as @s on passengers on passengers run rotate @s ~ 0
execute at @s run tp @n[type=minecraft:block_display,tag=couveciel.feuille,distance=..6] ~ ~2.5 ~
execute if score #q moteur.var matches 0 run particle minecraft:cherry_leaves ~ ~2 ~ .5 .2 .5 0 3 normal @a[distance=..48]
execute if score @s couveciel.monstres.temps matches ..70 run return 0
scoreboard players add #voleurs couveciel.var 1
tellraw @a[distance=..64] {text:"Le voleur s'est envolé avec l'œuf.",color:"yellow"}
function couveciel:monstres/oeufs/compter
function couveciel:monstres/voleur/disparaitre
