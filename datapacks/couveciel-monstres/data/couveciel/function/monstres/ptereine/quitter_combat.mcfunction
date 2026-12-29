# Ptéreine. Cache sa barre de vie et renvoie ses renforts.
bossbar set couveciel:monstres/ptereine players
execute as @e[type=minecraft:item_display,tag=couveciel.monstres.renfort] at @s run function moteur:monstre/effacer
