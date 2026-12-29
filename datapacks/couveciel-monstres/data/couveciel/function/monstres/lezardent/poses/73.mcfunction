# Lézardent, animation « pounce_air », pose 9
scoreboard players set @s moteur.pose 74
scoreboard players add @s moteur.suite 1
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-1.41326f,1.365f],left_rotation:[-0.0105f,0f,0f,0.9999f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0f,-1.75206f,1.4061f],left_rotation:[0.2656f,0f,0f,0.9641f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3467f,-1.43076f,1.1691f],left_rotation:[0.0807f,0.5128f,0.0485f,0.8534f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3467f,-1.43076f,1.1691f],left_rotation:[0.0807f,-0.5128f,-0.0485f,0.8534f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os17] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3125f,-1.49486f,-0.4707f],left_rotation:[0.0351f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os18] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[-0.3125f,-1.53806f,-0.5569f],left_rotation:[0.9468f,0f,0f,0.3219f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os21] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3125f,-1.49486f,-0.4707f],left_rotation:[0.0351f,0f,0f,0.9994f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os22] run data merge entity @s {start_interpolation:0,interpolation_duration:1,transformation:{translation:[0.3125f,-1.53806f,-0.5569f],left_rotation:[0.9468f,0f,0f,0.3219f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
function couveciel:monstres/lezardent/saut/air
