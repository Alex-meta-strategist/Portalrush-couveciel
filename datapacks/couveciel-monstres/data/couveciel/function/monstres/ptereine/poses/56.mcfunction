# Ptéreine, animation « idle », pose 3
scoreboard players set @s moteur.pose 57
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os5] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-1.3601f,-0.55983f,-0.192f],left_rotation:[-0.1196f,0.023f,0.1554f,0.9803f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os6] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-2.7278f,-1.43063f,0.4256f],left_rotation:[-0.1093f,0.0539f,0.4099f,0.9039f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os7] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[-3.7327f,-2.84303f,0.693f],left_rotation:[-0.0974f,0.0733f,0.5707f,0.8121f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os10] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[1.2795f,-0.64073f,-0.193f],left_rotation:[-0.1204f,-0.0191f,-0.1872f,0.9747f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os11] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[2.6238f,-1.63473f,0.4337f],left_rotation:[-0.111f,-0.0503f,-0.4391f,0.8901f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute on passengers if entity @s[tag=moteur.os12] run data merge entity @s {start_interpolation:0,interpolation_duration:3,transformation:{translation:[3.5131f,-3.09363f,0.6973f],left_rotation:[-0.0997f,-0.0701f,-0.5968f,0.7931f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
