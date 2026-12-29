# Une longue chute devient un vol plané : de grandes feuilles ralentissent le joueur.
execute store result score @s couveciel.monstres.chute run data get entity @s fall_distance
execute if score @s couveciel.monstres.chute matches 7.. run effect give @s minecraft:slow_falling 3 0 true
execute if score @s couveciel.monstres.chute matches 7.. at @s run particle minecraft:cherry_leaves ~ ~1.5 ~ .5 .3 .5 0 4 normal @a[distance=..48]
