# Il touche le sol : tout ce qui est dans le cercle encaisse, les voleurs aussi.
tag @s remove couveciel.vole
tag @s remove couveciel.pique
tag @s add couveciel.pose
scoreboard players set @s couveciel.monstres.temps 0
data merge entity @s {NoGravity:0b,Motion:[0.0d,0.0d,0.0d]}
execute if entity @s[tag=couveciel.monstres.griffaile] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/griffaile/anim/pounce_land
execute if entity @s[tag=couveciel.monstres.pteroi] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/pteroi/anim/pounce_land
execute if entity @s[tag=couveciel.monstres.ptereine] on passengers if entity @s[tag=moteur.racine] run function couveciel:monstres/ptereine/anim/pounce_land
tag @s add moteur.frappeur
execute if entity @s[tag=couveciel.monstres.griffaile] as @a[tag=moteur.proie,distance=..2.2] run function moteur:frapper {degats:4.4,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
execute if entity @s[tag=!couveciel.monstres.griffaile] as @a[tag=moteur.proie,distance=..3.8] run function moteur:frapper {degats:7,magie:50,element:"sift",par:"@n[tag=moteur.frappeur]"}
tag @s remove moteur.frappeur
execute as @e[type=minecraft:husk,tag=couveciel.monstres.chapardoeuf,distance=..3.4] run damage @s 16 minecraft:mob_attack
execute if entity @s[tag=couveciel.monstres.griffaile] run return run function couveciel:monstres/vol/poussiere
function couveciel:monstres/vol/poussiere
particle minecraft:explosion ~ ~.5 ~ 1.2 .2 1.2 0 4 force @a[distance=..64]
particle minecraft:block{block_state:"minecraft:hay_block"} ~ ~.3 ~ 1.8 .2 1.8 0.3 70 normal @a[distance=..64]
playsound minecraft:entity.generic.explode hostile @a[distance=..64] ~ ~ ~ 1 0.8
