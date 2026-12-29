# Chapardœuf, animation « idle », pose 13
scoreboard players set @s moteur.pose 60
scoreboard players add @s moteur.suite 6
execute on passengers if entity @s[tag=moteur.os8] run data merge entity @s {start_interpolation:0,interpolation_duration:7,transformation:{translation:[0.5291f,-1.7356f,0.5971f],left_rotation:[-0.307f,-0.0322f,0.0561f,0.9495f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
