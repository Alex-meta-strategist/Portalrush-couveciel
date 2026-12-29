# Griffaile, animation « cri », pose 16
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-0.5522f,1.9062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7311f,-0.8799f,0.1026f],left_rotation:[-0.0451f,-0.0034f,0.1033f,0.9936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7596f,-1.0793f,0.0445f],left_rotation:[-0.0455f,-0.0037f,0.1174f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7584f,-0.8376f,0.1023f],left_rotation:[-0.0458f,0.0038f,-0.0901f,0.9949f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7483f,-0.9993f,0.0445f],left_rotation:[-0.0463f,0.0041f,-0.1041f,0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
