# Lézardent, animation « menace », pose 9
scoreboard players set @s moteur.pose 61
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0401f,-1.04639f,1.2886f],left_rotation:[-0.0724f,0.0327f,0.0135f,0.9967f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0f,-1.43859f,1.4062f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.4801f,-0.94699f,0.7706f],left_rotation:[-0.2111f,-0.0086f,0.0491f,0.9762f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
