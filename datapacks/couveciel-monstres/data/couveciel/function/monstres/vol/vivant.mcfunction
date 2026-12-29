# 1 s'il porte encore son modèle, en vie.
scoreboard players set #o couveciel.monstres.var 0
execute on passengers if entity @s[tag=moteur.racine] run execute if score @s moteur.mort matches 0 run scoreboard players set #o couveciel.monstres.var 1
execute if score #o couveciel.monstres.var matches 1 run return 1
tag @s remove couveciel.vole
tag @s remove couveciel.pose
return fail
