# Ptéroi, animation « cri », pose 9
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.038f,-0.67997f,-1.4542f],left_rotation:[-0.2751f,0.0483f,0.0041f,0.9602f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.593f,-0.42597f,1.2275f],left_rotation:[-0.2445f,0.1452f,0.3686f,0.885f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.9556f,-1.56677f,1.9925f],left_rotation:[-0.2401f,0.152f,0.3931f,0.8745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.414f,-0.96457f,1.2589f],left_rotation:[-0.2577f,-0.1207f,-0.4543f,0.8442f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.4711f,-2.28017f,1.9839f],left_rotation:[-0.254f,-0.1279f,-0.4776f,0.8313f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
