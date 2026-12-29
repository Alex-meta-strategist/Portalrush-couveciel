# Un œuf d'un nid sans joueur part dans une hotte.
scoreboard players set #course couveciel.var 75
execute store result score #n couveciel.monstres.var run random value 0..12
execute if score #n couveciel.monstres.var matches 0 unless score #o0 couveciel.var matches 2.. positioned -70.5 136 -15.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/0
execute if score #n couveciel.monstres.var matches 1 unless score #o1 couveciel.var matches 2.. positioned -70.5 136 -17.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/1
execute if score #n couveciel.monstres.var matches 2 unless score #o2 couveciel.var matches 2.. positioned -68.5 136 -17.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/2
execute if score #n couveciel.monstres.var matches 3 unless score #o3 couveciel.var matches 2.. positioned -19.5 80 1.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/3
execute if score #n couveciel.monstres.var matches 4 unless score #o4 couveciel.var matches 2.. positioned -20.5 80 4.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/4
execute if score #n couveciel.monstres.var matches 5 unless score #o5 couveciel.var matches 2.. positioned -51.5 99 -20.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/5
execute if score #n couveciel.monstres.var matches 6 unless score #o6 couveciel.var matches 2.. positioned -48.5 99 -19.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/6
execute if score #n couveciel.monstres.var matches 7 unless score #o7 couveciel.var matches 2.. positioned -67.5 116 5.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/7
execute if score #n couveciel.monstres.var matches 8 unless score #o8 couveciel.var matches 2.. positioned -68.5 116 2.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/8
execute if score #n couveciel.monstres.var matches 9 unless score #o9 couveciel.var matches 2.. positioned 71.5 137 -18.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/9
execute if score #n couveciel.monstres.var matches 10 unless score #o10 couveciel.var matches 2.. positioned 69.5 137 -16.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/10
execute if score #n couveciel.monstres.var matches 11 unless score #o11 couveciel.var matches 2.. positioned 64.5 156 -52.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/11
execute if score #n couveciel.monstres.var matches 12 unless score #o12 couveciel.var matches 2.. positioned 66.5 156 -50.5 unless entity @a[gamemode=!spectator,distance=..26] run return run function couveciel:monstres/oeufs/perdre/12
