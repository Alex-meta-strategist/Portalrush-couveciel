# Ptéroi, animation « idle », pose 3
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.4058f,-0.41143f,-0.1834f],left_rotation:[-0.1189f,0.0264f,0.1857f,0.975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.772f,-1.43243f,0.4532f],left_rotation:[-0.1079f,0.0567f,0.4352f,0.892f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.7798f,-2.99973f,0.7728f],left_rotation:[-0.0962f,0.0749f,0.586f,0.8011f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3575f,-0.50363f,-0.1809f],left_rotation:[-0.1198f,-0.0228f,-0.2149f,0.969f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.6763f,-1.65053f,0.4672f],left_rotation:[-0.1095f,-0.0534f,-0.4618f,0.8785f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.5427f,-3.20093f,0.7684f],left_rotation:[-0.0983f,-0.0719f,-0.6098f,0.7831f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
