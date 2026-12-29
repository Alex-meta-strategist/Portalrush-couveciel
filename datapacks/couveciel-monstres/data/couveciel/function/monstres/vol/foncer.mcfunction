$execute positioned $(x) $(y) $(z) if entity @s[distance=..1.3] run return run function couveciel:monstres/vol/toucher {x:$(x),y:$(y),z:$(z)}
$execute facing $(x) $(y) $(z) run tp @s ^ ^ ^1.05
$execute facing $(x) $(y) $(z) run rotate @s ~ 0
execute rotated as @s on passengers on passengers run rotate @s ~ 0
