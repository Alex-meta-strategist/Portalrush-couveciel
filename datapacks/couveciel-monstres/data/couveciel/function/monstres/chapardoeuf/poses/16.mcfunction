# Chapardœuf, animation « death », pose 16
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0071f,-1.64133f,1.3892f],left_rotation:[0.5823f,-0.2635f,-0.2765f,0.7177f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.5055f,-1.67223f,1.5023f],left_rotation:[-0.6712f,-0.3026f,-0.3868f,0.5553f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.1938f,-1.87913f,-0.3768f],left_rotation:[0.6428f,0f,0f,0.7661f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1937f,-1.87903f,-0.3951f],left_rotation:[0.6428f,0f,0f,0.766f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
