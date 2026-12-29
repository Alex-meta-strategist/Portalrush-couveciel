# Griffaile, animation « cri », pose 5
scoreboard players set @s moteur.pose 19
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,0.52259f,1.3521f],left_rotation:[-0.2206f,0f,0f,0.9754f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.16341f,-1.1049f],left_rotation:[-0.2661f,0f,0f,0.9639f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7394f,-0.46711f,-0.3853f],left_rotation:[-0.2384f,-0.0198f,-0.0105f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7237f,-0.40981f,-0.2351f],left_rotation:[-0.2382f,-0.0297f,-0.0236f,0.9705f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7318f,-0.34301f,-0.3731f],left_rotation:[-0.2374f,-0.0343f,-0.0422f,0.9699f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7394f,-0.46711f,-0.3853f],left_rotation:[-0.2384f,0.0198f,0.0105f,0.9709f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7585f,-0.40861f,-0.2376f],left_rotation:[-0.2382f,0.0297f,0.0236f,0.9705f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7318f,-0.34301f,-0.3731f],left_rotation:[-0.2374f,0.0343f,0.0422f,0.9699f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
