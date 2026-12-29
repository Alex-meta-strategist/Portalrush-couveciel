# Chapardœuf, animation « death », pose 5
scoreboard players set @s moteur.pose 6
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0033f,-0.31564f,-0.0931f],left_rotation:[-0.0607f,-0.0108f,-0.0021f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6368f,-1.39774f,0.2026f],left_rotation:[-0.2972f,0.0979f,-0.2018f,0.9281f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6296f,-1.41584f,0.7733f],left_rotation:[-0.0976f,0.0538f,-0.2177f,0.9696f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4621f,-1.16474f,0.092f],left_rotation:[0.0507f,-0.0444f,0.1579f,0.9852f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6921f,-1.35514f,0.1739f],left_rotation:[-0.3348f,-0.0506f,0.2462f,0.9081f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.9604f,-1.41664f,0.5013f],left_rotation:[-0.6282f,0.0264f,0.5621f,0.5373f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.036f,-0.97694f,-0.5505f],left_rotation:[-0.0128f,0.0421f,-0.0098f,0.999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
