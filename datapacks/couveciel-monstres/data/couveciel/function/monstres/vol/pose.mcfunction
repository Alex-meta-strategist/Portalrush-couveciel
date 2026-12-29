# Il reprend son équilibre : le moment de frapper.
execute unless function couveciel:monstres/vol/vivant run return 0
scoreboard players add @s couveciel.monstres.temps 1
execute if score @s couveciel.monstres.temps matches ..23 run return 0
tag @s remove couveciel.pose
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation @s moteur.recharge = #t moteur.var
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players add @s moteur.recharge 16
execute if entity @s[tag=couveciel.monstres.griffaile] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/griffaile/fin_action
execute if entity @s[tag=couveciel.monstres.pteroi] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/pteroi/fin_action
execute if entity @s[tag=couveciel.monstres.ptereine] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/ptereine/fin_action
# seul et furieux, il repart aussitôt, une fois sur deux
execute if entity @s[tag=couveciel.furieux,tag=!couveciel.redouble] run return run function couveciel:monstres/vol/redoubler
tag @s remove couveciel.redouble
