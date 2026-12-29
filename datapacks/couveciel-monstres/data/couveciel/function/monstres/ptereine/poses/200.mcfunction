# Ptéreine, animation « walk », pose 3
scoreboard players set @s moteur.pose 201
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3734f,-0.42857f,-0.1384f],left_rotation:[0.0853f,-0.0178f,0.1545f,0.9841f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7302f,-1.48357f,0.048f],left_rotation:[0.0769f,-0.041f,0.4242f,0.9014f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.6763f,-2.91337f,-0.3034f],left_rotation:[0.0673f,-0.0554f,0.5942f,0.7996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2599f,-0.55407f,-0.1377f],left_rotation:[0.0861f,0.0135f,-0.2031f,0.9753f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.54f,-1.77697f,0.042f],left_rotation:[0.0789f,0.0371f,-0.4683f,0.8792f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.3191f,-3.27607f,-0.3066f],left_rotation:[0.0699f,0.052f,-0.633f,0.7692f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
