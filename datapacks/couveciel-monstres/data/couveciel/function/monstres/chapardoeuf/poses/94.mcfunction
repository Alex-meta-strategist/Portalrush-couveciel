# Chapardœuf, animation « walk », pose 3
scoreboard players set @s moteur.pose 95
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.4736f,-1.36144f,0.1481f],left_rotation:[-0.1969f,0.0195f,-0.0682f,0.9779f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.4248f,-1.30654f,0.8987f],left_rotation:[-0.1519f,0.0424f,-0.0639f,0.9854f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.1616f,-1.75794f,0.0209f],left_rotation:[0.6492f,-0.0383f,-0.0232f,0.7593f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.1568f,-1.84354f,0.1422f],left_rotation:[-0.007f,-0.0004f,-0.0007f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
