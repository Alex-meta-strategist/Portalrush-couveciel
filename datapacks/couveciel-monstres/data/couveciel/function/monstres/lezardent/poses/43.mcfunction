# Lézardent, animation « idle », pose 4
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.1085f,-1.46306f,1.3961f],left_rotation:[0.01f,0.0787f,0.0003f,0.9968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
