# Griffaile, animation « cri », pose 4
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.58358f,0.6303f],left_rotation:[-0.278f,0f,0f,0.9606f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.59928f,1.203f],left_rotation:[-0.2924f,0f,0f,0.9563f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
