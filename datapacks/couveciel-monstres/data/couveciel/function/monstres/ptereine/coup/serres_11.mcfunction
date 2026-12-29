# Ptéreine. Action « serres », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^3.2 as @e[type=#moteur:cibles,distance=..2.4] run function moteur:frapper {degats:5.2,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 1.4 0.6
