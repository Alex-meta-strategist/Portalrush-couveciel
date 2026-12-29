# Chapardœuf, animation « walk », pose 9
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.449f,-0.91288f,0.1359f],left_rotation:[0.0033f,0.0278f,-0.0707f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5144f,-1.48128f,0.8247f],left_rotation:[-0.011f,0.0288f,-0.0702f,0.9971f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4454f,-1.61778f,0.6111f],left_rotation:[-0.6045f,-0.0792f,-0.0698f,0.7895f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1477f,-1.74838f,0.1354f],left_rotation:[0.4252f,0.0025f,0.0328f,0.9045f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
