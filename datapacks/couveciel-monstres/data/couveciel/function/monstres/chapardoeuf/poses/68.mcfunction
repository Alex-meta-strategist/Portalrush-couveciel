# Chapardœuf, animation « ramasse », pose 8
scoreboard players set @s moteur.pose 69
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.70851f,0.7194f],left_rotation:[0.3124f,0f,0f,0.9499f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.365f,-1.84501f,1.0227f],left_rotation:[-0.0083f,-0.1338f,0.1612f,0.9778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.89321f,-0.066f],left_rotation:[0.3346f,0f,0f,0.9424f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
