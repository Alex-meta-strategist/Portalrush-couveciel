# Dix-huit ticks de vol, en cloche.
scoreboard players set @s couveciel.monstres.vol 0
execute store result score #p couveciel.monstres.var run data get entity @s Pos[0] 1000
scoreboard players operation #x couveciel.monstres.var -= #p couveciel.monstres.var
scoreboard players operation #x couveciel.monstres.var /= #18 couveciel.monstres.var
scoreboard players operation @s couveciel.monstres.vx = #x couveciel.monstres.var
execute store result score #p couveciel.monstres.var run data get entity @s Pos[1] 1000
scoreboard players operation #y couveciel.monstres.var -= #p couveciel.monstres.var
scoreboard players operation #y couveciel.monstres.var /= #18 couveciel.monstres.var
scoreboard players operation @s couveciel.monstres.vy = #y couveciel.monstres.var
execute store result score #p couveciel.monstres.var run data get entity @s Pos[2] 1000
scoreboard players operation #z couveciel.monstres.var -= #p couveciel.monstres.var
scoreboard players operation #z couveciel.monstres.var /= #18 couveciel.monstres.var
scoreboard players operation @s couveciel.monstres.vz = #z couveciel.monstres.var
scoreboard players add @s couveciel.monstres.vy 590
tag @s remove couveciel.neuf
