# Chapardœuf, animation « idle », pose 4
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[-0.4905f,-1.36149f,0.1656f],left_rotation:[-0.1865f,0.0319f,-0.0763f,0.979f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
