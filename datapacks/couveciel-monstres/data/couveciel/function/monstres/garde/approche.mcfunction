# Un garde demande si une proie est assez proche pour le réveiller ou le retenir. Une ligne par monstre.
execute if entity @s[tag=couveciel.monstres.racine.griffaile] if entity @a[tag=moteur.proie,distance=..8] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=couveciel.monstres.racine.lezardent] if entity @a[tag=moteur.proie,distance=..13] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=couveciel.monstres.racine.chapardoeuf] if entity @a[tag=moteur.proie,distance=..18] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=couveciel.monstres.racine.pteroi] if entity @a[tag=moteur.proie,distance=..17] run scoreboard players set #proche moteur.var 1
execute if entity @s[tag=couveciel.monstres.racine.ptereine] if entity @a[tag=moteur.proie,distance=..17] run scoreboard players set #proche moteur.var 1
