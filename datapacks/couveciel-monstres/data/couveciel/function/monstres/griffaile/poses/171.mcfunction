# Griffaile, animation « walk », pose 4
scoreboard players set @s moteur.pose 172
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7236f,-0.05947f,0.247f],left_rotation:[0.0858f,0.0159f,-0.2222f,0.9711f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.8102f,0.32433f,0.2621f],left_rotation:[0.0872f,0.005f,-0.0978f,0.9914f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7753f,-0.18957f,0.2494f],left_rotation:[0.0848f,-0.0194f,0.1818f,0.9795f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.859f,0.08893f,0.2621f],left_rotation:[0.0866f,-0.0085f,0.0565f,0.9946f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
