# Ptéreine, animation « plane », pose 17
scoreboard players set @s moteur.pose 112
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.9959f,0.12013f,0.1965f],left_rotation:[0.051f,-0.0119f,-0.0211f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.943f,-1.40657f,0.1955f],left_rotation:[0.0523f,-0.0011f,-0.2267f,0.9726f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
