# Lézardent, animation « idle », pose 10
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.0359f,-1.2173f,1.313f],left_rotation:[-0.0028f,-0.0381f,-0.0173f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
