# Ptéreine, animation « rafale », pose 5
scoreboard players set @s moteur.pose 141
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,2.16482f,1.1609f],left_rotation:[-0.0382f,0f,0f,0.9993f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0063f,1.64832f,2.2231f],left_rotation:[-0.0379f,0f,0f,0.9993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.0214f,-1.43988f,0.0222f],left_rotation:[-0.1359f,0.0929f,0.7608f,0.6278f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5864f,-3.07198f,0.5139f],left_rotation:[-0.1196f,0.1136f,0.8536f,0.4941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3213f,-0.25818f,0.3376f],left_rotation:[-0.7381f,0f,0f,0.6747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.0138f,-1.47998f,0.0362f],left_rotation:[-0.1359f,-0.0929f,-0.7608f,0.6278f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5773f,-3.08738f,0.5198f],left_rotation:[-0.1196f,-0.1136f,-0.8536f,0.4941f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3088f,-0.25818f,0.3376f],left_rotation:[-0.7381f,0f,0f,0.6747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
