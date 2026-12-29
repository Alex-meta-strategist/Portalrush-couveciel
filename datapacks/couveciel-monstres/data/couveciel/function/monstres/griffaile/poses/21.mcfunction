# Griffaile, animation « cri », pose 8
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3153f,-1.01818f,0.6367f],left_rotation:[-0.2401f,0.1312f,0.4081f,0.871f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.9716f,-1.69808f,1.0251f],left_rotation:[-0.2341f,0.1401f,0.4404f,0.8554f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.732f,-1.98888f,1.0251f],left_rotation:[-0.2451f,-0.1213f,-0.5101f,0.8155f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
