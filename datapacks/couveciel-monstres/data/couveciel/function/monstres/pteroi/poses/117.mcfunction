# Ptéroi, animation « pounce_air », pose 3
scoreboard players set @s moteur.pose 118
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0167f,1.11059f,-1.3506f],left_rotation:[0.3785f,0f,0f,0.9256f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
