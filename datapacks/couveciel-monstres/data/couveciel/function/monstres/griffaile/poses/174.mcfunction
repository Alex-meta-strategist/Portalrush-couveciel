# Griffaile, animation « walk », pose 7
scoreboard players set @s moteur.pose 175
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.6747f,-0.90864f,-0.098f],left_rotation:[0.0816f,-0.0296f,0.3649f,0.927f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7525f,-0.97884f,0.0823f],left_rotation:[0.0869f,-0.002f,0.0321f,0.9957f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7859f,-0.79414f,0.0717f],left_rotation:[0.0852f,0.0176f,-0.1919f,0.9776f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7058f,-0.86854f,-0.098f],left_rotation:[0.0814f,0.0321f,-0.3395f,0.9365f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.789f,-0.94814f,0.082f],left_rotation:[0.0874f,0.0028f,-0.0231f,0.9959f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7726f,-0.74804f,0.0717f],left_rotation:[0.0857f,-0.0168f,0.2011f,0.9757f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
