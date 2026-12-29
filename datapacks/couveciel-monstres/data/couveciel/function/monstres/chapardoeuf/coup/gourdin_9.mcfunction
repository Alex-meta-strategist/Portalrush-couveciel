# Chapardœuf. Action « gourdin », tick 9.
tag @s add moteur.frappeur
execute positioned ^ ^.9 ^1.5 as @e[type=#moteur:cibles,distance=..1.6] run function moteur:frapper {degats:2.7,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
playsound minecraft:entity.player.attack.strong hostile @a[distance=..48] ~ ~ ~ 1 0.7
