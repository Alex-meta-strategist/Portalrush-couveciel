# Ptéreine, animation « death », pose 18
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.0353f,-2.47069f,1.2096f],left_rotation:[0.273f,-0.0384f,-0.1338f,0.9519f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-4.7566f,-1.46199f,0.125f],left_rotation:[0f,0f,-0.0175f,0.9998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.4192f,-3.45599f,-0.7842f],left_rotation:[0.37f,-0.0586f,-0.145f,0.9158f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[-0.6538f,-4.11759f,-1.2776f],left_rotation:[0.37f,-0.0586f,-0.145f,0.9158f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0.337f,-3.50279f,-0.7842f],left_rotation:[0.3732f,0.0326f,0.0808f,0.9237f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
