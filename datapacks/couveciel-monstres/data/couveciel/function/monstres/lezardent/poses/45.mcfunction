# Lézardent, animation « idle », pose 6
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0048f,-1.19504f,1.3117f],left_rotation:[-0.0095f,-0.0044f,-0.0178f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
