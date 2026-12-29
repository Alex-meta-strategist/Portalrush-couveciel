# Chapardœuf, animation « idle », pose 5
scoreboard players set @s moteur.pose 52
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[0.0173f,-0.20788f,0.0967f],left_rotation:[0.0037f,0.0671f,0.0039f,0.9977f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:15,transformation:{translation:[0.582f,-1.72478f,0.5578f],left_rotation:[-0.3162f,-0.0202f,0.0831f,0.9448f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
