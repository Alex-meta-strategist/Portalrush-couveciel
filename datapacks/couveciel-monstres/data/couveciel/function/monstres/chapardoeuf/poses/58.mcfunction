# Chapardœuf, animation « idle », pose 12
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.493f,-1.37811f,0.1284f],left_rotation:[-0.1614f,0.0166f,-0.069f,0.9843f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
