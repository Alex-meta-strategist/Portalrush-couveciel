# Griffaile, animation « pounce_air », pose 4
scoreboard players set @s moteur.pose 91
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.46348f,1.4906f],left_rotation:[-0.0523f,0f,0f,0.9986f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-0.89568f,2.0812f],left_rotation:[0.0523f,0f,0f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9447f,-0.68508f,-0.47f],left_rotation:[0.2721f,-0.6325f,0.0747f,0.7213f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.9651f,-0.35218f,-1.2931f],left_rotation:[0.2817f,-0.7676f,0.0169f,0.5754f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.9511f,-0.67698f,-0.5028f],left_rotation:[0.2721f,0.6325f,-0.0747f,0.7213f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.9651f,-0.35218f,-1.2931f],left_rotation:[0.2817f,0.7676f,-0.0169f,0.5754f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
