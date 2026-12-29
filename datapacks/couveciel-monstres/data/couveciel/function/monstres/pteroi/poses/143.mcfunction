# Ptéroi, animation « rafale », pose 5
scoreboard players set @s moteur.pose 144
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,2.93405f,1.658f],left_rotation:[-0.0382f,0f,0f,0.9993f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0125f,1.92145f,2.3434f],left_rotation:[-0.0379f,0f,0f,0.9993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0732f,-1.31575f,-0.0053f],left_rotation:[-0.1359f,0.0929f,0.7608f,0.6278f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6082f,-3.06705f,0.5438f],left_rotation:[-0.1196f,0.1136f,0.8536f,0.4941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3356f,-0.07485f,0.378f],left_rotation:[-0.7381f,0f,0f,0.6747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0607f,-1.38235f,0.0179f],left_rotation:[-0.1359f,-0.0929f,-0.7608f,0.6278f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6172f,-3.05175f,0.5379f],left_rotation:[-0.1196f,-0.1136f,-0.8536f,0.4941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3294f,-0.07485f,0.378f],left_rotation:[-0.7381f,0f,0f,0.6747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
