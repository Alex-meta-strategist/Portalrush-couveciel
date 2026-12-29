# Ptéroi. Action « bec », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^1 ^3.6 as @e[type=#moteur:cibles,distance=..2.2] run function moteur:frapper {degats:5.4,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.phantom.bite hostile @a[distance=..48] ~ ~ ~ 1.8 0.5
