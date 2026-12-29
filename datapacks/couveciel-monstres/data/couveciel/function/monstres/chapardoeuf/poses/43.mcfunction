# Chapardœuf, animation « gourdin », pose 9
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4117f,-0.96826f,0.2732f],left_rotation:[-0.0294f,0.1042f,-0.0563f,0.9925f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4413f,-1.41746f,0.4091f],left_rotation:[-0.2165f,0.1122f,-0.0349f,0.9692f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3705f,-1.60466f,0.9649f],left_rotation:[0.0495f,0.0961f,-0.0576f,0.9925f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8078f,-1.74076f,0.576f],left_rotation:[-0.1447f,0.1481f,0.3736f,0.9042f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1009f,-0.80236f,-0.2916f],left_rotation:[0.0768f,0.1533f,-0.0992f,0.9802f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
