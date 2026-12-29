# Griffaile, animation « run », pose 3
scoreboard players set @s moteur.pose 130
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-0.6784f,-0.28639f,0.1037f],left_rotation:[0.1642f,0.0574f,-0.3598f,0.9166f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.5998f,0.33901f,0.5307f],left_rotation:[0.1601f,0.0686f,-0.4228f,0.8893f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.6291f,1.17031f,0.772f],left_rotation:[0.166f,0.0528f,-0.335f,0.926f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[0.6766f,-0.33589f,0.1037f],left_rotation:[0.1613f,-0.0633f,0.3252f,0.9296f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.6877f,0.24511f,0.541f],left_rotation:[0.1563f,-0.0743f,0.3881f,0.9052f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.7547f,0.96651f,0.772f],left_rotation:[0.1627f,-0.0589f,0.2985f,0.9386f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
