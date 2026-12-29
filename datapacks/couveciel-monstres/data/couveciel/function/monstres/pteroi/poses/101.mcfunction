# Ptéroi, animation « plane », pose 5
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.0991f,0.70253f,0.208f],left_rotation:[0.0512f,-0.0109f,-0.0688f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.9165f,-1.69557f,0.1213f],left_rotation:[0.0519f,-0.0063f,-0.1571f,0.9862f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
