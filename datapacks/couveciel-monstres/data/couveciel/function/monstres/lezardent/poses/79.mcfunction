# Lézardent, animation « pounce_land », pose 5
scoreboard players set @s moteur.pose 80
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os3] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0468f,-1.5989f,1.4133f],left_rotation:[0.083f,0.0415f,0.028f,0.9953f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.0652f,-1.842f,1.4741f],left_rotation:[0.0735f,0.0406f,0.0295f,0.996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.2407f,-1.5626f,1.2724f],left_rotation:[0.1576f,0.5927f,0.0819f,0.7856f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.4476f,-1.552f,1.1284f],left_rotation:[0.1463f,-0.4154f,-0.1006f,0.8922f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os16] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0f,-1.3921f,-1.9899f],left_rotation:[0.3499f,0f,0f,0.9368f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
