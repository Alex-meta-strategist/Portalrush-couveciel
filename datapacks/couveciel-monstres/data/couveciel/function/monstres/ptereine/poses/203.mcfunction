# Ptéreine, animation « walk », pose 6
scoreboard players set @s moteur.pose 204
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.2706f,0.43036f,-0.023f],left_rotation:[0.0849f,0.0197f,-0.2606f,0.9615f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.8291f,1.31606f,0.5069f],left_rotation:[0.083f,0.0268f,-0.3414f,0.9359f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.3473f,2.56306f,0.6255f],left_rotation:[0.0839f,0.0242f,-0.3117f,0.9462f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2424f,0.33186f,-0.024f],left_rotation:[0.0841f,-0.0228f,0.2248f,0.9705f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.9171f,1.13226f,0.5118f],left_rotation:[0.0818f,-0.0298f,0.3063f,0.9479f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.5123f,2.24866f,0.6274f],left_rotation:[0.0827f,-0.0272f,0.2761f,0.9572f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
