# Griffaile, animation « cri », pose 12
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7928f,-1.37644f,0.7976f],left_rotation:[-0.2372f,0.1741f,0.649f,0.7016f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.8582f,-2.23374f,1.3169f],left_rotation:[-0.2204f,0.1948f,0.7099f,0.64f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
