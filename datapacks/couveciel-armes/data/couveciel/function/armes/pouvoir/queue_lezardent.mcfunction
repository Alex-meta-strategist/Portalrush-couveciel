# Queue de Lézardent : le quatrième coup fouette autour de la cible.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s couveciel.armes.queue 1
execute if score @s couveciel.armes.queue matches ..3 run return 0
scoreboard players set @s couveciel.armes.queue 0
tag @s add couveciel.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add couveciel.armes.source
execute at @n[tag=couveciel.armes.source,distance=..8] as @e[type=#couveciel:armes/ennemis,tag=!couveciel.armes.source,distance=..3] run damage @s 4 minecraft:player_attack by @p[tag=couveciel.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=couveciel.armes.source,distance=..8] run damage @s 8 minecraft:mob_attack by @p[tag=couveciel.armes.porteur]
execute at @n[tag=couveciel.armes.source,distance=..8] run particle minecraft:sweep_attack ~ ~1 ~ .8 .2 .8 0 5 normal @a[distance=..48]
execute at @n[tag=couveciel.armes.source,distance=..8] run playsound minecraft:entity.player.attack.sweep player @a[distance=..48] ~ ~ ~ 1.4 0.7
tag @e[tag=couveciel.armes.source,distance=..12] remove couveciel.armes.source
tag @s remove couveciel.armes.porteur
