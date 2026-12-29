# Un joueur a frappé : si l'arme a un pouvoir, il se déclenche (au plus une fois toutes les 9 ticks).
advancement revoke @s only couveciel:armes/coup_porte
execute if score @s couveciel.armes.pouvoir > #t couveciel.armes.var run return 0
scoreboard players operation @s couveciel.armes.pouvoir = #t couveciel.armes.var
scoreboard players add @s couveciel.armes.pouvoir 9
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:serre_griffaile"}] run return run function couveciel:armes/pouvoir/serre_griffaile
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:queue_lezardent"}] run return run function couveciel:armes/pouvoir/queue_lezardent
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:gourdin_crocs"}] run return run function couveciel:armes/pouvoir/gourdin_crocs
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:bec_couple"}] run return run function couveciel:armes/pouvoir/bec_couple
