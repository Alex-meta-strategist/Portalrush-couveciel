# Ptéroi, animation « pounce_land », pose 8
scoreboard players set @s moteur.pose 129
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0167f,-0.3049f,-2.0125f],left_rotation:[-0.0015f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.3376f,0.0273f,0.1424f],left_rotation:[-0.0001f,-0.0088f,-0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.373f,0.1086f,-0.0051f],left_rotation:[-0.0009f,-0.0109f,-0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.4127f,0.0271f,0.14f],left_rotation:[-0.0001f,0.0088f,0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[5.3528f,0.1087f,-0.0043f],left_rotation:[-0.0009f,0.0109f,0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
