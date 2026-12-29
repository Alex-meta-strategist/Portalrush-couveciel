# Ptéroi, animation « plane », pose 13
scoreboard players set @s moteur.pose 110
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.2993f,0.28241f,-0.1159f],left_rotation:[0.0517f,-0.0081f,-0.0568f,0.997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.1553f,0.29221f,0.2071f],left_rotation:[0.0515f,-0.0093f,-0.0323f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-5.0561f,0.59171f,0.1193f],left_rotation:[0.0519f,-0.0066f,-0.0845f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.9974f,-1.56489f,0.1194f],left_rotation:[0.0522f,-0.0044f,-0.1262f,0.9906f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
