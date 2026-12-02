
execute if score dummy deExitTimer matches 0.. run tellraw @a {"text":"The Escape Zone has extracted","color":"aqua"}
execute if score dummy deExitTimer matches 0.. run execute as @e[type=marker,tag=deEscapeZone] at @s run execute if entity @a[team=!spec,distance=..2.8,tag=deRunner] run tellraw @a ["",{"text":"Extracted Players: ","bold":true,"color":"gold"},{"selector":"@a[team=!spec,distance=..2.8,tag=deRunner]","color":"yellow"}]
execute if score dummy deExitTimer matches 0.. run execute as @e[type=marker,tag=deEscapeZone] at @s run execute unless entity @a[team=!spec,distance=..2.8,tag=deRunner] run tellraw @a ["",{"text":"Extracted Players: ","bold":true,"color":"gold"},{"text":"None","bold":true,"color":"gray"}]

execute if score dummy deExitTimer matches 0.. run execute as @e[type=marker,tag=deEscapeZone] at @s run execute as @a[team=!spec,distance=..2.8,tag=deRunner] at @s run scoreboard players add @s thisGameScore 5
execute if score dummy deExitTimer matches 0.. run execute as @e[type=marker,tag=deEscapeZone] at @s run execute as @a[team=!spec,distance=..2.8,tag=deRunner] at @s run tellraw @s ["",{"text":"+5 Score ","color":"green"},{"text":"(Extracted)","color":"aqua"}]
execute if score dummy deExitTimer matches 0.. run execute as @e[type=marker,tag=deEscapeZone] at @s run execute as @a[team=!spec,distance=..2.8,tag=deRunner] at @s run scoreboard players add @s deZonesSurvived 1

execute if score dummy deRunnersLeft matches 0 run tellraw @a {"text":"All runners were eliminated! o_o","bold":true,"color":"red"}
execute if score dummy deRunnersLeft matches 0 run execute as @a[tag=deHunter] at @s run scoreboard players add @s thisGameScore 3
execute if score dummy deRunnersLeft matches 0 run execute as @a[tag=deHunter] at @s run tellraw @s ["",{"text":"+3 Score ","color":"green"},{"text":"(Full Wipe Bonus)","color":"aqua"}]

execute as @a at @s run playsound minecraft:item.totem.use master @s ~ ~ ~ 0.8 1.2

gamemode spectator @a
clear @a

scoreboard players set dummy deGate1Timer -100
scoreboard players set dummy deGate2Timer -100
scoreboard players set dummy deGate3Timer -100
scoreboard players set dummy deExitTimer -100
scoreboard players set dummy deInRound 0
tag @a remove deRunner
tag @a remove deHunter

execute as @a at @s run attribute @s minecraft:knockback_resistance modifier remove de_runner
execute as @a at @s run attribute @s minecraft:armor modifier remove de_runner
execute as @a at @s run attribute @s minecraft:armor_toughness modifier remove de_runner

execute if score dummy deCurrentRound matches ..3 run scoreboard players set dummy deRoundCD 201
execute if score dummy deCurrentRound matches 4.. run scoreboard players set dummy deEndSequence 601

execute as @a at @s run function de2_ost:stop