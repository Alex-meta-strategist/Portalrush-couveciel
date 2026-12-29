tag @s add couveciel.redouble
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players set @s moteur.action 1
execute on passengers if entity @s[tag=moteur.racine] on vehicle run function moteur:deplacement/figer
function couveciel:monstres/vol/partir
scoreboard players set @s couveciel.monstres.temps 80
