execute unless function couveciel:monstres/vol/vivant run return 0
scoreboard players add @s couveciel.monstres.temps 1
execute if entity @s[tag=couveciel.plane] run return run function couveciel:monstres/voleur/planer
execute if entity @s[tag=couveciel.porte] run return run function couveciel:monstres/voleur/fuir
# il ramasse : on ne le déplace pas
scoreboard players set #o couveciel.monstres.var 0
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation #o couveciel.monstres.var = @s moteur.action
execute if score #o couveciel.monstres.var matches 1 run return 0
execute unless entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] run return run function couveciel:monstres/voleur/disparaitre
execute if score @s couveciel.monstres.temps matches 240.. run return run function couveciel:monstres/voleur/disparaitre
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..1.7] on passengers if entity @s[tag=moteur.racine] run return run function couveciel:monstres/chapardoeuf/action/ramasse
# droit vers l'œuf, en contournant ce qui gêne
execute if entity @e[type=minecraft:interaction,tag=couveciel.oeuf,distance=..2.6] facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~ 0 run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~0 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~35 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~70 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~105 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~-35 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @n[type=minecraft:interaction,tag=couveciel.oeuf,distance=..14] feet rotated ~-70 0 unless block ^ ^-1 ^.8 #couveciel:transparent if block ^ ^ ^.8 #couveciel:transparent if block ^ ^1 ^.8 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
