# Lézardent, animation « pounce_land », pose 7
scoreboard players set @s moteur.pose 82
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1139f,-1.48418f,1.3784f],left_rotation:[0.0712f,0.1006f,0.0502f,0.9911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.1531f,-1.72438f,1.4347f],left_rotation:[0.0707f,0.1005f,0.0503f,0.9911f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3009f,-1.44958f,1.2253f],left_rotation:[0.1067f,0.5487f,0.06f,0.827f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.3899f,-1.44738f,1.1636f],left_rotation:[0.1031f,-0.4726f,-0.066f,0.8727f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
