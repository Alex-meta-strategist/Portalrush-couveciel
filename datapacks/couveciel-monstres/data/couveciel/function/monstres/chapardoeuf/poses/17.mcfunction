# Chapardœuf, animation « death », pose 17
scoreboard players set @s moteur.pose 18
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0721f,-1.23492f,0.7162f],left_rotation:[0.6747f,-0.0591f,-0.0503f,0.734f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
