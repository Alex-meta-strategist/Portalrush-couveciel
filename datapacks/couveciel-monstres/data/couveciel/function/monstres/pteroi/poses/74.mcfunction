# Ptéroi, animation « idle », pose 21
scoreboard players set @s moteur.pose 75
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1129f,0.42095f,3.4493f],left_rotation:[0.0044f,0.0324f,0.0088f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7603f,-1.49845f,0.5156f],left_rotation:[-0.1149f,0.0402f,0.338f,0.9332f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.5834f,-2.53315f,0.6897f],left_rotation:[-0.119f,0.0253f,0.2168f,0.9686f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.8718f,-1.47665f,0.5272f],left_rotation:[-0.1147f,-0.0416f,-0.3275f,0.937f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.6271f,-2.41545f,0.6877f],left_rotation:[-0.1191f,-0.0267f,-0.2059f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
