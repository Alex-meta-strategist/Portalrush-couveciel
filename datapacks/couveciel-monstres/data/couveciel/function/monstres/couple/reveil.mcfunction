# Qui réveille l'un réveille l'autre (appelée par #gardes:reveil).
execute if entity @s[tag=couveciel.monstres.racine.pteroi] as @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0,moteur.dort=1}] at @s run function gardes:sommeil/reveiller
execute if entity @s[tag=couveciel.monstres.racine.ptereine] as @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0,moteur.dort=1}] at @s run function gardes:sommeil/reveiller
