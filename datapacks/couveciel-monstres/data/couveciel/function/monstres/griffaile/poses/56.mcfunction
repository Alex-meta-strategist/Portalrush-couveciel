# Griffaile, animation « idle », pose 3
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7533f,-0.48743f,-0.1849f],left_rotation:[-0.1197f,-0.0219f,-0.2231f,0.9672f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7683f,-0.85073f,0.1022f],left_rotation:[-0.1193f,0.0239f,0.1556f,0.9803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.6923f,-1.29243f,0.176f],left_rotation:[-0.1117f,0.0485f,0.3586f,0.9255f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7287f,-0.55533f,-0.1849f],left_rotation:[-0.1189f,0.0274f,0.1789f,0.9763f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7522f,-1.00253f,0.1054f],left_rotation:[-0.1205f,-0.0191f,-0.1949f,0.9732f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.6008f,-1.49963f,0.176f],left_rotation:[-0.1138f,-0.0441f,-0.3956f,0.9103f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
