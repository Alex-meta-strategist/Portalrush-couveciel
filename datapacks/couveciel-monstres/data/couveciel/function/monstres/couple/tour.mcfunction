# Cinq fois par seconde. #a et #b : Ptéroi et Ptéreine sont éveillés et en vie.
execute store success score #a couveciel.monstres.var if entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0,moteur.dort=0}]
execute store success score #b couveciel.monstres.var if entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0,moteur.dort=0}]
execute if score #a couveciel.monstres.var matches 0 if score #b couveciel.monstres.var matches 0 run return 0
# la victoire vient avec le dernier des deux
execute store success score #c couveciel.monstres.var if entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}]
execute store success score #d couveciel.monstres.var if entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0}]
execute if score #a couveciel.monstres.var matches 1 if score #d couveciel.monstres.var matches 1 run tag @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}] remove gardes.chef
execute if score #b couveciel.monstres.var matches 1 if score #c couveciel.monstres.var matches 1 run tag @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0,moteur.dort=0}] remove gardes.chef
execute if score #a couveciel.monstres.var matches 1 if score #d couveciel.monstres.var matches 0 run tag @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}] add gardes.chef
execute if score #b couveciel.monstres.var matches 1 if score #c couveciel.monstres.var matches 0 run tag @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0}] add gardes.chef
# qui peut s'envoler ? un seul à la fois, chacun son tour
execute if entity @e[type=minecraft:ravager,tag=couveciel.vole] run return run function couveciel:monstres/couple/attendre
execute if entity @e[type=minecraft:ravager,tag=couveciel.pose] run return run function couveciel:monstres/couple/attendre
execute unless score #attente couveciel.var matches 0.. run scoreboard players set #attente couveciel.var 12
execute if score #attente couveciel.var matches 1.. run scoreboard players remove #attente couveciel.var 1
execute if score #attente couveciel.var matches 1.. run return run function couveciel:monstres/couple/attendre
execute unless score #suivant couveciel.var matches 0..1 run scoreboard players set #suivant couveciel.var 0
execute if score #a couveciel.monstres.var matches 0 run scoreboard players set #suivant couveciel.var 1
execute if score #b couveciel.monstres.var matches 0 run scoreboard players set #suivant couveciel.var 0
function couveciel:monstres/couple/attendre
execute if score #suivant couveciel.var matches 0 run scoreboard players set @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}] moteur.recharge2 0
execute if score #suivant couveciel.var matches 1 run scoreboard players set @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0}] moteur.recharge2 0
