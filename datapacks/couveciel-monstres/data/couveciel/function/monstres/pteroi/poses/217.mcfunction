# Ptéroi, animation « walk », pose 16
scoreboard players set @s moteur.pose 218
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.2137f,0.8767f,0.4465f],left_rotation:[0.0851f,0.0187f,-0.171f,0.9814f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.2539f,1.4318f,0.4828f],left_rotation:[0.0867f,0.0088f,-0.0564f,0.9946f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.2666f,1.1897f,0.4514f],left_rotation:[0.0859f,-0.015f,0.2141f,0.9729f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[5.1527f,1.8885f,0.4823f],left_rotation:[0.0871f,-0.0049f,0.1003f,0.9911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
