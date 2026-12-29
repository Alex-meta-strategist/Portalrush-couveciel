scoreboard players add @s couveciel.monstres.vol 1
execute store result storage couveciel:tmp t.x double .001 run scoreboard players get @s couveciel.monstres.vx
execute store result storage couveciel:tmp t.y double .001 run scoreboard players get @s couveciel.monstres.vy
execute store result storage couveciel:tmp t.z double .001 run scoreboard players get @s couveciel.monstres.vz
scoreboard players remove @s couveciel.monstres.vy 60
execute if score @s couveciel.monstres.vol matches 60.. run return run kill @s
execute if entity @a[tag=moteur.proie,distance=..1.1] run return run function couveciel:monstres/pourri/eclater
function couveciel:monstres/pourri/voler with storage couveciel:tmp t
