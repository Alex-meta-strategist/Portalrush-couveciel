# Lézardent, animation « death », pose 8
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3204f,-1.78641f,1.0646f],left_rotation:[0.0708f,0.4764f,0.3124f,0.8188f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3105f,-1.48261f,1.1539f],left_rotation:[0.309f,-0.4993f,0.0841f,0.8051f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.271 ~ #minecraft:air run tp @s ~ ~-0.5 ~
