# Lézardent. Action « fouet », tick 10.
tag @s add moteur.frappeur
execute positioned ^ ^.5 ^1 as @e[type=#moteur:cibles,distance=..2] run function moteur:frapper {degats:2.4,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 0.9 0.9
