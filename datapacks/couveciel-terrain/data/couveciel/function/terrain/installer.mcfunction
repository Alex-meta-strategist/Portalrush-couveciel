# Monte les bâtiments. À relancer pour réparer l'île : /function couveciel:terrain/installer
# Pendant le montage, aucun habitant n'apparaît.
scoreboard players set #montage couveciel.var 1
setworldspawn 0 61 70 180 0
tellraw @a {text:"Couveciel : préparation...",color:"gold"}
function couveciel:terrain/termine
