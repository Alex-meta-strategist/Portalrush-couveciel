# Descend jusqu'au sol sous le joueur, huit blocs au plus.
scoreboard players add #n couveciel.monstres.var 1
execute if score #n couveciel.monstres.var matches 9.. run return 0
execute if block ~ ~-1 ~ #couveciel:transparent positioned ~ ~-1 ~ run return run function couveciel:monstres/vol/sol_pas
summon minecraft:marker ~ ~ ~ {Tags:["couveciel.point"]}
execute store result score @s couveciel.monstres.tx run data get entity @n[type=minecraft:marker,tag=couveciel.point,distance=..1] Pos[0] 100
execute store result score @s couveciel.monstres.ty run data get entity @n[type=minecraft:marker,tag=couveciel.point,distance=..1] Pos[1] 100
execute store result score @s couveciel.monstres.tz run data get entity @n[type=minecraft:marker,tag=couveciel.point,distance=..1] Pos[2] 100
kill @e[type=minecraft:marker,tag=couveciel.point,distance=..1]
