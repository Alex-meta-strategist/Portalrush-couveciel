# Une arme ramassée avant l'arrivée des affinités : elle reçoit ses points, et sa chance de bonus (appelé par #affinites:ancienne_arme).
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:serre_griffaile"}] run return run function affinites:bonus/ancienne {arme:"couveciel:armes/serre_griffaile",chance:50,max:10}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:queue_lezardent"}] run return run function affinites:bonus/ancienne {arme:"couveciel:armes/queue_lezardent",chance:50,max:10}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:gourdin_crocs"}] run return run function affinites:bonus/ancienne {arme:"couveciel:armes/gourdin_crocs",chance:50,max:10}
execute if items entity @s weapon.mainhand *[minecraft:custom_data~{arme:"couveciel:bec_couple"}] run return run function affinites:bonus/ancienne {arme:"couveciel:armes/bec_couple",chance:50,max:10}
