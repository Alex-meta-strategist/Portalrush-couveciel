# Chapardœuf, animation « fronde », pose 2
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 1
execute on vehicle at @s run function moteur:deplacement/viser
