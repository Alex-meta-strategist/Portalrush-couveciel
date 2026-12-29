# Ptéroi, animation « plane », pose 4
scoreboard players set @s moteur.pose 101
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-4.9812f,1.08402f,0.1084f],left_rotation:[0.0515f,-0.0094f,-0.1058f,0.993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[3.1461f,-1.15468f,0.2015f],left_rotation:[0.0523f,-0.0028f,-0.2311f,0.9715f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
