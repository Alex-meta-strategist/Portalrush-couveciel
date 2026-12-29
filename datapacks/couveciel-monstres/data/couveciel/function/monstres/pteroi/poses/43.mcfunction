# Ptéroi, animation « death », pose 11
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.224f,-2.36986f,3.4523f],left_rotation:[0.2858f,-0.0048f,-0.2181f,0.9331f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3926f,-3.69376f,3.1944f],left_rotation:[0.3841f,-0.0235f,-0.2161f,0.8973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-3.1466f,-1.64376f,0.1989f],left_rotation:[-0.0078f,0.0002f,-0.0726f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-5.0449f,-1.38716f,0.1225f],left_rotation:[-0.0052f,0.0001f,-0.0083f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[3.336f,-2.03956f,0.1989f],left_rotation:[-0.0078f,0.0005f,0.0106f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[5.1595f,-2.02206f,0.1198f],left_rotation:[-0.0078f,0.0007f,-0.0589f,0.9982f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4521f,-4.34846f,-1.3131f],left_rotation:[0.3568f,0.0266f,0.0689f,0.9313f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
