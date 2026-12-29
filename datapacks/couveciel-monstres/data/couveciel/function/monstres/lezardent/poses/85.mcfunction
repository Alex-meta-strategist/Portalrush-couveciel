# Lézardent, animation « pounce_land », pose 11
scoreboard players set @s moteur.pose 86
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.70484f,-2.0642f],left_rotation:[-0.2164f,0f,0f,0.9763f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
