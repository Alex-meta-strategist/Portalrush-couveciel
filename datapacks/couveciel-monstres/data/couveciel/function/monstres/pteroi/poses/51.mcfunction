# Ptéroi, animation « death », pose 19
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0206f,-2.67018f,-2.0124f],left_rotation:[0.0043f,-0.0018f,-0.0348f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
