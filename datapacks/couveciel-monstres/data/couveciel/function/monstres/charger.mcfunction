# Au chargement : les barres de vie des chefs, et les compteurs des pouvoirs.
scoreboard objectives add couveciel.monstres.var dummy
scoreboard players set #moins couveciel.monstres.var -1
scoreboard players set #2 couveciel.monstres.var 2
scoreboard players set #18 couveciel.monstres.var 18
scoreboard players set #360 couveciel.monstres.var 360
# en vol : temps écoulé, cap, sens du tour, point visé, point de départ ; œuf lancé : vol et vitesse ; voleur : temps
scoreboard objectives add couveciel.monstres.temps dummy
scoreboard objectives add couveciel.monstres.cap dummy
scoreboard objectives add couveciel.monstres.sens dummy
scoreboard objectives add couveciel.monstres.tx dummy
scoreboard objectives add couveciel.monstres.ty dummy
scoreboard objectives add couveciel.monstres.tz dummy
scoreboard objectives add couveciel.monstres.bx dummy
scoreboard objectives add couveciel.monstres.by dummy
scoreboard objectives add couveciel.monstres.bz dummy
scoreboard objectives add couveciel.monstres.vol dummy
scoreboard objectives add couveciel.monstres.vx dummy
scoreboard objectives add couveciel.monstres.vy dummy
scoreboard objectives add couveciel.monstres.vz dummy
scoreboard objectives add couveciel.monstres.pousse dummy
scoreboard objectives add couveciel.monstres.chute dummy
bossbar add couveciel:monstres/pteroi {text:"Ptéroi",color:"gold",bold:true}
bossbar set couveciel:monstres/pteroi name ["",{text:"Ptéroi",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set couveciel:monstres/pteroi color red
bossbar set couveciel:monstres/pteroi style notched_10
bossbar set couveciel:monstres/pteroi max 480
bossbar set couveciel:monstres/pteroi players
bossbar add couveciel:monstres/ptereine {text:"Ptéreine",color:"gold",bold:true}
bossbar set couveciel:monstres/ptereine name ["",{text:"Ptéreine",color:"gold",bold:true},{text:" ",font:"affinites:icones",color:"white"}]
bossbar set couveciel:monstres/ptereine color red
bossbar set couveciel:monstres/ptereine style notched_10
bossbar set couveciel:monstres/ptereine max 480
bossbar set couveciel:monstres/ptereine players
