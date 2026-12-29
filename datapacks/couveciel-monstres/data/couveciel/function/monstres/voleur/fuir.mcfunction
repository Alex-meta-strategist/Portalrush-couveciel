# Il court loin du joueur, sans tomber du nid. Au bout de sept secondes, il ouvre sa feuille.
scoreboard players set #o couveciel.monstres.var 0
execute on passengers if entity @s[tag=moteur.racine] run scoreboard players operation #o couveciel.monstres.var = @s moteur.action
execute if score #o couveciel.monstres.var matches 1 run return 0
execute if score @s couveciel.monstres.temps matches 150.. run return run function couveciel:monstres/voleur/feuille
execute if score #q moteur.var matches 0 run particle minecraft:wax_on ~ ~2 ~ .2 .2 .2 0 2 normal @a[distance=..48]
execute unless entity @p[tag=moteur.proie,distance=..30] run return 0
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~0 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~40 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~-40 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~80 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~-80 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~115 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
execute facing entity @p[tag=moteur.proie,distance=..30] feet rotated ~180 0 rotated ~-115 0 unless block ^ ^-1 ^1.3 #couveciel:transparent if block ^ ^ ^1.3 #couveciel:transparent if block ^ ^1 ^1.3 #couveciel:transparent run return run function couveciel:monstres/voleur/pas
