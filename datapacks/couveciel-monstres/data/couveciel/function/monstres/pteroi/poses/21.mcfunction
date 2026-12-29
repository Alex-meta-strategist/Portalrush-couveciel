# Ptéroi, animation « cri », pose 8
scoreboard players set @s moteur.pose 22
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.4983f,-0.59268f,1.1959f],left_rotation:[-0.2401f,0.1312f,0.4081f,0.871f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.7589f,-1.89278f,1.9474f],left_rotation:[-0.2341f,0.1401f,0.4404f,0.8554f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.3235f,-1.02988f,1.2266f],left_rotation:[-0.2501f,-0.1117f,-0.4794f,0.8337f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.2943f,-2.43258f,1.9389f],left_rotation:[-0.2451f,-0.1213f,-0.5101f,0.8155f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
