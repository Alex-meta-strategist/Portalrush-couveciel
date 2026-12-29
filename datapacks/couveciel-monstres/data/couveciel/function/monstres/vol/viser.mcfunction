# Il choisit un joueur. Sans joueur, il revient d'où il est parti.
scoreboard players operation @s couveciel.monstres.tx = @s couveciel.monstres.bx
scoreboard players operation @s couveciel.monstres.ty = @s couveciel.monstres.by
scoreboard players operation @s couveciel.monstres.tz = @s couveciel.monstres.bz
tag @s add couveciel.viseur
execute at @r[tag=moteur.proie,distance=..44] run function couveciel:monstres/vol/sol
execute if entity @s[tag=couveciel.monstres.griffaile] at @p[tag=moteur.proie,distance=..30] run function couveciel:monstres/vol/sol
tag @s remove couveciel.viseur
playsound minecraft:entity.phantom.swoop hostile @a[distance=..64] ~ ~ ~ 2 0.6
