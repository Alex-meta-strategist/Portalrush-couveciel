# Ptéreine, animation « plane », pose 7
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-2.9927f,0.22263f,0.2068f],left_rotation:[0.0512f,-0.0107f,-0.0435f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.6571f,-1.85887f,0.103f],left_rotation:[0.0521f,-0.005f,-0.1529f,0.9869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
