# Lézardent. Commence l'action « menace ».
scoreboard players set @s moteur.action 1
execute store result score @s moteur.recharge run random value 32..42
scoreboard players operation @s moteur.recharge += #t moteur.var
scoreboard players set @s moteur.recharge2 260
scoreboard players operation @s moteur.recharge2 += #t moteur.var
execute on vehicle at @s run function moteur:deplacement/figer
function couveciel:monstres/lezardent/anim/menace
