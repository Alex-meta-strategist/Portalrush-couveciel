# Lézardent, animation « menace », pose 7
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1006f,-0.80341f,1.179f],left_rotation:[-0.1913f,0.105f,0.0409f,0.975f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1477f,-1.11531f,1.3313f],left_rotation:[0.1108f,0.1123f,0.0092f,0.9874f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:9,transformation:{translation:[-0.447f,-0.97911f,0.8951f],left_rotation:[-0.2292f,0.1204f,0.0324f,0.9654f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.4613f,-0.93411f,0.6355f],left_rotation:[-0.2774f,0.1674f,0.0306f,0.9456f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on vehicle at @s run function moteur:deplacement/viser
