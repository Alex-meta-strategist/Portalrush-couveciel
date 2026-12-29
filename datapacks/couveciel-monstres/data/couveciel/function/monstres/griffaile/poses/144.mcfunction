# Griffaile, animation « serres », pose 5
scoreboard players set @s moteur.pose 145
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5551f,0.35746f,-0.7658f],left_rotation:[-0.2785f,-0.0962f,-0.312f,0.9032f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.2723f,0.90966f,-1.1951f],left_rotation:[-0.2702f,-0.1175f,-0.3811f,0.8763f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.5822f,0.37496f,-0.7778f],left_rotation:[-0.2785f,0.0962f,0.312f,0.9032f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.2723f,0.90966f,-1.1951f],left_rotation:[-0.2702f,0.1175f,0.3811f,0.8763f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
