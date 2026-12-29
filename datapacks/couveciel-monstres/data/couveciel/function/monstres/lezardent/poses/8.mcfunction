# Lézardent, animation « bite », pose 8
scoreboard players set @s moteur.pose 9
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0315f,-1.17681f,1.3101f],left_rotation:[-0.0137f,0.0348f,0.0293f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0509f,-1.41031f,1.4108f],left_rotation:[-0.006f,0.0343f,0.0298f,0.9989f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3125f,-1.93991f,0.5f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.3125f,-1.93991f,0.5f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.3125f,-1.69181f,-0.5764f],left_rotation:[0.5613f,0f,0f,0.8276f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.3125f,-1.69181f,-0.5764f],left_rotation:[0.5613f,0f,0f,0.8276f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
