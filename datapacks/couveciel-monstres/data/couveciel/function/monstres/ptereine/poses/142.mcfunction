# Ptéreine, animation « rafale », pose 7
scoreboard players set @s moteur.pose 143
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,2.12394f,1.2044f],left_rotation:[-0.0338f,0f,0f,0.9994f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0063f,1.59804f,2.262f],left_rotation:[-0.0335f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0583f,-1.46216f,0.0203f],left_rotation:[-0.1351f,0.0873f,0.7535f,0.6375f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3213f,-0.30276f,0.3445f],left_rotation:[-0.7286f,0f,0f,0.6849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0518f,-1.50256f,0.0339f],left_rotation:[-0.1351f,-0.0873f,-0.7535f,0.6375f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3088f,-0.30276f,0.3445f],left_rotation:[-0.7286f,0f,0f,0.6849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
