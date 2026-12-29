# Griffaile, animation « walk », pose 6
scoreboard players set @s moteur.pose 174
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.7499f,-0.43205f,-0.031f],left_rotation:[0.0868f,0.0072f,-0.091f,0.992f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.6518f,-0.14985f,0.2197f],left_rotation:[0.0829f,0.027f,-0.3166f,0.9445f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.3116f,0.60065f,0.3068f],left_rotation:[0.0761f,0.0429f,-0.4969f,0.8634f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.7389f,-0.44615f,-0.031f],left_rotation:[0.0869f,-0.008f,0.082f,0.9928f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.6717f,-0.16055f,0.2233f],left_rotation:[0.0826f,-0.0277f,0.3082f,0.9473f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.3201f,0.56075f,0.3068f],left_rotation:[0.0754f,-0.0434f,0.4889f,0.868f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
