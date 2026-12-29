# Lézardent, animation « idle », pose 8
scoreboard players set @s moteur.pose 48
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.3444f,-1.18452f,1.1178f],left_rotation:[0.0076f,-0.5164f,-0.0046f,0.8563f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
