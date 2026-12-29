# Ptéreine, animation « death », pose 13
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0785f,-2.57724f,2.6743f],left_rotation:[0.3118f,-0.0117f,-0.2521f,0.916f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5102f,-3.75024f,2.897f],left_rotation:[0.4309f,-0.0451f,-0.2484f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.2853f,-2.03014f,-0.1631f],left_rotation:[0f,0f,-0.1503f,0.9886f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.3562f,-2.21774f,-0.1631f],left_rotation:[0f,0f,0.0809f,0.9967f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[3.1535f,-2.15724f,0.215f],left_rotation:[0f,0f,0.0008f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.9075f,-2.15474f,0.125f],left_rotation:[0f,0f,-0.0515f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4198f,-4.20894f,-1.2664f],left_rotation:[0.3682f,0.0279f,0.0704f,0.9267f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
