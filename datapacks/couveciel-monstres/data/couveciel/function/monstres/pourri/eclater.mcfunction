execute as @a[tag=moteur.proie,distance=..2] run function moteur:frapper {degats:3.2,magie:50,element:"sift",par:""}
effect give @a[tag=moteur.proie,distance=..2] minecraft:slowness 2 0 true
particle minecraft:item_slime ~ ~.2 ~ .7 .2 .7 0.1 30 normal @a[distance=..64]
particle minecraft:sneeze ~ ~.4 ~ .6 .2 .6 0.02 12 normal @a[distance=..64]
playsound minecraft:entity.turtle.egg_break hostile @a[distance=..48] ~ ~ ~ 1.6 0.7
kill @s
