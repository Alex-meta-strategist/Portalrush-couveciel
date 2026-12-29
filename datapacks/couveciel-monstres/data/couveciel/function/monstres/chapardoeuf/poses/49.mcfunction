# Chapardœuf, animation « idle », pose 3
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.5233f,-1.549f,0.6732f],left_rotation:[0.0424f,0.0078f,-0.0742f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
