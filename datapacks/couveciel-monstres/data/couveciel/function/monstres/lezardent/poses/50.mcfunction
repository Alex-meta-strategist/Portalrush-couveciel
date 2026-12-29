# Lézardent, animation « idle », pose 11
scoreboard players set @s moteur.pose 51
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0511f,-1.44779f,1.4074f],left_rotation:[-0.0028f,-0.0381f,-0.0174f,0.9991f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.3502f,-1.18859f,1.1155f],left_rotation:[0.0097f,0.5129f,0.0059f,0.8583f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
