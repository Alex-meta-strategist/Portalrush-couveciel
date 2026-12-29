# Lézardent, animation « bite », pose 7
scoreboard players set @s moteur.pose 8
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1431f,-1.23792f,1.4173f],left_rotation:[-0.014f,-0.1517f,-0.1344f,0.9791f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.2311f,-1.46192f,1.5182f],left_rotation:[-0.0281f,-0.1494f,-0.137f,0.9788f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3467f,-1.11692f,1.1236f],left_rotation:[-0.0403f,0.5145f,-0.0242f,0.8562f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3467f,-1.11692f,1.1236f],left_rotation:[-0.0403f,-0.5145f,0.0242f,0.8562f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
