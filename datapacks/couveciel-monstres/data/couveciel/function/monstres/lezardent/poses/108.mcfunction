# Lézardent, animation « walk », pose 10
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.2436f,-1.5201f,-2.0087f],left_rotation:[-0.0123f,0.0371f,0.062f,0.9973f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
