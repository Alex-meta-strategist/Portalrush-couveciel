# Ptéreine, animation « plane », pose 12
scoreboard players set @s moteur.pose 107
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-3.0093f,-0.32002f,0.1856f],left_rotation:[0.0506f,-0.0133f,0.0653f,0.9965f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-4.788f,-0.38852f,0.0525f],left_rotation:[0.0512f,-0.0106f,0.0131f,0.9985f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[2.9767f,-1.40602f,0.1937f],left_rotation:[0.0523f,0.0024f,-0.2352f,0.9705f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[4.5412f,-2.19932f,0.0521f],left_rotation:[0.0523f,0.0007f,-0.2027f,0.9778f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
