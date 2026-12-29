execute if score @s couveciel.armes.rafale > #t couveciel.armes.var run return 0
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players operation @s couveciel.armes.rafale = #t couveciel.armes.var
scoreboard players add @s couveciel.armes.rafale 140
# Bec du couple : toutes les 7 secondes au plus.
tag @s add couveciel.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add couveciel.armes.source
execute at @n[tag=couveciel.armes.source,distance=..8] as @e[type=#couveciel:armes/ennemis,tag=!couveciel.armes.source,distance=..4] run damage @s 5 minecraft:player_attack by @p[tag=couveciel.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=couveciel.armes.source,distance=..8] run damage @s 10 minecraft:mob_attack by @p[tag=couveciel.armes.porteur]
execute at @n[tag=couveciel.armes.source,distance=..8] run effect give @e[type=#couveciel:armes/ennemis,tag=!couveciel.monstres.pteroi,tag=!couveciel.monstres.ptereine,distance=..4] minecraft:levitation 1 3 true
effect give @s minecraft:resistance 2 0 true
execute at @n[tag=couveciel.armes.source,distance=..8] run particle minecraft:gust ~ ~.8 ~ 1.2 .4 1.2 0 5 normal @a[distance=..64]
execute at @n[tag=couveciel.armes.source,distance=..8] run playsound minecraft:entity.breeze.wind_burst player @a[distance=..48] ~ ~ ~ 1.4 0.8
tag @e[tag=couveciel.armes.source,distance=..12] remove couveciel.armes.source
tag @s remove couveciel.armes.porteur
