# Lézardent, animation « walk », pose 7
scoreboard players set @s moteur.pose 106
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0559f,-1.29433f,1.3159f],left_rotation:[0.0277f,0.0002f,-0.0012f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.0564f,-1.53043f,1.3967f],left_rotation:[0.0277f,0.0002f,-0.0012f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3316f,-1.59973f,0.3736f],left_rotation:[0.1541f,-0.0347f,0.0536f,0.986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3137f,-1.82273f,0.4133f],left_rotation:[-0.3387f,-0.0556f,0.0313f,0.9387f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.2925f,-1.53073f,0.3433f],left_rotation:[0.5654f,-0.0104f,0.0634f,0.8223f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1575f,-1.52433f,-1.9871f],left_rotation:[0.0142f,0.4952f,0.0177f,0.8685f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
