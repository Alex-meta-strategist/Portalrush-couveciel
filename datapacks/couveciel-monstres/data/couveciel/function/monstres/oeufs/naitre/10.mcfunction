scoreboard players set #o10 couveciel.var 1
summon minecraft:item_display ~ ~.62 ~ {Tags:["couveciel.coquille"],view_range:1.5f,brightness:{sky:15,block:13},Rotation:[310f,0f],item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"couveciel:oeuf_nid"}},item_display:"none",transformation:{translation:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],scale:[1.25f,1.25f,1.25f],right_rotation:[0f,0f,0f,1f]}}
summon minecraft:interaction ~ ~ ~ {Tags:["couveciel.oeuf","couveciel.oeuf.10"],width:1.2f,height:1.4f,response:1b}
