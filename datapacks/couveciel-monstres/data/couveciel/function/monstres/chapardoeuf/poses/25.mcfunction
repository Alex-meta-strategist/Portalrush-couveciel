# Chapardœuf, animation « fronde », pose 5
scoreboard players set @s moteur.pose 26
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7637f,-0.59024f,-0.6128f],left_rotation:[-0.2074f,0.1224f,0.8512f,0.4663f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2571f,-0.38324f,-0.6996f],left_rotation:[-0.1578f,0.2746f,0.8704f,0.3769f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3252f,-0.83194f,-0.1462f],left_rotation:[0.0472f,0.6153f,-0.0436f,0.7857f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
