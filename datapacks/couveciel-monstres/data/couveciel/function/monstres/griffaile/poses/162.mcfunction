# Griffaile, animation « spawn », pose 8
scoreboard players set @s moteur.pose 163
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6349f,-1.08726f,-0.0765f],left_rotation:[-0.1164f,0.0361f,0.3428f,0.9315f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.0566f,-1.85116f,0.3132f],left_rotation:[-0.0972f,0.073f,0.636f,0.762f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.1699f,-2.93246f,0.5345f],left_rotation:[-0.0821f,0.0893f,0.7632f,0.6346f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.706f,-1.01766f,-0.0765f],left_rotation:[-0.1144f,-0.0421f,-0.2941f,0.948f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2123f,-1.76326f,0.3217f],left_rotation:[-0.0938f,-0.0783f,-0.596f,0.7936f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.4173f,-2.78246f,0.5345f],left_rotation:[-0.0783f,-0.0941f,-0.7305f,0.6719f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
