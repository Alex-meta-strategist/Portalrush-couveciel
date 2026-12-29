# Attend que chaque coffre soit chargé, puis le remplace par un coffre neuf.
execute unless loaded 28 61 45 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 46 60 29 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -6 59 -20 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -70 136 -19 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -66 136 -13 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -21 80 0 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -50 99 -21 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded -67 116 5 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 71 137 -20 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 62 156 -53 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 92 181 -48 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 40 181 -48 run return run schedule function couveciel:butin/remplir 20t replace
execute unless loaded 51 181 -25 run return run schedule function couveciel:butin/remplir 20t replace
data merge block 28 61 45 {Items:[]}
setblock 28 61 45 minecraft:air
setblock 28 61 45 minecraft:chest[facing=north]{LootTable:"couveciel:coffres/camp"}
data merge block 46 60 29 {Items:[]}
setblock 46 60 29 minecraft:air
setblock 46 60 29 minecraft:chest[facing=north]{LootTable:"couveciel:coffres/camp"}
data merge block -6 59 -20 {Items:[]}
setblock -6 59 -20 minecraft:air
setblock -6 59 -20 minecraft:chest[facing=west]{LootTable:"couveciel:coffres/os"}
data merge block -70 136 -19 {Items:[]}
setblock -70 136 -19 minecraft:air
setblock -70 136 -19 minecraft:chest[facing=south]{LootTable:"couveciel:coffres/couvee"}
data merge block -66 136 -13 {Items:[]}
setblock -66 136 -13 minecraft:air
setblock -66 136 -13 minecraft:chest[facing=north]{LootTable:"couveciel:coffres/couvee"}
data merge block -21 80 0 {Items:[]}
setblock -21 80 0 minecraft:air
setblock -21 80 0 minecraft:chest[facing=west]{LootTable:"couveciel:coffres/nid"}
data merge block -50 99 -21 {Items:[]}
setblock -50 99 -21 minecraft:air
setblock -50 99 -21 minecraft:chest[facing=south]{LootTable:"couveciel:coffres/nid"}
data merge block -67 116 5 {Items:[]}
setblock -67 116 5 minecraft:air
setblock -67 116 5 minecraft:chest[facing=north]{LootTable:"couveciel:coffres/nid"}
data merge block 71 137 -20 {Items:[]}
setblock 71 137 -20 minecraft:air
setblock 71 137 -20 minecraft:chest[facing=west]{LootTable:"couveciel:coffres/nid"}
data merge block 62 156 -53 {Items:[]}
setblock 62 156 -53 minecraft:air
setblock 62 156 -53 minecraft:chest[facing=south]{LootTable:"couveciel:coffres/nid"}
data merge block 92 181 -48 {Items:[]}
setblock 92 181 -48 minecraft:air
setblock 92 181 -48 minecraft:chest[facing=west]{LootTable:"couveciel:coffres/couple"}
data merge block 40 181 -48 {Items:[]}
setblock 40 181 -48 minecraft:air
setblock 40 181 -48 minecraft:chest[facing=east]{LootTable:"couveciel:coffres/couple"}
data merge block 51 181 -25 {Items:[]}
setblock 51 181 -25 minecraft:air
setblock 51 181 -25 minecraft:chest[facing=north]{LootTable:"couveciel:coffres/couple"}
forceload remove 28 45
forceload remove 46 29
forceload remove -6 -20
forceload remove -70 -19
forceload remove -66 -13
forceload remove -21 0
forceload remove -50 -21
forceload remove -67 5
forceload remove 71 -20
forceload remove 62 -53
forceload remove 92 -48
forceload remove 40 -48
forceload remove 51 -25
# Ces deux tronçons doivent rester chargés : le moteur s'en sert pour ses calculs.
forceload add -1 -1 0 0
tellraw @a {text:"Les coffres sont de nouveau pleins.",color:"green"}
