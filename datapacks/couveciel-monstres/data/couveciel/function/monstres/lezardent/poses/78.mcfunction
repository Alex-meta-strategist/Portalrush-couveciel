# Lézardent, animation « pounce_land », pose 4
scoreboard players set @s moteur.pose 79
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-1.61731f,-1.4427f],left_rotation:[-0.1255f,0f,0f,0.9921f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
