# Installe un monstre endormi à son poste.  Arguments : n (numéro du poste), monstre (son dossier)
$scoreboard players set #p$(n) couveciel.etat 1
$scoreboard players set #p$(n) couveciel.absent 0
$scoreboard players set #poste moteur.var $(n)
scoreboard players remove #budget couveciel.var 1
$function gardes:placer {monstre:"$(monstre)"}
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add couveciel.habitant
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] add couveciel.v2
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau,tag=couveciel.monstres.racine.ptereine] add gardes.chef
tag @e[type=minecraft:item_display,tag=moteur.racine,tag=gardes.nouveau] remove gardes.nouveau
