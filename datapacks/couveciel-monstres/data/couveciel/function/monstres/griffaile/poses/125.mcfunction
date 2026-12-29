# Griffaile, animation « rafale », pose 16
scoreboard players set @s moteur.pose 126
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.20863f,1.3354f],left_rotation:[0f,0f,0f,1f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.6688f,-0.90043f,-0.0869f],left_rotation:[0f,0f,0.3256f,0.9455f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.2699f,-1.64003f,0.1125f],left_rotation:[0f,0f,0.4772f,0.8788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-1.7669f,-2.49663f,0.0688f],left_rotation:[0f,0f,0.5757f,0.8176f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.6688f,-0.90043f,-0.0869f],left_rotation:[0f,0f,-0.3256f,0.9455f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.2886f,-1.66883f,0.1125f],left_rotation:[0f,0f,-0.4772f,0.8788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[1.7669f,-2.49663f,0.0688f],left_rotation:[0f,0f,-0.5757f,0.8176f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
