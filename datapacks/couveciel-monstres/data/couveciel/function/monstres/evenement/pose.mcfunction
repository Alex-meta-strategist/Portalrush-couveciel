# Le moteur demande « pose » : on répond avec la fonction du bon monstre.
execute if entity @s[tag=couveciel.monstres.racine.griffaile] run return run function couveciel:monstres/griffaile/jouer_pose with storage moteur:tmp
execute if entity @s[tag=couveciel.monstres.racine.lezardent] run return run function couveciel:monstres/lezardent/jouer_pose with storage moteur:tmp
execute if entity @s[tag=couveciel.monstres.racine.chapardoeuf] run return run function couveciel:monstres/chapardoeuf/jouer_pose with storage moteur:tmp
execute if entity @s[tag=couveciel.monstres.racine.pteroi] run return run function couveciel:monstres/pteroi/jouer_pose with storage moteur:tmp
execute if entity @s[tag=couveciel.monstres.racine.ptereine] run return run function couveciel:monstres/ptereine/jouer_pose with storage moteur:tmp
