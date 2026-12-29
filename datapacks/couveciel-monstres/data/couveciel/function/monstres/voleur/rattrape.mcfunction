# Le voleur tombe avec son œuf : on le récupère.   @s : le corps
kill @e[type=minecraft:block_display,tag=couveciel.feuille,distance=..6]
execute unless entity @s[tag=couveciel.porte] run return 0
tag @s remove couveciel.porte
loot give @p[tag=moteur.proie,distance=..40] loot couveciel:oeuf
scoreboard players add #joueurs couveciel.var 1
playsound minecraft:entity.player.levelup player @a[distance=..40] ~ ~ ~ 1 1.4
function couveciel:monstres/oeufs/compter
