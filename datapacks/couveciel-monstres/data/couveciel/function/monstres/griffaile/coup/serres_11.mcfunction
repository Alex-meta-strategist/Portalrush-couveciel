# Griffaile. Action « serres », tick 11.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^1.8 as @e[type=#moteur:cibles,distance=..1.8] run function moteur:frapper {degats:3,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.sweep hostile @a[distance=..48] ~ ~ ~ 0.9 1.1
