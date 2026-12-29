# Ptéreine, animation « death », pose 14
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os0] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0049f,-2.64773f,0.0062f],left_rotation:[0f,0f,-0.0349f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0358f,-2.46823f,1.2093f],left_rotation:[0.2694f,-0.0367f,-0.13f,0.9535f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-4.7602f,-1.47153f,0.125f],left_rotation:[0f,0f,-0.0179f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.4173f,-3.45763f,-0.783f],left_rotation:[0.3682f,-0.0566f,-0.1412f,0.9172f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.647f,-4.12343f,-1.2733f],left_rotation:[0.3682f,-0.0566f,-0.1412f,0.9172f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.335f,-3.50443f,-0.783f],left_rotation:[0.3713f,0.0308f,0.0769f,0.9248f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
