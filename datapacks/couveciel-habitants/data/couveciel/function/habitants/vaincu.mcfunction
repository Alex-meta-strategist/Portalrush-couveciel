# Un habitant meurt : son poste reste vide. En mode paisible, il reviendra (appelé par #gardes:vaincu).
execute unless entity @s[tag=couveciel.habitant] run return 0
execute store result storage couveciel:tmp n int 1 run scoreboard players get @s gardes.poste
execute store result score #difficulte couveciel.var run difficulty
data modify storage couveciel:tmp etat set value 2
execute if score #difficulte couveciel.var matches 0 run data modify storage couveciel:tmp etat set value 0
function couveciel:habitants/noter with storage couveciel:tmp
execute if entity @s[tag=gardes.chef] unless score #difficulte couveciel.var matches 0 run function couveciel:habitants/chef/victoire
