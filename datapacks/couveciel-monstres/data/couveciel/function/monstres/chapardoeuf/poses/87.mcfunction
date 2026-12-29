# Chapardœuf, animation « spawn », pose 6
scoreboard players set @s moteur.pose 88
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-0.89872f,-0.4367f],left_rotation:[0.0428f,0f,0f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
