# Le vent pousse le joueur, sans jamais le faire entrer dans un bloc.
scoreboard players remove @s couveciel.monstres.pousse 1
execute facing entity @n[type=minecraft:ravager,tag=moteur.monstre,distance=..16] feet rotated ~180 0 positioned ^ ^ ^.7 if block ~ ~.1 ~ #couveciel:transparent if block ~ ~1.5 ~ #couveciel:transparent positioned ^ ^ ^-.3 run tp @s ~ ~.05 ~
