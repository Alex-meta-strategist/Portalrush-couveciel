# Chapardœuf, animation « death », pose 9
scoreboard players set @s moteur.pose 10
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.613f,-2.1624f,0.167f],left_rotation:[0.1103f,-0.1134f,-0.0628f,0.9854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.375 ~ #minecraft:air run tp @s ~ ~-0.5 ~
