summon minecraft:item_display ~ ~ ~ {Tags:["couveciel.pourri","couveciel.neuf"],teleport_duration:1,view_range:2f,brightness:{sky:15,block:13},item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"couveciel:oeuf_pourri"}},transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[0.7f,0.7f,0.7f],right_rotation:[0f,0f,0f,1f]}}
execute as @p[tag=moteur.proie,distance=..32] store result score #x couveciel.monstres.var run data get entity @s Pos[0] 1000
execute as @p[tag=moteur.proie,distance=..32] store result score #y couveciel.monstres.var run data get entity @s Pos[1] 1000
execute as @p[tag=moteur.proie,distance=..32] store result score #z couveciel.monstres.var run data get entity @s Pos[2] 1000
execute as @e[type=minecraft:item_display,tag=couveciel.neuf,distance=..1] run function couveciel:monstres/pourri/viser
