# La première fois seulement : remplit les coffres, puis monte l'île.
execute unless score #installe couveciel.var matches 1 run function couveciel:butin/reinitialiser
execute unless score #installe couveciel.var matches 1 run function couveciel:terrain/installer
