# Ptéroi, animation « cri », pose 4
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,3.02358f,1.1869f],left_rotation:[-0.293f,0f,0f,0.9561f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0125f,2.48258f,2.2846f],left_rotation:[-0.2924f,0f,0f,0.9563f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.1728f,1.11748f,-0.7777f],left_rotation:[-0.2234f,-0.0414f,-0.1749f,0.958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.9112f,1.81608f,-1.21f],left_rotation:[-0.2215f,-0.0507f,-0.2144f,0.9499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.2397f,1.14018f,-0.789f],left_rotation:[-0.2234f,0.0414f,0.1749f,0.958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.8943f,1.80888f,-1.2064f],left_rotation:[-0.2215f,0.0507f,0.2144f,0.9499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
