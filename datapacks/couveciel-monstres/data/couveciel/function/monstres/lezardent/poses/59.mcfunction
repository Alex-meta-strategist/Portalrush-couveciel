# Lézardent, animation « menace », pose 8
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 4
execute on passengers if entity @s[tag=moteur.os1] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.003f,-1.2638f,0.4022f],left_rotation:[-0.0457f,-0.0012f,0.0216f,0.9987f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.014f,-1.1751f,0.7472f],left_rotation:[-0.2277f,0.0834f,0.0414f,0.9693f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3094f,-1.5568f,0.4229f],left_rotation:[0.101f,-0.0032f,-0.0035f,0.9949f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3114f,-1.8061f,0.436f],left_rotation:[-0.161f,-0.0023f,-0.0041f,0.9869f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.3124f,-1.9451f,0.5029f],left_rotation:[-0.0027f,-0.0002f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3152f,-1.5319f,0.4494f],left_rotation:[-0.0055f,-0.0029f,-0.0034f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3134f,-1.7894f,0.4602f],left_rotation:[-0.0372f,-0.0027f,-0.0035f,0.9993f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[0.3126f,-1.9336f,0.4997f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
