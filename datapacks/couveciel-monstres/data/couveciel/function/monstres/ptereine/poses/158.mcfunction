# Ptéreine, animation « run », pose 5
scoreboard players set @s moteur.pose 159
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2492f,0.5059f,0.1226f],left_rotation:[0.1684f,0.0427f,-0.2633f,0.9489f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.5425f,1.5074f,0.8798f],left_rotation:[0.1517f,0.0852f,-0.5014f,0.8475f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.2793f,3.2804f,1.4255f],left_rotation:[0.1389f,0.1052f,-0.6127f,0.7709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2231f,0.4459f,0.1205f],left_rotation:[0.1673f,-0.0464f,0.2423f,0.9545f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.6024f,1.436f,0.8934f],left_rotation:[0.1491f,-0.0882f,0.4822f,0.8587f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.4166f,3.1699f,1.4328f],left_rotation:[0.1355f,-0.1077f,0.5945f,0.7853f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
