# Lézardent. Action « bite », tick 7.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.3 as @e[type=#moteur:cibles,distance=..1.5] run function moteur:frapper {degats:2.2,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 0.9 0.9
