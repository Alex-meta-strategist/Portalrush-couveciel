# Griffaile, animation « death », pose 11
scoreboard players set @s moteur.pose 44
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.0618f,-2.02496f,1.4821f],left_rotation:[0.2996f,-0.0073f,-0.2677f,0.9157f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2886f,-2.70376f,1.6066f],left_rotation:[0.4328f,-0.0416f,-0.2635f,0.8611f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-2.6498f,-1.43576f,0.0666f],left_rotation:[-0.0039f,0.0001f,-0.0107f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #minecraft:air run tp @s ~ ~-0.5 ~
