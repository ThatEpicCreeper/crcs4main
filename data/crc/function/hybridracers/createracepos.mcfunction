summon minecraft:marker ~ ~ ~ {Tags:["racePos","newRacePos"]}
$scoreboard players set @e[type=minecraft:marker,tag=newRacePos] hrRacePos $(pos)
tag @e[type=minecraft:marker,tag=newRacePos] remove newRacePos