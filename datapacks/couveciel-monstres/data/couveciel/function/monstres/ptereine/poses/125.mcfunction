# Ptéreine, animation « pounce_land », pose 8
scoreboard players set @s moteur.pose 126
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.1844f,-0.14593f,0.156f],left_rotation:[-0.0001f,-0.0088f,-0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.0739f,-0.07243f,-0.0002f],left_rotation:[-0.0009f,-0.0109f,-0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.2296f,-0.14603f,0.1546f],left_rotation:[-0.0001f,0.0088f,0.0043f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[5.0941f,-0.07263f,-0.0009f],left_rotation:[-0.0009f,0.0109f,0.0067f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
