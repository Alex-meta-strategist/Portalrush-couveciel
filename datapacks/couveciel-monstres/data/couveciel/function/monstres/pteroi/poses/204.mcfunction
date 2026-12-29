# Ptéroi, animation « walk », pose 3
scoreboard players set @s moteur.pose 205
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4181f,-0.27963f,-0.1341f],left_rotation:[0.0847f,-0.0204f,0.1861f,0.9787f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7687f,-1.48153f,0.0092f],left_rotation:[0.0757f,-0.0431f,0.4503f,0.8886f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.7091f,-3.07573f,-0.3571f],left_rotation:[0.0663f,-0.0566f,0.6096f,0.7879f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3343f,-0.42333f,-0.1359f],left_rotation:[0.0856f,0.0163f,-0.2334f,0.9685f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.5747f,-1.79893f,-0.0012f],left_rotation:[0.0778f,0.0394f,-0.493f,0.8657f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.3163f,-3.39823f,-0.3538f],left_rotation:[0.0689f,0.0533f,-0.6472f,0.7574f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
