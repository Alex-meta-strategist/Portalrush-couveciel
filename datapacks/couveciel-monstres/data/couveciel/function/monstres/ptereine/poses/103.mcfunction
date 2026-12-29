# Ptéreine, animation « plane », pose 9
scoreboard players set @s moteur.pose 104
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.0041f,-0.37335f,0.1737f],left_rotation:[0.0503f,-0.0142f,0.0718f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[2.874f,-1.59725f,0.1721f],left_rotation:[0.0522f,0.0038f,-0.2712f,0.9611f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[4.4523f,-2.36965f,0.0355f],left_rotation:[0.0524f,0.001f,-0.2205f,0.974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
