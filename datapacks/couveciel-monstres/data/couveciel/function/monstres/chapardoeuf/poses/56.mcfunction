# Chapardœuf, animation « idle », pose 10
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:19,transformation:{translation:[-0.0028f,-0.22613f,0.1151f],left_rotation:[0.0176f,-0.0555f,-0.0038f,0.9983f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
