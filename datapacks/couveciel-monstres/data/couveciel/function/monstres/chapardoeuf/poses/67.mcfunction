# Chapardœuf, animation « ramasse », pose 7
scoreboard players set @s moteur.pose 68
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.232f,-1.69742f,0.4767f],left_rotation:[-0.1855f,-0.1705f,0.1413f,0.9574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s rotated ~ 0 run function couveciel:monstres/chapardoeuf/coup/ramasse_14
