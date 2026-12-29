# Lézardent, animation « fouet », pose 10
scoreboard players set @s moteur.pose 38
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.5327f,-1.44432f,-1.363f],left_rotation:[-0.0203f,-0.4292f,0.0424f,0.902f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7981f,-1.52902f,-1.9074f],left_rotation:[-0.0165f,-0.0061f,0.3469f,0.9377f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3125f,-1.50472f,-0.4842f],left_rotation:[-0.0843f,0f,0f,0.9964f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3125f,-1.69152f,-0.5764f],left_rotation:[0.5613f,0f,0f,0.8276f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
