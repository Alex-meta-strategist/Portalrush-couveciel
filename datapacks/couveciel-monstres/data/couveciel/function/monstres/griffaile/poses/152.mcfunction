# Griffaile, animation « serres », pose 13
scoreboard players set @s moteur.pose 153
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3151f,-1.71616f,0.1722f],left_rotation:[0.0094f,0.015f,0.4862f,0.8737f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.8713f,-2.66926f,0.1877f],left_rotation:[0.0113f,0.0179f,0.5839f,0.8115f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3356f,-1.74776f,0.1741f],left_rotation:[0.0094f,-0.015f,-0.4862f,0.8737f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.8713f,-2.66926f,0.1877f],left_rotation:[0.0113f,-0.0179f,-0.5839f,0.8115f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
