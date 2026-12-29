# Chapardœuf, animation « spawn », pose 2
scoreboard players set @s moteur.pose 84
scoreboard players add @s moteur.suite 2
execute on vehicle at @s rotated ~ 0 run function couveciel:monstres/chapardoeuf/coup/spawn_2
