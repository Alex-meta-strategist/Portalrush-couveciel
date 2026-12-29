# Ptéreine, animation « cri », pose 12
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1532f,2.25566f,1.9895f],left_rotation:[-0.1958f,0.091f,0.0118f,0.9763f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3638f,1.32296f,3.156f],left_rotation:[0.1033f,0.0904f,-0.0155f,0.9904f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1208f,-0.90484f,-1.5222f],left_rotation:[-0.285f,-0.0449f,0.0439f,0.9565f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4417f,-1.39234f,1.4516f],left_rotation:[-0.2372f,0.1741f,0.649f,0.7016f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5567f,-2.92794f,2.3678f],left_rotation:[-0.2204f,0.1948f,0.7099f,0.64f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.21f,-2.48724f,2.3784f],left_rotation:[-0.1981f,-0.2192f,-0.6331f,0.7155f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
