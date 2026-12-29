# Chapardœuf, animation « spawn », pose 4
scoreboard players set @s moteur.pose 86
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,-0.68384f,-0.4345f],left_rotation:[0.0608f,0f,0f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
