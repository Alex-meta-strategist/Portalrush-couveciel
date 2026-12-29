# Un pas dans la direction d'exécution.
rotate @s ~ 0
execute positioned 0.0 0.0 0.0 run summon minecraft:marker ^ ^ ^.23 {Tags:["moteur.vecteur"]}
data modify entity @s Motion[0] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[0]
data modify entity @s Motion[2] set from entity @e[type=minecraft:marker,tag=moteur.vecteur,limit=1] Pos[2]
kill @e[type=minecraft:marker,tag=moteur.vecteur]
