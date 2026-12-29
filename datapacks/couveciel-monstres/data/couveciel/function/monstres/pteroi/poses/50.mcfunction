# Ptéroi, animation « death », pose 18
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0064f,-2.52449f,1.2172f],left_rotation:[0.273f,-0.0384f,-0.1338f,0.9519f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-5.037f,-1.35729f,0.1281f],left_rotation:[0f,0f,-0.0175f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.4583f,-3.43519f,-0.8416f],left_rotation:[0.37f,-0.0586f,-0.145f,0.9158f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[1.4444f,-2.11669f,-0.1566f],left_rotation:[0f,0f,0.0872f,0.9962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
