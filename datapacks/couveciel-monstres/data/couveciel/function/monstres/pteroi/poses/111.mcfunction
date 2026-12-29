# Ptéroi, animation « plane », pose 15
scoreboard players set @s moteur.pose 112
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-1.283f,0.37233f,-0.1234f],left_rotation:[0.0511f,-0.0113f,-0.0323f,0.9981f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-3.143f,0.33543f,0.1949f],left_rotation:[0.0513f,-0.0106f,-0.0349f,0.998f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.0348f,0.70083f,0.1186f],left_rotation:[0.0519f,-0.0068f,-0.097f,0.9939f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[3.1621f,-1.21027f,0.1937f],left_rotation:[0.0523f,-0.0018f,-0.2019f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.9723f,-1.60947f,0.1187f],left_rotation:[0.0521f,-0.0051f,-0.1292f,0.9902f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
