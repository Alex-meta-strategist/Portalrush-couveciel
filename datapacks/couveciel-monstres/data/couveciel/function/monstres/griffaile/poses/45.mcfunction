# Griffaile, animation « death », pose 13
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.0476f,-2.02784f,1.4827f],left_rotation:[0.3118f,-0.0117f,-0.2521f,0.916f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.2882f,-2.68724f,1.6024f],left_rotation:[0.4309f,-0.0451f,-0.2484f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[1.7554f,-1.80974f,0.1125f],left_rotation:[0f,0f,0.0008f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[2.7188f,-1.80694f,0.0688f],left_rotation:[0f,0f,-0.0515f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #minecraft:air run tp @s ~ ~-0.5 ~
