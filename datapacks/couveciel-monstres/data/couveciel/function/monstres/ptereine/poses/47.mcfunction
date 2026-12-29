# Ptéreine, animation « death », pose 15
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.0034f,-2.71972f,-1.9159f],left_rotation:[0.0052f,-0.0033f,-0.0347f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
