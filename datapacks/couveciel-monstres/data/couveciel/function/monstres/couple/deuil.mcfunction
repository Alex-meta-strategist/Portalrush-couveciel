# L'un des deux tombe. L'autre devient furieux.   @s : la racine de celui qui meurt
execute if entity @s[tag=couveciel.monstres.racine.pteroi] unless entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0}] run return 0
execute if entity @s[tag=couveciel.monstres.racine.ptereine] unless entity @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}] run return 0
execute if entity @s[tag=couveciel.monstres.racine.pteroi] as @e[type=minecraft:item_display,tag=couveciel.monstres.racine.ptereine,scores={moteur.mort=0}] on vehicle run function couveciel:monstres/couple/furieux
execute if entity @s[tag=couveciel.monstres.racine.ptereine] as @e[type=minecraft:item_display,tag=couveciel.monstres.racine.pteroi,scores={moteur.mort=0}] on vehicle run function couveciel:monstres/couple/furieux
execute if entity @s[tag=couveciel.monstres.racine.pteroi] run title @a[distance=..64] actionbar {text:"Ptéreine est furieuse !",color:"red",bold:true}
execute if entity @s[tag=couveciel.monstres.racine.ptereine] run title @a[distance=..64] actionbar {text:"Ptéroi est furieux !",color:"red",bold:true}
playsound minecraft:entity.ender_dragon.growl hostile @a[distance=..64] ~ ~ ~ 2 1.3
