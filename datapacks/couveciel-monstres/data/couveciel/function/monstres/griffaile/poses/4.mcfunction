# Griffaile, animation « bec », pose 4
scoreboard players set @s moteur.pose 5
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.62935f,0.2533f],left_rotation:[-0.3385f,0f,0f,0.941f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.55265f,1.0009f],left_rotation:[-0.2071f,0f,0f,0.9783f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5705f,0.20665f,-0.5468f],left_rotation:[-0.172f,-0.0565f,-0.3073f,0.9342f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.3103f,0.82155f,-0.8278f],left_rotation:[-0.1673f,-0.0691f,-0.3757f,0.9089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.5982f,0.22575f,-0.5541f],left_rotation:[-0.172f,0.0565f,0.3073f,0.9342f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.3103f,0.82155f,-0.8278f],left_rotation:[-0.1673f,0.0691f,0.3757f,0.9089f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
