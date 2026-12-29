# Ptéroi, animation « plane », pose 3
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.5682f,-2.32549f,0.0506f],left_rotation:[0.0523f,-0.002f,-0.2539f,0.9658f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
