# Ptéreine, animation « death », pose 17
scoreboard players set @s moteur.pose 50
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.0693f,-2.6113f,2.6709f],left_rotation:[0.3236f,-0.0139f,-0.2646f,0.9083f],scale:[1.8458f,1.8458f,1.8458f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-0.5584f,-3.779f,2.8487f],left_rotation:[0.4469f,-0.0506f,-0.2601f,0.8545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[-1.282f,-2.0207f,-0.1631f],left_rotation:[0f,0f,-0.1564f,0.9877f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[1.3543f,-2.2081f,-0.1631f],left_rotation:[0f,0f,0.0872f,0.9962f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[3.1498f,-2.1379f,0.215f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[4.9038f,-2.1382f,0.125f],left_rotation:[0f,0f,-0.0523f,0.9986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0.4404f,-4.1971f,-1.2776f],left_rotation:[0.3732f,0.0326f,0.0808f,0.9237f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
