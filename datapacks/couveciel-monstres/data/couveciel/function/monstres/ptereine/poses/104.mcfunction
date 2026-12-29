# Ptéreine, animation « plane », pose 10
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-4.7817f,-0.45444f,0.0369f],left_rotation:[0.051f,-0.0115f,0.0192f,0.9984f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
