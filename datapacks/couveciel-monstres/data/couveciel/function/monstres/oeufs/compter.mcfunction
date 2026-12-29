execute unless score #joueurs couveciel.var matches 0.. run scoreboard players set #joueurs couveciel.var 0
execute unless score #voleurs couveciel.var matches 0.. run scoreboard players set #voleurs couveciel.var 0
scoreboard players operation #vuj couveciel.monstres.var = #joueurs couveciel.var
scoreboard players operation #vuv couveciel.monstres.var = #voleurs couveciel.var
title @a actionbar ["",{text:"Œufs   ",color:"white"},{text:"toi et ton groupe ",color:"green"},{score:{name:"#vuj",objective:"couveciel.monstres.var"},color:"green",bold:true},{text:"   voleurs ",color:"red"},{score:{name:"#vuv",objective:"couveciel.monstres.var"},color:"red",bold:true}]
