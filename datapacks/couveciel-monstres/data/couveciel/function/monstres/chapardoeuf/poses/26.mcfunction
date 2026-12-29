# Chapardœuf, animation « fronde », pose 6
scoreboard players set @s moteur.pose 27
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.8427f,-0.69513f,0.6276f],left_rotation:[-0.3572f,0.468f,0.3907f,0.7076f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.1623f,-0.29883f,-0.6945f],left_rotation:[-0.1331f,0.2334f,0.8745f,0.4038f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
