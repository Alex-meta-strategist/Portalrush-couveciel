# Chapardœuf, animation « idle », pose 7
scoreboard players set @s moteur.pose 54
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.4729f,-1.41966f,0.7548f],left_rotation:[-0.0455f,0.0189f,-0.0638f,0.9967f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
