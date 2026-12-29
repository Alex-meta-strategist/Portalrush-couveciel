# Le corps quitte le sol. Il retient d'où il part.
tag @s add couveciel.vole
tag @s remove couveciel.pique
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
scoreboard players set @s couveciel.monstres.temps 0
execute store result score @s couveciel.monstres.bx run data get entity @s Pos[0] 100
execute store result score @s couveciel.monstres.by run data get entity @s Pos[1] 100
execute store result score @s couveciel.monstres.bz run data get entity @s Pos[2] 100
execute store result score @s couveciel.monstres.sens run random value 0..1
execute if score @s couveciel.monstres.sens matches 0 run scoreboard players set @s couveciel.monstres.sens -1
execute if entity @s[tag=!couveciel.monstres.griffaile] facing 66.5 181 -45.5 run rotate @s ~ 0
execute store result score @s couveciel.monstres.cap run data get entity @s Rotation[0]
scoreboard players add @s couveciel.monstres.cap 180
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s moteur.recharge 2000000000
execute if entity @s[tag=couveciel.monstres.griffaile] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/griffaile/anim/run
execute if entity @s[tag=couveciel.monstres.pteroi] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/pteroi/anim/plane
execute if entity @s[tag=couveciel.monstres.ptereine] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/ptereine/anim/plane
particle minecraft:cloud ~ ~.3 ~ 1 .1 1 0.08 24 normal @a[distance=..64]
playsound minecraft:entity.phantom.flap hostile @a[distance=..48] ~ ~ ~ 1.6 0.6
