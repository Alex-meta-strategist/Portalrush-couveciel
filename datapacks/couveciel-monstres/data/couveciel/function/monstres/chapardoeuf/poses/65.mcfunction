# Chapardœuf, animation « ramasse », pose 5
scoreboard players set @s moteur.pose 66
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-1.26804f,0.2693f],left_rotation:[0.3337f,0f,0f,0.9427f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3018f,-1.72424f,0.5466f],left_rotation:[-0.2382f,-0.1355f,0.0905f,0.9574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4534f,-1.73524f,1.1919f],left_rotation:[-0.1079f,-0.0768f,0.0649f,0.9891f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3929f,-1.53264f,0.8087f],left_rotation:[-0.4905f,0.2075f,-0.0774f,0.8428f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
