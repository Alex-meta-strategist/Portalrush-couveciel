execute store result storage couveciel:tmp p.x double .01 run scoreboard players get @s couveciel.monstres.tx
execute store result storage couveciel:tmp p.y double .01 run scoreboard players get @s couveciel.monstres.ty
execute store result storage couveciel:tmp p.z double .01 run scoreboard players get @s couveciel.monstres.tz
execute if score @s couveciel.monstres.temps matches 40.. run return run function couveciel:monstres/vol/toucher with storage couveciel:tmp p
execute if entity @s[tag=couveciel.monstres.griffaile] run return run function couveciel:monstres/vol/foncer with storage couveciel:tmp p
function couveciel:monstres/vol/foncer_chef with storage couveciel:tmp p
