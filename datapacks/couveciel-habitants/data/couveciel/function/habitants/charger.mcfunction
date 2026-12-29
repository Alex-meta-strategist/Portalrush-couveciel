# Au chargement : prépare les compteurs et lance la boucle.
scoreboard objectives add couveciel.var dummy
scoreboard objectives add couveciel.etat dummy
scoreboard objectives add couveciel.absent dummy
execute unless score #peuplee couveciel.var matches 1 run function couveciel:habitants/tous_presents
schedule function couveciel:habitants/boucle 2s replace
