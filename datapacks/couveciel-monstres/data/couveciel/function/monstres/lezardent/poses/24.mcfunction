# Lézardent, animation « death », pose 14
scoreboard players set @s moteur.pose 25
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.147f,-1.73135f,-1.5195f],left_rotation:[-0.065f,0.0052f,0.7031f,0.7081f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2895f,-1.67055f,-2.0817f],left_rotation:[0.0321f,-0.18f,0.6958f,0.6946f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.271 ~ #minecraft:air run tp @s ~ ~-0.5 ~
