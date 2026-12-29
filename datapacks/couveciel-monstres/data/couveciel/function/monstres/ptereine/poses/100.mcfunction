# Ptéreine, animation « plane », pose 6
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-4.714f,0.76602f,0.1163f],left_rotation:[0.0518f,-0.0077f,-0.1151f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[2.9924f,-1.29838f,0.2075f],left_rotation:[0.0523f,-0.0025f,-0.2019f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
