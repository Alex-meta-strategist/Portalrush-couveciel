# À chaque tick : œufs qui viennent d'être posés, puis les pouvoirs en cours.
execute as @e[type=minecraft:wolf,tag=couveciel.monstres.oeuf] at @s run function couveciel:monstres/oeufs/eclore
# ceux qui volent, puis ceux qui se posent
execute as @e[type=minecraft:husk,tag=couveciel.vole] at @s run function couveciel:monstres/vol/tick
execute as @e[type=minecraft:ravager,tag=couveciel.vole] at @s run function couveciel:monstres/vol/tick
execute as @e[type=minecraft:husk,tag=couveciel.pose] at @s run function couveciel:monstres/vol/pose
execute as @e[type=minecraft:ravager,tag=couveciel.pose] at @s run function couveciel:monstres/vol/pose
# les œufs pourris des Chapardœufs
execute as @e[type=minecraft:item_display,tag=couveciel.pourri] at @s run function couveciel:monstres/pourri/tick
# le voleur pressé
execute as @e[type=minecraft:husk,tag=couveciel.voleur] at @s run function couveciel:monstres/voleur/tick
# les joueurs poussés par les ailes
execute as @a[scores={couveciel.monstres.pousse=1..}] at @s run function couveciel:monstres/couple/pousser
# les gros œufs des nids
execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] if data entity @s interaction at @s run function couveciel:monstres/oeufs/clic
execute as @e[type=minecraft:interaction,tag=couveciel.oeuf] if data entity @s attack at @s run function couveciel:monstres/oeufs/clic
execute if score #q20 moteur.var matches 7 run function couveciel:monstres/oeufs/surveiller
# le couple
execute if score #q moteur.var matches 1 run function couveciel:monstres/couple/tour
# personne ne s'écrase en tombant des palmiers
execute if score #q moteur.var matches 3 as @a[tag=moteur.proie] run function couveciel:monstres/chute
