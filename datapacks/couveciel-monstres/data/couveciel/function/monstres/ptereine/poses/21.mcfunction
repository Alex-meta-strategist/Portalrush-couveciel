# Ptéreine, animation « cri », pose 8
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.3851f,-0.73918f,1.1583f],left_rotation:[-0.2401f,0.1312f,0.4081f,0.871f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.5546f,-1.95758f,1.8403f],left_rotation:[-0.2341f,0.1401f,0.4404f,0.8554f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.2064f,-1.13778f,1.1768f],left_rotation:[-0.2501f,-0.1117f,-0.4794f,0.8337f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.1335f,-2.49698f,1.8488f],left_rotation:[-0.2451f,-0.1213f,-0.5101f,0.8155f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
