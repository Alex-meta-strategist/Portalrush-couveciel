# Griffaile, animation « bec », pose 11
scoreboard players set @s moteur.pose 12
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:4,transformation:{translation:[0f,-0.69758f,0.6379f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3246f,-1.71408f,0.0827f],left_rotation:[-0.0032f,-0.0056f,0.4855f,0.8742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.8932f,-2.67008f,0.0163f],left_rotation:[-0.0039f,-0.0067f,0.5827f,0.8126f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.3454f,-1.74568f,0.082f],left_rotation:[-0.0032f,0.0056f,-0.4855f,0.8742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.8932f,-2.67008f,0.0163f],left_rotation:[-0.0039f,0.0067f,-0.5827f,0.8126f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
