# Ptéreine, animation « cri », pose 4
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,2.10388f,0.9844f],left_rotation:[-0.293f,0f,0f,0.9561f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0063f,2.18038f,2.1635f],left_rotation:[-0.2924f,0f,0f,0.9563f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.0235f,0.90168f,-0.7236f],left_rotation:[-0.2234f,-0.0414f,-0.1749f,0.958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.6378f,1.53988f,-1.1412f],left_rotation:[-0.2215f,-0.0507f,-0.2144f,0.9499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.0639f,0.91528f,-0.7304f],left_rotation:[-0.2234f,0.0414f,0.1749f,0.958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.6548f,1.54708f,-1.1448f],left_rotation:[-0.2215f,0.0507f,0.2144f,0.9499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
