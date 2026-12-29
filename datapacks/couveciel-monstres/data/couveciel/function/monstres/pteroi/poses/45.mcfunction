# Ptéroi, animation « death », pose 13
scoreboard players set @s moteur.pose 46
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.1932f,-2.50684f,3.4445f],left_rotation:[0.3118f,-0.0117f,-0.2521f,0.916f],scale:[1.636f,1.636f,1.636f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.5569f,-3.76214f,3.053f],left_rotation:[0.4309f,-0.0451f,-0.2484f,0.8664f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-1.3317f,-1.93854f,-0.1566f],left_rotation:[0f,0f,-0.1503f,0.9886f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-3.1475f,-1.64754f,0.2044f],left_rotation:[0f,0f,-0.0706f,0.9975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.6732f,-4.19474f,-1.3472f],left_rotation:[0.3653f,-0.0535f,-0.1348f,0.9195f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[3.3322f,-2.09554f,0.2044f],left_rotation:[0f,0f,0.0008f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[5.1574f,-2.08664f,0.1281f],left_rotation:[0f,0f,-0.0515f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.4498f,-4.27464f,-1.3472f],left_rotation:[0.3682f,0.0279f,0.0704f,0.9267f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
