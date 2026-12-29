# Ptéroi, animation « death », pose 12
scoreboard players set @s moteur.pose 45
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2231f,-2.47365f,3.4418f],left_rotation:[0.298f,-0.0087f,-0.2588f,0.9188f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.554f,-3.76315f,3.0698f],left_rotation:[0.4281f,-0.044f,-0.2549f,0.8659f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.0154f,-2.74335f,-2.0136f],left_rotation:[-0.0269f,0.0159f,-0.0349f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[1.4453f,-2.13485f,-0.16f],left_rotation:[-0.003f,0.0003f,0.0856f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3241f,-3.51055f,-0.8349f],left_rotation:[0.3647f,0.0266f,0.0674f,0.9283f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
