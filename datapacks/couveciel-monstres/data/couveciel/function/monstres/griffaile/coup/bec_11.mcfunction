# Griffaile. Action « bec », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^1.9 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:2.6,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.phantom.bite hostile @a[distance=..48] ~ ~ ~ 1 0.9
