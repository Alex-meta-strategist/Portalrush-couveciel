# Chapardœuf, animation « death », pose 10
scoreboard players set @s moteur.pose 11
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6297f,-2.15769f,0.2181f],left_rotation:[0.1377f,-0.1136f,-0.0258f,0.9836f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
