# Exécutée à un œuf : le voleur sort d'une cachette, à quelques pas.
scoreboard players set #presse couveciel.var 34
execute store result storage couveciel:tmp a.cap int 1 run random value 0..359
function couveciel:monstres/voleur/chercher with storage couveciel:tmp a
