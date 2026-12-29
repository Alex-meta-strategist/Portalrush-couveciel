# Lézardent, animation « bite », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 1
execute on vehicle at @s rotated ~ 0 run function couveciel:monstres/lezardent/coup/bite_7
