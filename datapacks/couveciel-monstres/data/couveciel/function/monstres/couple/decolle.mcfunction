# Au suivant.
scoreboard players set #suivant couveciel.var 0
execute if entity @s[tag=couveciel.monstres.pteroi] run scoreboard players set #suivant couveciel.var 1
scoreboard players set #attente couveciel.var 22
title @a[distance=..64] actionbar {text:"Il s'envole ! Surveille le cercle rouge au sol",color:"gold",bold:true}
