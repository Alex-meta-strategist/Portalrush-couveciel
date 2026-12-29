scoreboard players set #n couveciel.monstres.var 1
function couveciel:monstres/chapardoeuf/creer
execute as @e[type=minecraft:husk,tag=moteur.neuf,distance=..3] run function couveciel:monstres/voleur/preparer
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..6] at @s run function couveciel:monstres/chapardoeuf/init
execute as @e[type=minecraft:item_display,tag=moteur.racine,tag=moteur.neuf,distance=..6] run function couveciel:monstres/voleur/modele
tag @e[tag=moteur.neuf,distance=..6] remove moteur.neuf
particle minecraft:poof ~ ~.8 ~ .3 .5 .3 0.03 20 normal @a[distance=..48]
playsound minecraft:entity.pillager.celebrate hostile @a[distance=..32] ~ ~ ~ 1.4 1.5
title @a[distance=..32] actionbar {text:"Un Chapardœuf veut cet œuf ! Prends-le avant, ou rattrape le voleur",color:"yellow",bold:true}
