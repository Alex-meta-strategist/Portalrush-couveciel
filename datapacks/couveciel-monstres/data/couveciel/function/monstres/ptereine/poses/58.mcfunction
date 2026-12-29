# Ptéreine, animation « idle », pose 5
scoreboard players set @s moteur.pose 59
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.1566f,0.62639f,-0.0373f],left_rotation:[-0.1214f,-0.0087f,-0.1141f,0.986f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-5.0727f,0.86039f,-0.1678f],left_rotation:[-0.1215f,0.0082f,0.0239f,0.9923f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os9] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.4497f,-1.78601f,0.4192f],left_rotation:[-0.2652f,0.0065f,-0.0234f,0.9639f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.1903f,0.35759f,-0.0392f],left_rotation:[-0.1212f,0.014f,0.0712f,0.99f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[5.0876f,0.41759f,-0.1672f],left_rotation:[-0.122f,-0.0029f,-0.0669f,0.9903f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os14] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.1796f,-1.81661f,0.4192f],left_rotation:[-0.2652f,0.0065f,-0.0234f,0.9639f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
