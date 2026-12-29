# Chapardœuf, animation « spawn », pose 8
scoreboard players set @s moteur.pose 90
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1562f,-1.58209f,0.0658f],left_rotation:[-0.2157f,0f,0f,0.9765f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[-0.1562f,-2.01249f,0.0875f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1562f,-1.58769f,0.0522f],left_rotation:[-0.1693f,0f,0f,0.9856f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1562f,-1.87519f,0.0286f],left_rotation:[0.2561f,0f,0f,0.9667f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.1562f,-2.01249f,0.0375f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
