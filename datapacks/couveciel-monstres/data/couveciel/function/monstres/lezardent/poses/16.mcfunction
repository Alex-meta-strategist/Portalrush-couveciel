# Lézardent, animation « death », pose 6
scoreboard players set @s moteur.pose 17
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.0407f,-1.59543f,0.7237f],left_rotation:[0.222f,-0.0236f,0.2008f,0.9539f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0485f,-1.54673f,1.3456f],left_rotation:[0.0678f,-0.048f,0.0502f,0.9953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.0332f,-1.78883f,1.409f],left_rotation:[0.0678f,-0.048f,0.0502f,0.9953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3873f,-1.61913f,1.0643f],left_rotation:[0.1515f,0.4429f,0.186f,0.8639f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.2912f,-1.53013f,1.1775f],left_rotation:[0.2353f,-0.5548f,-0.0464f,0.7966f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[-0.1346f,-1.54523f,-2.096f],left_rotation:[0.143f,0.0311f,0.1691f,0.9747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-2.271 ~ #minecraft:air run tp @s ~ ~-0.5 ~
