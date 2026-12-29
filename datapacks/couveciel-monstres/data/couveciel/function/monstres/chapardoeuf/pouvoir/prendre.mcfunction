# L'œuf est dans la hotte.
execute unless entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.4] run return 0
execute as @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.4] at @s run function couveciel:monstres/oeufs/vole
tag @s add couveciel.porte
scoreboard players set @s couveciel.monstres.temps 0
title @a[distance=..32] actionbar {text:"Il a l'œuf ! Rattrape-le",color:"red",bold:true}
playsound minecraft:entity.pillager.celebrate hostile @a[distance=..32] ~ ~ ~ 1.6 1.7
