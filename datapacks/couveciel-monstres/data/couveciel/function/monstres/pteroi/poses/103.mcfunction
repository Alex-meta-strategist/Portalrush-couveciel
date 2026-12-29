# Ptéroi, animation « plane », pose 7
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.9736f,1.10475f,0.1193f],left_rotation:[0.0517f,-0.0083f,-0.1186f,0.9916f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[3.1597f,-1.18765f,0.1958f],left_rotation:[0.0523f,-0.0025f,-0.2019f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
