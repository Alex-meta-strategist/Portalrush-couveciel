# Gourdin à crocs : le troisième coup assomme autour de la cible.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s couveciel.armes.gourdin 1
execute if score @s couveciel.armes.gourdin matches ..2 run return 0
scoreboard players set @s couveciel.armes.gourdin 0
tag @s add couveciel.armes.porteur
tag @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] add couveciel.armes.source
execute at @n[tag=couveciel.armes.source,distance=..8] as @e[type=#couveciel:armes/ennemis,tag=!couveciel.armes.source,distance=..3.2] run damage @s 5 minecraft:player_attack by @p[tag=couveciel.armes.porteur]
# la cible vient d'encaisser le coup : le jeu ne compte que ce qui dépasse, d'où ce chiffre plus grand
execute as @n[tag=couveciel.armes.source,distance=..8] run damage @s 12 minecraft:mob_attack by @p[tag=couveciel.armes.porteur]
execute at @n[tag=couveciel.armes.source,distance=..8] run effect give @e[type=#couveciel:armes/ennemis,distance=..3.2] minecraft:slowness 2 2 true
execute at @n[tag=couveciel.armes.source,distance=..8] run particle minecraft:block{block_state:"minecraft:bone_block"} ~ ~.2 ~ 1.4 .1 1.4 0.2 60 normal @a[distance=..64]
execute at @n[tag=couveciel.armes.source,distance=..8] run playsound minecraft:item.mace.smash_ground player @a[distance=..48] ~ ~ ~ 0.8 0.9
tag @e[tag=couveciel.armes.source,distance=..12] remove couveciel.armes.source
tag @s remove couveciel.armes.porteur
