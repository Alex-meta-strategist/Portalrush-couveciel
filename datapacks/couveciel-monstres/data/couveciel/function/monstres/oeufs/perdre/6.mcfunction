scoreboard players set #o6 couveciel.var 3
scoreboard players add #voleurs couveciel.var 1
execute as @n[type=minecraft:interaction,tag=couveciel.oeuf.6,distance=..3] at @s run function couveciel:monstres/oeufs/enlever
tellraw @a {text:"Les Chapardœufs viennent de vider un nid. Dépêche-toi !",color:"yellow"}
function couveciel:monstres/oeufs/compter
