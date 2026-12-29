# Lézardent, animation « menace », pose 6
scoreboard players set @s moteur.pose 58
scoreboard players add @s moteur.suite 2
execute on vehicle at @s run function moteur:deplacement/viser
