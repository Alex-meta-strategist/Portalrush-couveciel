# Griffaile, animation « rafale », pose 4
scoreboard players set @s moteur.pose 114
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2941f,-2.30235f,0.2807f],left_rotation:[-0.1179f,0.1149f,0.8575f,0.4874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2941f,-2.30235f,0.2807f],left_rotation:[-0.1179f,-0.1149f,-0.8575f,0.4874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
