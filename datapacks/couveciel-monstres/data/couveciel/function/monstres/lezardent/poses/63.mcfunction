# Lézardent, animation « menace », pose 12
scoreboard players set @s moteur.pose 64
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[-0.3467f,-1.17016f,1.115f],left_rotation:[0f,0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3467f,-1.17016f,1.115f],left_rotation:[0f,-0.515f,0f,0.8572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
