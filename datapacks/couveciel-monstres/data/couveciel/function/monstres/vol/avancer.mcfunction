# La direction d'exécution tourne le dos au point à suivre.
rotate @s ~180 0
execute at @s rotated as @s on passengers on passengers run rotate @s ~ 0
execute if entity @s[tag=!couveciel.monstres.griffaile] run return run tp @s ^ ^ ^-.85
# le tronc ou une palme : il passe de l'autre côté
execute if block ^ ^ ^-1.1 #couveciel:transparent if block ^ ^1.4 ^-1.1 #couveciel:transparent run return run tp @s ^ ^ ^-.55
execute if score @s couveciel.monstres.temps matches 6.. run scoreboard players operation @s couveciel.monstres.sens *= #moins couveciel.monstres.var
execute if block ~ ~2.2 ~ #couveciel:transparent if score @s couveciel.monstres.temps matches ..40 run tp @s ~ ~.25 ~
