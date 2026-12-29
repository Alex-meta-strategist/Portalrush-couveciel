tag @s add couveciel.plane
scoreboard players set @s couveciel.monstres.temps 0
data merge entity @s {NoGravity:1b,Motion:[0.0d,0.0d,0.0d]}
summon minecraft:block_display ~ ~2.5 ~ {Tags:["couveciel.feuille"],teleport_duration:2,brightness:{sky:15,block:13},block_state:{Name:"minecraft:big_dripleaf"},transformation:{translation:[-1.1f,-1.4f,-1.1f],left_rotation:[0f,0f,0f,1f],scale:[2.2f,1.8f,2.2f],right_rotation:[0f,0f,0f,1f]}}
execute if entity @p[distance=..40] facing entity @p[distance=..40] feet run rotate @s ~180 0
playsound minecraft:block.big_dripleaf.tilt_up hostile @a[distance=..40] ~ ~ ~ 2 0.8
