# Ptéreine, animation « plane », pose 15
scoreboard players set @s moteur.pose 110
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.2345f,0.15561f,-0.1342f],left_rotation:[0.0511f,-0.0113f,-0.0323f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.999f,0.14511f,0.2062f],left_rotation:[0.0513f,-0.0106f,-0.0349f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.7545f,0.48511f,0.1164f],left_rotation:[0.0519f,-0.0068f,-0.097f,0.9939f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[2.9947f,-1.31999f,0.2055f],left_rotation:[0.0523f,-0.0018f,-0.2019f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.7319f,-1.70619f,0.1163f],left_rotation:[0.0521f,-0.0051f,-0.1292f,0.9902f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
