# Chapardœuf, animation « walk », pose 5
scoreboard players set @s moteur.pose 97
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4829f,-1.38952f,-0.1676f],left_rotation:[0.0907f,-0.0405f,-0.0681f,0.9927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.158f,-2.02252f,0.3573f],left_rotation:[-0.0751f,-0.0018f,-0.0002f,0.9972f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
