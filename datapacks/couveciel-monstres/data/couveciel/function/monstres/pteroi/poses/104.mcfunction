# Ptéroi, animation « plane », pose 8
scoreboard players set @s moteur.pose 105
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-3.1365f,0.41666f,0.1955f],left_rotation:[0.0512f,-0.0107f,-0.0435f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-5.0262f,0.75836f,0.1046f],left_rotation:[0.0517f,-0.008f,-0.0957f,0.994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.8935f,-1.76964f,0.1047f],left_rotation:[0.0521f,-0.005f,-0.1529f,0.9869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
