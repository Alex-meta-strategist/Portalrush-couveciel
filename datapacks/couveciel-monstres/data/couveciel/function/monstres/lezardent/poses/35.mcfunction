# Lézardent, animation « fouet », pose 8
scoreboard players set @s moteur.pose 36
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2697f,-1.17044f,1.2063f],left_rotation:[0f,-0.6505f,0f,0.7595f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3298f,-1.36264f,-0.9357f],left_rotation:[-0.0037f,-0.4257f,0.0436f,0.9038f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5946f,-1.44834f,-1.4536f],left_rotation:[0.0089f,-0.0897f,-0.0168f,0.9958f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3511f,-1.46534f,-1.9507f],left_rotation:[0.0743f,0.5087f,0.0339f,0.8571f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os19] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3125f,-1.84224f,-0.6171f],left_rotation:[-0.1736f,0f,0f,0.9848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os20] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.3125f,-1.93964f,-0.5312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
