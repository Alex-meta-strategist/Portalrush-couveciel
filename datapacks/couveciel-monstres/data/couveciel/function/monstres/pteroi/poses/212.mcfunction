# Ptéroi, animation « walk », pose 11
scoreboard players set @s moteur.pose 213
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.259f,-0.18005f,3.6638f],left_rotation:[0.0229f,0.0617f,0.0278f,0.9974f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.4441f,-1.96725f,-0.0721f],left_rotation:[0.079f,-0.0364f,0.4437f,0.892f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.9745f,-3.42065f,-0.397f],left_rotation:[0.0819f,-0.0289f,0.359f,0.9293f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.6473f,-1.86115f,-0.0824f],left_rotation:[0.0782f,0.0389f,-0.4168f,0.9048f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.1735f,-3.14445f,-0.3947f],left_rotation:[0.0816f,0.0315f,-0.3313f,0.9395f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
