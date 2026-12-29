# Un grand coup d'ailes : dégâts légers, et on recule.
tag @s add moteur.frappeur
execute positioned ^ ^ ^4.5 as @a[tag=moteur.proie,distance=..4.8] run function moteur:frapper {degats:2.6,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
execute positioned ^ ^ ^4.5 run scoreboard players set @a[tag=moteur.proie,distance=..4.8] couveciel.monstres.pousse 6
tag @s remove moteur.frappeur
particle minecraft:cloud ^ ^1.2 ^3 1.6 .6 1.6 0.25 40 normal @a[distance=..64]
particle minecraft:gust ^ ^1.2 ^4 1 .4 1 0 3 normal @a[distance=..64]
playsound minecraft:entity.breeze.wind_burst hostile @a[distance=..48] ~ ~ ~ 1.8 0.6
