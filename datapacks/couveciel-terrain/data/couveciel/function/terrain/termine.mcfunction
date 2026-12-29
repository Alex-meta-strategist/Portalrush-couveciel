# Ce tronçon doit rester chargé : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
execute unless score #installe couveciel.var matches 1 run execute as @a run function couveciel:depart
scoreboard players set #installe couveciel.var 1
scoreboard players set #montage couveciel.var 0
tellraw @a {text:"Couveciel est prête.",color:"green"}
