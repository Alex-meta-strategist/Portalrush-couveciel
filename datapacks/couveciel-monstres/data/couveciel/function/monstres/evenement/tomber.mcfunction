# Un habitant de Couveciel tombe (appelée par #moteur:mort).
execute on vehicle run data modify entity @s NoGravity set value 0b
execute on vehicle if entity @s[tag=couveciel.voleur] at @s run function couveciel:monstres/voleur/rattrape
execute if entity @s[tag=!couveciel.monstres.racine.pteroi,tag=!couveciel.monstres.racine.ptereine] run return 0
execute if entity @s[tag=gardes.chef] run function couveciel:monstres/oeufs/bilan
function couveciel:monstres/couple/deuil
