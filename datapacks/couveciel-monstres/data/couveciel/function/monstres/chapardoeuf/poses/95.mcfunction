# Chapardœuf, animation « walk », pose 4
scoreboard players set @s moteur.pose 96
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4276f,-0.94233f,-0.0064f],left_rotation:[0.2918f,-0.0543f,-0.0584f,0.9531f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5728f,-1.70583f,0.4256f],left_rotation:[0.1905f,-0.0351f,-0.0676f,0.9787f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5462f,-1.72343f,0.6531f],left_rotation:[-0.3143f,-0.0357f,0.1547f,0.9359f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1322f,-1.51483f,0.1582f],left_rotation:[-0.5387f,0.0483f,-0.0124f,0.841f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1449f,-1.75623f,0.2702f],left_rotation:[0.0968f,0.0288f,-0.042f,0.994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
