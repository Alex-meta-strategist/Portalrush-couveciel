# Chapardœuf, animation « walk », pose 11
scoreboard players set @s moteur.pose 93
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3366f,-1.11856f,1.0505f],left_rotation:[-0.2878f,0.0828f,-0.0479f,0.9529f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
