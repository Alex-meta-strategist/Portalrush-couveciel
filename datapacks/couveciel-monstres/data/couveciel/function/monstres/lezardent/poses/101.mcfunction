# Lézardent, animation « walk », pose 3
scoreboard players set @s moteur.pose 102
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3134f,-1.75077f,0.4503f],left_rotation:[-0.5285f,0.0577f,-0.0421f,0.8459f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.3159f,-1.88687f,0.6644f],left_rotation:[-0.0834f,-0.0014f,-0.0001f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.297f,-1.49477f,-2.0624f],left_rotation:[0.0087f,-0.0752f,-0.0841f,0.9936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
