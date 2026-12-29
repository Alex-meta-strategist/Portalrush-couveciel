# Lézardent, animation « fouet », pose 11
scoreboard players set @s moteur.pose 39
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,-1.33261f,0.75f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.0845f,-1.36151f,-0.979f],left_rotation:[0.0009f,-0.1726f,0.0216f,0.9847f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os15] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.414f,-1.44121f,-1.3548f],left_rotation:[-0.0124f,-0.5f,0.0406f,0.865f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.7618f,-1.45611f,-1.7889f],left_rotation:[0.0359f,-0.153f,0.1384f,0.9778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os23] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3125f,-1.84221f,-0.6171f],left_rotation:[-0.1736f,0f,0f,0.9848f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os24] run data merge entity @s {start_interpolation:0,interpolation_duration:2,transformation:{translation:[0.3125f,-1.93961f,-0.5312f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
