# Lézardent. Commence l'action « pounce ».
scoreboard players set @s moteur.action 1
scoreboard players set @s moteur.recharge2 90
scoreboard players operation @s moteur.recharge2 += #t moteur.var
scoreboard players set @s moteur.recharge 45
scoreboard players operation @s moteur.recharge += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
execute on vehicle at @s run playsound minecraft:entity.fox.aggro hostile @a[distance=..48] ~ ~ ~ 1.2 0.7
function couveciel:monstres/lezardent/anim/pounce_prepare
