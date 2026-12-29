# Lézardent, animation « walk », pose 6
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.4112f,-1.27364f,1.1115f],left_rotation:[0.0663f,0.5f,0.0384f,0.8626f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.2819f,-1.27684f,1.1332f],left_rotation:[0.0651f,-0.5269f,-0.0405f,0.8464f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.3119f,-1.95154f,0.5208f],left_rotation:[0.009f,0.0003f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1658f,-1.46004f,-1.524f],left_rotation:[-0.0209f,-0.0712f,0.0253f,0.9969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3072f,-1.51904f,-2.0228f],left_rotation:[0.0208f,0.3583f,-0.011f,0.9333f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.3099f,-1.69924f,-0.4331f],left_rotation:[0.5133f,0.0232f,0.0105f,0.8578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
