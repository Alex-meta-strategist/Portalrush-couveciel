# Deux fois par seconde. Trois apparitions au plus par passage, pour ne jamais ralentir le jeu.
schedule function couveciel:habitants/boucle 10t replace
execute if score #montage couveciel.var matches 1 run return 0
scoreboard players add #tour couveciel.var 1
execute if score #tour couveciel.var matches 10.. run scoreboard players set #tour couveciel.var 0
scoreboard players set #budget couveciel.var 3
execute store result score #difficulte couveciel.var run difficulty
execute unless score #difficulte couveciel.var matches 0 run function couveciel:habitants/apparitions
execute if score #tour couveciel.var matches 0 run function couveciel:habitants/absents/compter
execute if score #tour couveciel.var matches 1 run function couveciel:habitants/absents/constater
function couveciel:habitants/chef/surveiller
