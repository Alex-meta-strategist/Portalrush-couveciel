execute unless function couveciel:monstres/vol/vivant run return 0
scoreboard players add @s couveciel.monstres.temps 1
execute if entity @s[tag=couveciel.pique] run return run function couveciel:monstres/vol/piquer
# #vise : quand il choisit sa cible ; #part : quand il pique
scoreboard players set #vise couveciel.monstres.var 40
scoreboard players set #part couveciel.monstres.var 56
execute if entity @s[tag=!couveciel.monstres.griffaile] run scoreboard players set #vise couveciel.monstres.var 120
execute if entity @s[tag=!couveciel.monstres.griffaile] run scoreboard players set #part couveciel.monstres.var 146
execute if score @s couveciel.monstres.temps = #vise couveciel.monstres.var run function couveciel:monstres/vol/viser
execute if score @s couveciel.monstres.temps >= #vise couveciel.monstres.var if score #q moteur.var matches 0 run function couveciel:monstres/vol/menacer
execute if score @s couveciel.monstres.temps >= #part couveciel.monstres.var run return run function couveciel:monstres/vol/plonger
# il avance sur son cercle, un peu en retard sur le point qu'il suit
scoreboard players set #pas couveciel.monstres.var 5
execute if entity @s[tag=!couveciel.monstres.griffaile] run scoreboard players set #pas couveciel.monstres.var 3
scoreboard players operation #pas couveciel.monstres.var *= @s couveciel.monstres.sens
scoreboard players operation @s couveciel.monstres.cap += #pas couveciel.monstres.var
scoreboard players operation @s couveciel.monstres.cap %= #360 couveciel.monstres.var
execute store result storage couveciel:tmp v.cap int 1 run scoreboard players get @s couveciel.monstres.cap
execute if entity @s[tag=couveciel.monstres.griffaile] run return run function couveciel:monstres/vol/tourner with storage couveciel:tmp v
function couveciel:monstres/vol/tourner_chef with storage couveciel:tmp v
