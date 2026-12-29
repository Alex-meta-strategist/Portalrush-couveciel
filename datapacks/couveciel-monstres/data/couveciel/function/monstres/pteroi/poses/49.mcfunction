# Ptéroi, animation « death », pose 17
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.1824f,-2.5618f,3.4415f],left_rotation:[0.3236f,-0.0139f,-0.2646f,0.9083f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.6075f,-3.7918f,3.0022f],left_rotation:[0.4469f,-0.0506f,-0.2601f,0.8545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-1.3281f,-1.9289f,-0.1566f],left_rotation:[0f,0f,-0.1564f,0.9877f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-3.1408f,-1.6278f,0.2044f],left_rotation:[0f,0f,-0.0698f,0.9976f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.6934f,-4.1789f,-1.3593f],left_rotation:[0.37f,-0.0586f,-0.145f,0.9158f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[3.3283f,-2.0751f,0.2044f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[5.1535f,-2.0692f,0.1281f],left_rotation:[0f,0f,-0.0523f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.472f,-4.2619f,-1.3593f],left_rotation:[0.3732f,0.0326f,0.0808f,0.9237f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
