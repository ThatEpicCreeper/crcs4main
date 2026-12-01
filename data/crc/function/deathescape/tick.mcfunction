#scoreboard vars
scoreboard objectives add deCurrentRound dummy
scoreboard objectives add deInGame dummy
scoreboard objectives add deInRound dummy
scoreboard objectives add deStartTimer dummy
scoreboard objectives add deIntermission dummy
scoreboard objectives add deRoundCD dummy
scoreboard objectives add deRunnersLeft dummy
scoreboard objectives add deOnDeath deathCount
scoreboard objectives add deOnKill totalKillCount
scoreboard objectives add deDeathSequence dummy
scoreboard objectives add deEndSequence dummy
scoreboard objectives add deTotalKills totalKillCount


#display game
team add deDisplay
team modify deDisplay color gold
team join deDisplay De
team modify deDisplay suffix {"text":"ath Escape","color":"gold"}

team add deDisplayRound
team modify deDisplayRound color yellow
execute if score dummy deInGame matches 1.. run team join deDisplayRound Map:
execute if score dummy deInGame matches 1.. run team modify deDisplayRound suffix {"text":" You're Under Arrest","color":"yellow"}

#start timer
execute unless score dummy deStartTimer matches ..-101 run scoreboard players remove dummy deStartTimer 1

execute if score dummy deStartTimer matches 900 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 900 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 900 run tellraw @a ["",{"text":"Welcome to Target Hunters!","bold":true,"color":"aqua"},{"text":"\n\n"},{"text":"In this game, the target must survive the hunt, while the hunters eliminate them!","color":"green"}]
execute if score dummy deStartTimer matches 900 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 330 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 330 run tellraw @a {"text":"The game will begin shortly...","color":"red"}

execute if score dummy deStartTimer matches 250 run function crc:deathescape/newround
execute if score dummy deStartTimer matches 250 run scoreboard players set dummy deInGame 1


