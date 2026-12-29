execute if entity @s[tag=couveciel.monstres.oeuf.griffaile] run function couveciel:monstres/invoquer/griffaile
execute if entity @s[tag=couveciel.monstres.oeuf.lezardent] run function couveciel:monstres/invoquer/lezardent
execute if entity @s[tag=couveciel.monstres.oeuf.chapardoeuf] run function couveciel:monstres/invoquer/chapardoeuf
execute if entity @s[tag=couveciel.monstres.oeuf.pteroi] run function couveciel:monstres/invoquer/pteroi
execute if entity @s[tag=couveciel.monstres.oeuf.ptereine] run function couveciel:monstres/invoquer/ptereine
tag @s remove couveciel.monstres.oeuf
tp @s ~ -400 ~
kill @s
