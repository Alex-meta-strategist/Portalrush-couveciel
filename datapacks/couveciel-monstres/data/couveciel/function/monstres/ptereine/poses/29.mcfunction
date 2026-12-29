# Ptéreine, animation « cri », pose 16
scoreboard players set @s moteur.pose 30
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0233f,0.9501f,2.3936f],left_rotation:[-0.0298f,0.0128f,0.0071f,0.9994f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-1.3782f,-0.0528f,-0.1893f],left_rotation:[0.0058f,-0.0068f,-0.013f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.1315f,-0.4861f,0.1957f],left_rotation:[-0.0451f,-0.0034f,0.1033f,0.9936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.9638f,-0.843f,0.0801f],left_rotation:[-0.0455f,-0.0037f,0.1174f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.1612f,-0.4061f,0.1953f],left_rotation:[-0.0458f,0.0038f,-0.0901f,0.9949f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.9622f,-0.7035f,0.0799f],left_rotation:[-0.0463f,0.0041f,-0.1041f,0.9935f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
