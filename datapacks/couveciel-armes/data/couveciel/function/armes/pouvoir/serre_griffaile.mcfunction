# Serre de Griffaile : le quatrième coup rend léger.
execute unless entity @n[type=!minecraft:player,type=!minecraft:item_display,nbt={HurtTime:10s},distance=..8] run return 0
scoreboard players add @s couveciel.armes.serre 1
execute if score @s couveciel.armes.serre matches ..3 run return 0
scoreboard players set @s couveciel.armes.serre 0
effect give @s minecraft:jump_boost 4 1 true
effect give @s minecraft:slow_falling 4 0 true
playsound minecraft:entity.phantom.flap player @a[distance=..32] ~ ~ ~ 1 1.3
particle minecraft:cloud ~ ~.3 ~ .4 .1 .4 0.03 10 normal @a[distance=..48]
