# Lézardent, animation « idle », pose 3
scoreboard players set @s moteur.pose 43
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:21,transformation:{translation:[0.0913f,-1.23767f,1.3092f],left_rotation:[0.0119f,0.0788f,0.0049f,0.9968f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
