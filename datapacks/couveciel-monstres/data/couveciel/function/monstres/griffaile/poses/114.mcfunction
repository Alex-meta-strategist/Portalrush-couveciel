# Griffaile, animation « rafale », pose 5
scoreboard players set @s moteur.pose 115
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.58516f,0.6578f],left_rotation:[-0.0352f,0f,0f,0.9994f],scale:[1.0307f,1.0307f,1.0307f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0f,0.28226f,1.2514f],left_rotation:[-0.0349f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.5762f,-1.40934f,0.0051f],left_rotation:[-0.135f,0.0885f,0.7553f,0.6352f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.175f,-0.76094f,0.1994f],left_rotation:[-0.7305f,0f,0f,0.6829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.5708f,-1.44154f,0.0159f],left_rotation:[-0.135f,-0.0885f,-0.7553f,0.6352f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.175f,-0.76094f,0.1994f],left_rotation:[-0.7305f,0f,0f,0.6829f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
