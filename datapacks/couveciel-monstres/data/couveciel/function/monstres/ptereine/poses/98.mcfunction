# Ptéreine, animation « plane », pose 4
scoreboard players set @s moteur.pose 99
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.9569f,0.4942f,0.2187f],left_rotation:[0.0512f,-0.0109f,-0.0688f,0.9963f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
