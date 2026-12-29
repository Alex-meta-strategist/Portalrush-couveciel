# Ptéroi, animation « cri », pose 17
scoreboard players set @s moteur.pose 31
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,1.32781f,3.0295f],left_rotation:[0.0028f,-0.0004f,0.0003f,1f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.3018f,0.04791f,0.1617f],left_rotation:[0.0026f,-0.0045f,-0.0088f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.2723f,0.16291f,0.0467f],left_rotation:[0.0024f,-0.0052f,-0.0099f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.364f,0.04511f,0.1603f],left_rotation:[0.0024f,0.0052f,0.0081f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[5.2309f,0.15731f,0.0471f],left_rotation:[0.0023f,0.0058f,0.0091f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
