
execute as @e[type=marker,tag=deGateSwitch1] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run scoreboard players set dummy deGate1Timer 500
execute as @e[type=marker,tag=deGateSwitch1] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run setblock ~ ~ ~ air
execute as @e[type=marker,tag=deGateSwitch2] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run scoreboard players set dummy deGate2Timer 600
execute as @e[type=marker,tag=deGateSwitch2] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run setblock ~ ~ ~ air
execute as @e[type=marker,tag=deGateSwitch3] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run scoreboard players set dummy deGate3Timer 700
execute as @e[type=marker,tag=deGateSwitch3] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run setblock ~ ~ ~ air
execute as @e[type=marker,tag=deEscapeSwitch] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run scoreboard players set dummy deExitTimer 600
execute as @e[type=marker,tag=deEscapeSwitch] at @s run execute if block ~ ~ ~ minecraft:stone_button[powered=true] run setblock ~ ~ ~ air

execute if score dummy deGate1Timer matches 500 run tellraw @a ["",{"text":"Gate 1 Switch ","bold":true,"color":"aqua"},{"text":"has been activated! It will open in 20 seconds.","color":"green"}]
execute if score dummy deGate2Timer matches 600 run tellraw @a ["",{"text":"Gate 2 Switch ","bold":true,"color":"aqua"},{"text":"has been activated! It will open in 25 seconds.","color":"green"}]
execute if score dummy deGate3Timer matches 700 run tellraw @a ["",{"text":"Gate 3 Switch ","bold":true,"color":"aqua"},{"text":"has been activated! It will open in 30 seconds.","color":"green"}]
execute if score dummy deExitTimer matches 600 run tellraw @a ["",{"text":"The Escape Zone ","bold":true,"color":"red"},{"text":"has been activated! It will extract in 30 seconds.","color":"green"}]

execute if score dummy deGate1Timer matches 500 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1
execute if score dummy deGate2Timer matches 600 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1
execute if score dummy deGate3Timer matches 700 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1
execute if score dummy deExitTimer matches 600 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1

# gates
execute unless score dummy deGate1Timer matches ..-101 run scoreboard players remove dummy deGate1Timer 1
execute unless score dummy deGate2Timer matches ..-101 run scoreboard players remove dummy deGate2Timer 1
execute unless score dummy deGate3Timer matches ..-101 run scoreboard players remove dummy deGate3Timer 1
execute unless score dummy deExitTimer matches ..-101 run scoreboard players remove dummy deExitTimer 1

execute if score dummy deGate1Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec = dummy deGate1Timer
execute if score dummy deGate1Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec -= 100 constant
execute if score dummy deGate1Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec /= 20 constant
execute if score dummy deGate1Timer matches 100.. run title @a times 0 10 5
execute if score dummy deGate1Timer matches 100.. run title @a actionbar ["",{"text":"Gate 1 ","bold":true,"color":"gold"},{"text":"will open in ","bold":true,"color":"green"},{"score":{"name":"dummy","objective":"deCurrentGateSec"},"bold":true,"color":"yellow"},{"text":" seconds","bold":true,"color":"yellow"}]

execute if score dummy deGate2Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec = dummy deGate2Timer
execute if score dummy deGate2Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec -= 100 constant
execute if score dummy deGate2Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec /= 20 constant
execute if score dummy deGate2Timer matches 100.. run title @a times 0 10 5
execute if score dummy deGate2Timer matches 100.. run title @a actionbar ["",{"text":"Gate 2 ","bold":true,"color":"gold"},{"text":"will open in ","bold":true,"color":"green"},{"score":{"name":"dummy","objective":"deCurrentGateSec"},"bold":true,"color":"yellow"},{"text":" seconds","bold":true,"color":"yellow"}]

execute if score dummy deGate3Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec = dummy deGate3Timer
execute if score dummy deGate3Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec -= 100 constant
execute if score dummy deGate3Timer matches 100.. run scoreboard players operation dummy deCurrentGateSec /= 20 constant
execute if score dummy deGate3Timer matches 100.. run title @a times 0 10 5
execute if score dummy deGate3Timer matches 100.. run title @a actionbar ["",{"text":"Gate 3 ","bold":true,"color":"gold"},{"text":"will open in ","bold":true,"color":"green"},{"score":{"name":"dummy","objective":"deCurrentGateSec"},"bold":true,"color":"yellow"},{"text":" seconds","bold":true,"color":"yellow"}]

