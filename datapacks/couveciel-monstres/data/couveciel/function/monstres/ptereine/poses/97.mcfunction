# Ptéreine, animation « plane », pose 3
scoreboard players set @s moteur.pose 98
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-4.7037f,0.84779f,0.1067f],left_rotation:[0.0515f,-0.0094f,-0.1058f,0.993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[2.9799f,-1.26721f,0.2129f],left_rotation:[0.0523f,-0.0028f,-0.2311f,0.9715f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.434f,-2.24891f,0.0701f],left_rotation:[0.0522f,-0.0033f,-0.234f,0.9708f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
