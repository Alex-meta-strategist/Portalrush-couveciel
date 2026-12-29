tag @s add couveciel.pique
scoreboard players set @s couveciel.monstres.temps 0
execute if entity @s[tag=couveciel.monstres.griffaile] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/griffaile/anim/pounce_air
execute if entity @s[tag=couveciel.monstres.pteroi] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/pteroi/anim/pounce_air
execute if entity @s[tag=couveciel.monstres.ptereine] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/ptereine/anim/pounce_air
playsound minecraft:entity.phantom.swoop hostile @a[distance=..64] ~ ~ ~ 2 1.1
