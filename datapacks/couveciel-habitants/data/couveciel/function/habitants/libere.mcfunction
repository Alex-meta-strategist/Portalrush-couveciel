# Un habitant trop loin des joueurs est retiré : il réapparaîtra à son poste (appelé par #gardes:libere).
execute unless entity @s[tag=couveciel.habitant] run return 0
execute store result storage couveciel:tmp n int 1 run scoreboard players get @s gardes.poste
data modify storage couveciel:tmp etat set value 0
function couveciel:habitants/noter with storage couveciel:tmp
