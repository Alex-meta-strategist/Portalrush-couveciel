particle minecraft:poof ~ ~.8 ~ .3 .5 .3 0.03 20 normal @a[distance=..48]
kill @e[type=minecraft:block_display,tag=couveciel.feuille,distance=..6]
execute on passengers if entity @s[tag=moteur.racine] run function moteur:monstre/effacer
