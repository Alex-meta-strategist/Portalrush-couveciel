# Ptéroi, animation « death », pose 4
scoreboard players set @s moteur.pose 37
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.0668f,3.18097f,-0.1008f],left_rotation:[-0.499f,0.0835f,-0.1424f,0.8507f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8634f,2.62977f,1.6176f],left_rotation:[-0.238f,0.0398f,-0.1602f,0.9571f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.5023f,-1.22843f,-1.9029f],left_rotation:[-0.4203f,0.102f,-0.1619f,0.887f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.6735f,-2.36693f,1.9645f],left_rotation:[-0.1001f,0.3127f,0.757f,0.5649f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7537f,-1.73703f,0.9653f],left_rotation:[-0.2532f,-0.2089f,-0.8057f,0.493f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1763f,-2.87103f,1.955f],left_rotation:[-0.1963f,-0.2631f,-0.8997f,0.2876f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
