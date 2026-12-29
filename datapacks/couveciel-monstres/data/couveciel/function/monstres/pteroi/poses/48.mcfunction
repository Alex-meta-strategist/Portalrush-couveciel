# Ptéroi, animation « death », pose 16
scoreboard players set @s moteur.pose 49
scoreboard players add @s moteur.suite 2
execute on passengers if entity @s[tag=moteur.os13] run data merge entity @s {start_interpolation:0,interpolation_duration:8,transformation:{translation:[0.3304f,-3.49491f,-0.8416f],left_rotation:[0.3732f,0.0326f,0.0808f,0.9237f],scale:[1f,1f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if block ~ ~-3.694 ~ #minecraft:air run tp @s ~ ~-0.5 ~
