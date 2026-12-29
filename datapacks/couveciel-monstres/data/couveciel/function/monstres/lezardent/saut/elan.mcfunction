# Lézardent. Quitte le sol.
scoreboard players set @s moteur.saut 0
tag @s remove couveciel.monstres.touche
execute on vehicle at @s run function moteur:deplacement/bondir
function couveciel:monstres/lezardent/anim/pounce_air
