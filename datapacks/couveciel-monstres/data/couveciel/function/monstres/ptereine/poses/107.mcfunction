# Ptéreine, animation « plane », pose 13
scoreboard players set @s moteur.pose 108
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.251f,0.07149f,-0.1269f],left_rotation:[0.0517f,-0.0081f,-0.0568f,0.997f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.0106f,0.10409f,0.2178f],left_rotation:[0.0515f,-0.0093f,-0.0323f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-4.7747f,0.38199f,0.117f],left_rotation:[0.0519f,-0.0066f,-0.0845f,0.995f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.7558f,-1.66391f,0.1169f],left_rotation:[0.0522f,-0.0044f,-0.1262f,0.9906f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
