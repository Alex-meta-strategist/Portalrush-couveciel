# Griffaile, animation « cri », pose 17
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7429f,-0.67769f,0.0915f],left_rotation:[0.0026f,-0.0045f,-0.0088f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7699f,-0.61859f,0.0275f],left_rotation:[0.0024f,-0.0052f,-0.0099f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7723f,-0.67919f,0.0908f],left_rotation:[0.0024f,0.0052f,0.0081f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7582f,-0.62139f,0.0275f],left_rotation:[0.0023f,0.0058f,0.0091f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
