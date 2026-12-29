# Chapardœuf, animation « idle », pose 9
scoreboard players set @s moteur.pose 56
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.5351f,-1.74114f,0.5317f],left_rotation:[-0.2744f,-0.0115f,0.0567f,0.9599f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
