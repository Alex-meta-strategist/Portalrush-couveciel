# Le cercle rouge au sol montre où il va tomber.
execute store result storage couveciel:tmp p.x double .01 run scoreboard players get @s couveciel.monstres.tx
execute store result storage couveciel:tmp p.y double .01 run scoreboard players get @s couveciel.monstres.ty
execute store result storage couveciel:tmp p.z double .01 run scoreboard players get @s couveciel.monstres.tz
execute if entity @s[tag=couveciel.monstres.griffaile] run return run function couveciel:monstres/vol/cercle_petit with storage couveciel:tmp p
function couveciel:monstres/vol/cercle_grand with storage couveciel:tmp p
