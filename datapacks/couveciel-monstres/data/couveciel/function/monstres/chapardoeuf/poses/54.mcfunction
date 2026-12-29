# Chapardœuf, animation « idle », pose 8
scoreboard players set @s moteur.pose 55
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.4597f,-1.35005f,0.1721f],left_rotation:[-0.2273f,0.0256f,-0.0542f,0.972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
