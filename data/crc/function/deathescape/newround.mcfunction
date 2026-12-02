
gamemode adventure @a[team=!spec]
scoreboard players operation dummy deCurrentRound += 1 constant
scoreboard players set dummy deInRound 1
scoreboard players set dummy deRunnersLeft 3
scoreboard players set dummy deGate1Timer -100
scoreboard players set dummy deGate2Timer -100
scoreboard players set dummy deGate3Timer -100
scoreboard players set dummy deExitTimer -100
tag @a remove deRunner
tag @a remove deHunter

clear @a
effect clear @a

effect give @a instant_health 1 5 true
effect give @a[team=!spec] minecraft:saturation 20 2 true
effect give @a[team=!spec] minecraft:regeneration 20 4 true
effect give @a[team=!spec] minecraft:resistance 20 4 true
effect give @a[team=!spec] minecraft:fire_resistance 20 2 true

function crc:resetcolor

# teams
execute if score dummy deCurrentRound matches 1 run tag @a[team=player1] add deHunter
execute if score dummy deCurrentRound matches 2 run tag @a[team=player2] add deHunter
execute if score dummy deCurrentRound matches 3 run tag @a[team=player3] add deHunter
execute if score dummy deCurrentRound matches 4 run tag @a[team=player4] add deHunter

tag @a[team=!spec,tag=!deHunter] add deRunner

execute as @a[team=player1,tag=deHunter] at @s run team modify player1 color red
execute as @a[team=player2,tag=deHunter] at @s run team modify player2 color red
execute as @a[team=player3,tag=deHunter] at @s run team modify player3 color red
execute as @a[team=player4,tag=deHunter] at @s run team modify player4 color red

execute as @a[team=player1,tag=deRunner] at @s run team modify player1 color blue
execute as @a[team=player2,tag=deRunner] at @s run team modify player2 color blue
execute as @a[team=player3,tag=deRunner] at @s run team modify player3 color blue
execute as @a[team=player4,tag=deRunner] at @s run team modify player4 color blue

# go to spawn
tp @a[tag=deRunner] @e[type=marker,limit=1,sort=nearest,tag=deRunnerSpawn]
tp @a[team=spec] @e[type=marker,limit=1,sort=nearest,tag=deRunnerSpawn]
tp @a[tag=deHunter] @e[type=marker,limit=1,sort=nearest,tag=deHunterSpawn]

function crc:deathescape/resetgates
function crc:deathescape/giveitems

scoreboard players set dummy deRoundStartTimer 641

tellraw @a ["",{"text":"====================","italic":true,"color":"gray"},{"text":"\n"},{"text":"Runners:","color":"blue"},{"text":" ","color":"aqua"},{"selector":"@a[tag=deRunner,team=!spec]","color":"aqua"},{"text":"\n"},{"text":"VS","bold":true,"color":"gold"},{"text":"\n"},{"text":"Hunter: ","color":"red"},{"selector":"@a[tag=deHunter,team=!spec]","color":"light_purple"},{"text":"\n"},{"text":"====================","bold":true,"color":"gray"}]
