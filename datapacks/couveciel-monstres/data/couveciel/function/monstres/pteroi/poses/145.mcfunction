# Ptéroi, animation « rafale », pose 7
scoreboard players set @s moteur.pose 146
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,2.88687f,1.7081f],left_rotation:[-0.0338f,0f,0f,0.9994f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0125f,1.86817f,2.3847f],left_rotation:[-0.0335f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1116f,-1.33943f,-0.0068f],left_rotation:[-0.1351f,0.0873f,0.7535f,0.6375f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3356f,-0.12273f,0.3857f],left_rotation:[-0.7286f,0f,0f,0.6849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1008f,-1.40643f,0.0157f],left_rotation:[-0.1351f,-0.0873f,-0.7535f,0.6375f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3294f,-0.12273f,0.3857f],left_rotation:[-0.7286f,0f,0f,0.6849f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
