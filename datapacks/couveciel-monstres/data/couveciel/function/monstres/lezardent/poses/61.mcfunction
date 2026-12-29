# Lézardent, animation « menace », pose 10
scoreboard players set @s moteur.pose 62
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os2] run data merge entity @s {start_interpolation:0,interpolation_duration:6,transformation:{translation:[0f,-1.33238f,0.75f],left_rotation:[0f,0f,0f,1f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.3564f,-1.15128f,1.1375f],left_rotation:[0.0066f,0.517f,-0.0233f,0.8556f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.3754f,-1.14928f,1.145f],left_rotation:[0.0118f,-0.5134f,0.0193f,0.8578f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
