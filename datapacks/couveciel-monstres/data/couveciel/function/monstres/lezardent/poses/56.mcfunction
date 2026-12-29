# Lézardent, animation « menace », pose 5
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0058f,-1.14053f,0.7417f],left_rotation:[-0.2761f,-0.0395f,-0.0208f,0.9601f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0953f,-0.79953f,1.1745f],left_rotation:[-0.1936f,-0.0989f,-0.0373f,0.9754f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1398f,-1.08013f,1.3392f],left_rotation:[0.0364f,-0.1049f,-0.0123f,0.9937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4595f,-0.93483f,0.6399f],left_rotation:[-0.2799f,-0.1617f,-0.0262f,0.9459f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4442f,-0.96673f,0.8314f],left_rotation:[-0.2736f,-0.0284f,-0.065f,0.9592f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
