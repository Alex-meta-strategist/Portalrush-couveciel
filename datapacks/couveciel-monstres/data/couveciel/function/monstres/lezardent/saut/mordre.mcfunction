# Lézardent. Morsure en vol.
tag @s add moteur.frappeur
execute positioned ^ ^.6 ^1.2 as @e[type=#moteur:cibles,distance=..1.7] run function moteur:frapper {degats:3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.fox.bite hostile @a[distance=..48] ~ ~ ~ 1.1 0.8
