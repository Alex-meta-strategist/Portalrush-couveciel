# Lézardent, animation « idle », pose 7
scoreboard players set @s moteur.pose 47
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os4] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.0268f,-1.43373f,1.4095f],left_rotation:[-0.007f,-0.0207f,-0.0178f,0.9996f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:17,transformation:{translation:[-0.3413f,-1.17403f,1.1177f],left_rotation:[0.0015f,0.5181f,0.0009f,0.8553f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
