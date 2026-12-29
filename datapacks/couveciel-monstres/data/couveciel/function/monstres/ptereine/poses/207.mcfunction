# Ptéreine, animation « walk », pose 10
scoreboard players set @s moteur.pose 208
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0145f,-0.0824f,-1.8664f],left_rotation:[0.1449f,0.0035f,0.019f,0.9893f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.6715f,-1.7236f,-0.0023f],left_rotation:[0.0828f,-0.0264f,0.3239f,0.9421f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.4389f,-2.5825f,-0.2381f],left_rotation:[0.0858f,-0.0138f,0.1805f,0.9797f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7983f,-1.6181f,-0.0071f],left_rotation:[0.0827f,0.0284f,-0.3027f,0.9491f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.5627f,-2.3765f,-0.2392f],left_rotation:[0.086f,0.0158f,-0.1587f,0.9835f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
