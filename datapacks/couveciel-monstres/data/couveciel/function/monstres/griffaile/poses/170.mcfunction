# Griffaile, animation « walk », pose 3
scoreboard players set @s moteur.pose 171
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[-0.7476f,-0.42248f,-0.0107f],left_rotation:[0.0854f,0.0173f,-0.2407f,0.9667f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.7829f,-0.84238f,0.1162f],left_rotation:[0.0851f,-0.0182f,0.1537f,0.9843f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7055f,-1.28058f,-0.0142f],left_rotation:[0.0789f,-0.0368f,0.3706f,0.9247f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:5,transformation:{translation:[0.7294f,-0.48818f,-0.0107f],left_rotation:[0.0846f,-0.0211f,0.1975f,0.9764f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.7478f,-1.04988f,0.1138f],left_rotation:[0.0862f,0.0135f,-0.2081f,0.9742f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.5801f,-1.56958f,-0.0142f],left_rotation:[0.081f,0.0324f,-0.4214f,0.9027f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
