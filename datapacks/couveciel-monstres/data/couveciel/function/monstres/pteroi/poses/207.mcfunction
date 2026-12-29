# Ptéroi, animation « walk », pose 6
scoreboard players set @s moteur.pose 208
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3317f,0.6037f,-0.0104f],left_rotation:[0.0852f,0.0184f,-0.2475f,0.9649f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.0627f,1.4035f,0.4851f],left_rotation:[0.0844f,0.022f,-0.2891f,0.9533f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-4.8577f,2.5088f,0.5901f],left_rotation:[0.0857f,0.0166f,-0.2278f,0.9698f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3314f,0.5114f,-0.0084f],left_rotation:[0.0844f,-0.0216f,0.2097f,0.9739f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.1702f,1.1997f,0.4919f],left_rotation:[0.0833f,-0.0253f,0.2514f,0.964f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[4.9662f,2.1182f,0.5887f],left_rotation:[0.0847f,-0.0199f,0.1894f,0.978f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
