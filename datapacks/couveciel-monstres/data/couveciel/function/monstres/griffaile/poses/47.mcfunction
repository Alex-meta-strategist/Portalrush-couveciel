# Griffaile, animation « death », pose 15
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.647f,-1.42452f,0.0688f],left_rotation:[0f,0f,-0.0176f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #minecraft:air run tp @s ~ ~-0.5 ~