execute if score dummy deExitTimer matches 1.. run scoreboard players operation dummy deCurrentGateSec = dummy deExitTimer
execute if score dummy deExitTimer matches 1.. run scoreboard players operation dummy deCurrentGateSec /= 20 constant
execute if score dummy deExitTimer matches 1.. run title @a times 0 10 5
execute if score dummy deExitTimer matches 1.. run title @a actionbar ["",{"text":"The Exit ","bold":true,"color":"gold"},{"text":"will extract in ","bold":true,"color":"green"},{"score":{"name":"dummy","objective":"deCurrentGateSec"},"bold":true,"color":"yellow"},{"text":" seconds","bold":true,"color":"yellow"}]

execute if score dummy deGate1Timer matches 100 run tellraw @a ["",{"text":"Gate 1 ","bold":true,"color":"light_purple"},{"text":"has opened!","color":"light_purple"}]
execute if score dummy deGate1Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate1Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate1Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:yellow_stained_glass
execute if score dummy deGate1Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:yellow_stained_glass
execute if score dummy deGate1Timer matches 100 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deGate1Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s deZonesSurvived 1
execute if score dummy deGate1Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s thisGameScore 3
execute if score dummy deGate1Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run tellraw @s ["",{"text":"+3 Score ","color":"green"},{"text":"(Gate Open)","color":"aqua"}]

execute if score dummy deGate1Timer matches 81 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"will open in ","color":"red"},{"text":"4 seconds.","color":"light_purple"}]
execute if score dummy deGate1Timer matches 81 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.8 1
execute if score dummy deGate1Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate1Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate1Timer matches 1 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"has opened!","color":"red"}]
execute if score dummy deGate1Timer matches 1 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deGate2Timer matches 100 run tellraw @a ["",{"text":"Gate 2 ","bold":true,"color":"light_purple"},{"text":"has opened!","color":"light_purple"}]
execute if score dummy deGate2Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate2Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate2Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:yellow_stained_glass
execute if score dummy deGate2Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:yellow_stained_glass
execute if score dummy deGate2Timer matches 100 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deGate2Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s deZonesSurvived 1
execute if score dummy deGate2Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s thisGameScore 3
execute if score dummy deGate2Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run tellraw @s ["",{"text":"+3 Score ","color":"green"},{"text":"(Gate Open)","color":"aqua"}]

execute if score dummy deGate2Timer matches 81 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"will open in ","color":"red"},{"text":"4 seconds.","color":"light_purple"}]
execute if score dummy deGate2Timer matches 81 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.8 1
execute if score dummy deGate2Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate2Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate2Timer matches 1 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"has opened!","color":"red"}]
execute if score dummy deGate2Timer matches 1 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deGate3Timer matches 100 run tellraw @a ["",{"text":"Gate 3 ","bold":true,"color":"light_purple"},{"text":"has opened!","color":"light_purple"}]
execute if score dummy deGate3Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate3Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateOpenEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate3Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:yellow_stained_glass
execute if score dummy deGate3Timer matches 100 run execute as @e[type=minecraft:marker,tag=deGateCloseEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:yellow_stained_glass
execute if score dummy deGate3Timer matches 100 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deGate3Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s deZonesSurvived 1
execute if score dummy deGate3Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run scoreboard players add @s thisGameScore 3
execute if score dummy deGate3Timer matches 100 run execute as @a[tag=deRunner,gamemode=!spectator] at @s run tellraw @s ["",{"text":"+3 Score ","color":"green"},{"text":"(Gate Open)","color":"aqua"}]

execute if score dummy deGate3Timer matches 81 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"will open in ","color":"red"},{"text":"4 seconds.","color":"light_purple"}]
execute if score dummy deGate3Timer matches 81 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.8 1
execute if score dummy deGate3Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deGate3Timer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air
execute if score dummy deGate3Timer matches 1 run tellraw @a ["",{"text":"The Hunter Gate ","bold":true,"color":"red"},{"text":"has opened!","color":"red"}]
execute if score dummy deGate3Timer matches 1 run execute as @a at @s run playsound minecraft:block.piston.contract master @s ~ ~ ~ 0.8 1

execute if score dummy deExitTimer matches 1 run function crc:deathescape/endround 
