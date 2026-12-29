# Griffaile, animation « cri », pose 9
scoreboard players set @s moteur.pose 23
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3654f,-0.93017f,0.6534f],left_rotation:[-0.2445f,0.1452f,0.3686f,0.885f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.0751f,-1.52727f,1.0489f],left_rotation:[-0.2401f,0.152f,0.3931f,0.8745f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.8255f,-1.90857f,1.0489f],left_rotation:[-0.254f,-0.1279f,-0.4776f,0.8313f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
