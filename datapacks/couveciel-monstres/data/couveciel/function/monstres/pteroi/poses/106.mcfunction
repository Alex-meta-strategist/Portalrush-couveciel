# Ptéroi, animation « plane », pose 10
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.1471f,-0.20712f,0.161f],left_rotation:[0.0503f,-0.0142f,0.0718f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-5.0687f,-0.30562f,0.0335f],left_rotation:[0.051f,-0.0116f,0.0196f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[3.0334f,-1.50302f,0.1584f],left_rotation:[0.0522f,0.0038f,-0.2712f,0.9611f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.678f,-2.30572f,0.034f],left_rotation:[0.0524f,0.001f,-0.2205f,0.974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
