# Griffaile, animation « pounce_land », pose 8
scoreboard players set @s moteur.pose 100
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-0.21179f,1.3482f],left_rotation:[0.0015f,0f,0f,1f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7618f,-0.69289f,0.0799f],left_rotation:[-0.0001f,-0.0088f,-0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.8226f,-0.65159f,-0.0009f],left_rotation:[-0.0009f,-0.0109f,-0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7979f,-0.69299f,0.0788f],left_rotation:[-0.0001f,0.0088f,0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.8226f,-0.65159f,-0.0009f],left_rotation:[-0.0009f,0.0109f,0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
