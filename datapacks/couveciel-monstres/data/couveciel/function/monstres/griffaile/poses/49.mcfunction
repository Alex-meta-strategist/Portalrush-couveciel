# Griffaile, animation « death », pose 17
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0427f,-2.0468f,1.481f],left_rotation:[0.3236f,-0.0139f,-0.2646f,0.9083f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.3149f,-2.7028f,1.5756f],left_rotation:[0.4469f,-0.0506f,-0.2601f,0.8545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[1.7534f,-1.799f,0.1125f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[2.7168f,-1.7978f,0.0688f],left_rotation:[0f,0f,-0.0523f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.79 ~ #minecraft:air run tp @s ~ ~-0.5 ~
