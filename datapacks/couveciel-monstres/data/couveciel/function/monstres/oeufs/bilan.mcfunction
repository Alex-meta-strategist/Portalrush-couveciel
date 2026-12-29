# Le couple est vaincu : qui a gagné la course aux œufs ? Les voleurs s'arrêtent là.
scoreboard players set #lance couveciel.var 2
execute unless score #joueurs couveciel.var matches 0.. run scoreboard players set #joueurs couveciel.var 0
execute unless score #voleurs couveciel.var matches 0.. run scoreboard players set #voleurs couveciel.var 0
scoreboard players operation #vuj couveciel.monstres.var = #joueurs couveciel.var
scoreboard players operation #vuv couveciel.monstres.var = #voleurs couveciel.var
execute if score #joueurs couveciel.var > #voleurs couveciel.var run tellraw @a ["",{text:"Course aux œufs gagnée, ",color:"green",bold:true},{score:{name:"#vuj",objective:"couveciel.monstres.var"},color:"green"},{text:" à "},{score:{name:"#vuv",objective:"couveciel.monstres.var"},color:"red"},{text:" ! Une récompense est dans ton sac."}]
execute if score #joueurs couveciel.var > #voleurs couveciel.var as @a[tag=moteur.proie] run loot give @s loot couveciel:coffres/course
execute unless score #joueurs couveciel.var > #voleurs couveciel.var run tellraw @a ["",{text:"Les Chapardœufs gagnent la course aux œufs, ",color:"red",bold:true},{score:{name:"#vuv",objective:"couveciel.monstres.var"},color:"red"},{text:" à "},{score:{name:"#vuj",objective:"couveciel.monstres.var"},color:"green"},{text:". Il y aura une revanche."}]
