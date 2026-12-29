# Lézardent, animation « menace », pose 3
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function couveciel:monstres/lezardent/coup/menace_3
