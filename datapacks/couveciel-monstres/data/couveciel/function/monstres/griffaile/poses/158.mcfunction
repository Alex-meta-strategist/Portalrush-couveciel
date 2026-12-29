# Griffaile, animation « spawn », pose 4
scoreboard players set @s moteur.pose 159
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6997f,-0.3513f,-0.2067f],left_rotation:[-0.1169f,-0.0352f,-0.3218f,0.9389f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.6403f,0.3218f,-0.1601f],left_rotation:[-0.1146f,-0.0424f,-0.38f,0.9169f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.6749f,1.0612f,-0.3795f],left_rotation:[-0.1178f,-0.0327f,-0.3022f,0.9454f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6897f,-0.4022f,-0.2067f],left_rotation:[-0.1151f,0.0394f,0.2864f,0.9504f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7232f,0.2221f,-0.1665f],left_rotation:[-0.1123f,0.0465f,0.3445f,0.9309f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7874f,0.8548f,-0.3795f],left_rotation:[-0.1157f,0.037f,0.2652f,0.9565f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
