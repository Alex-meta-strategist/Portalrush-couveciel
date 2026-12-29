# Chapardœuf, animation « ramasse », pose 4
scoreboard players set @s moteur.pose 65
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-0.72265f,0.7294f],left_rotation:[0.3177f,0f,0f,0.9482f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4073f,-1.70605f,1.3253f],left_rotation:[-0.673f,0.0473f,-0.0891f,0.7328f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0f,-0.89555f,-0.0549f],left_rotation:[0.3469f,0f,0f,0.9379f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
