# Chapardœuf, animation « death », pose 15
scoreboard players set @s moteur.pose 16
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0044f,-1.67444f,1.3965f],left_rotation:[0.5982f,-0.2741f,-0.2808f,0.6987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5107f,-1.61604f,1.5387f],left_rotation:[-0.7466f,-0.2257f,-0.3926f,0.4874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1925f,-1.85694f,-0.2476f],left_rotation:[0.8449f,-0.0276f,-0.055f,0.5313f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1833f,-1.85604f,-0.266f],left_rotation:[0.8441f,-0.0479f,0.0148f,0.5338f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
