#scoreboard vars
scoreboard objectives add deCurrentRound dummy
scoreboard objectives add deInGame dummy
scoreboard objectives add deInRound dummy
scoreboard objectives add deStartTimer dummy
scoreboard objectives add deRoundStartTimer dummy
scoreboard objectives add deIntermission dummy
scoreboard objectives add deRoundCD dummy
scoreboard objectives add deRunnersLeft dummy
scoreboard objectives add deOnDeath deathCount
scoreboard objectives add deOnKill totalKillCount
scoreboard objectives add deDeathSequence dummy
scoreboard objectives add deEndSequence dummy
scoreboard objectives add deFlightTime dummy
scoreboard objectives add deGate1Timer dummy
scoreboard objectives add deGate2Timer dummy
scoreboard objectives add deGate3Timer dummy
scoreboard objectives add deExitTimer dummy
scoreboard objectives add deCurrentGateSec dummy
scoreboard objectives add deTotalKills totalKillCount
scoreboard objectives add deZonesSurvived dummy
scoreboard objectives add deArrowsFired minecraft.used:minecraft.bow


#display game
team add deDisplay
team modify deDisplay color gold
team join deDisplay De
team modify deDisplay suffix {"text":"ath Escape","color":"gold"}

team add deDisplayRound
team modify deDisplayRound color yellow
execute if score dummy deInGame matches 1.. run team join deDisplayRound Map:
execute if score dummy deInGame matches 1.. run team modify deDisplayRound suffix {"text":" 체포하겠어 (You're Under Arrest)","color":"yellow"}

# hunter resistance
execute if score dummy deInRound matches 1.. run effect give @a[tag=deHunter] minecraft:resistance 10 4 true
execute if score dummy deInRound matches 1.. run effect give @a[tag=deHunter] minecraft:strength 10 9 true

execute if score dummy deInRound matches 1.. run effect give @a[tag=deRunner] minecraft:resistance 10 3 true
execute if score dummy deInRound matches 1.. run effect give @a[tag=deRunner] minecraft:weakness 10 4 true

execute if score dummy deInRound matches 1.. run execute as @a[tag=deRunner] at @s run attribute @s minecraft:knockback_resistance modifier add de_runner 0.5 add_value
execute if score dummy deInRound matches 1.. run execute as @a[tag=deRunner] at @s run attribute @s minecraft:armor modifier add de_runner 20 add_value
execute if score dummy deInRound matches 1.. run execute as @a[tag=deRunner] at @s run attribute @s minecraft:armor_toughness modifier add de_runner 20 add_value

execute if score dummy deInGame matches 1.. run effect give @a saturation 1 1 true
execute if score dummy deInGame matches 1.. run effect give @a night_vision 25 1 true

# no team attack arrow
execute if score dummy deInGame matches 1.. run scoreboard players add @e[type=arrow] deFlightTime 1
#execute if score dummy deInGame matches 1.. run execute as @e[type=arrow,scores={deFlightTime=2..}] at @s run execute if entity @a[tag=deRunner,distance=..0.3] run kill @s
execute if score dummy deInGame matches 1.. run execute as @a[tag=deRunner,gamemode=!spectator] at @s run execute positioned ~ ~ ~ run kill @e[type=arrow,scores={deFlightTime=2..},distance=..0.9]
execute if score dummy deInGame matches 1.. run execute as @a[tag=deRunner,gamemode=!spectator] at @s run execute positioned ~ ~0.4 ~ run kill @e[type=arrow,scores={deFlightTime=2..},distance=..0.9]
execute if score dummy deInGame matches 1.. run execute as @a[tag=deRunner,gamemode=!spectator] at @s run execute positioned ~ ~0.8 ~ run kill @e[type=arrow,scores={deFlightTime=2..},distance=..0.9]
execute if score dummy deInGame matches 1.. run execute as @a[tag=deRunner,gamemode=!spectator] at @s run execute positioned ~ ~1.2 ~ run kill @e[type=arrow,scores={deFlightTime=2..},distance=..0.9]
execute if score dummy deInGame matches 1.. run execute as @a[tag=deRunner,gamemode=!spectator] at @s run execute positioned ~ ~1.4 ~ run kill @e[type=arrow,scores={deFlightTime=2..},distance=..0.9]


# on kill
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deRunner] at @s run scoreboard players remove @s thisGameScore 10
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deRunner] at @s run tellraw @s ["",{"text":"-10 Score ","color":"green"},{"text":"(Team Kill?)","color":"aqua"}]
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deHunter] at @s run scoreboard players add @s thisGameScore 5
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deHunter] at @s run tellraw @s ["",{"text":"+5 Score ","color":"green"},{"text":"(Kill)","color":"aqua"}]
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deHunter] at @s run effect give @s blindness 4 4 true
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnKill=1..},tag=deHunter] at @s run effect give @s weakness 3 0 true
execute as @a[scores={deOnKill=1..}] at @s run scoreboard players set @s deOnKill 0

# on death
execute as @a at @s run execute if score @s deDeathSequence matches 1.. run scoreboard players remove @s deDeathSequence 1

execute if score dummy deInGame matches 1.. run execute as @a[scores={deDeathSequence=1..}] at @s run tp @s @r[tag=deHunter,gamemode=!spectator,limit=1,sort=nearest]
execute if score dummy deInGame matches 1.. run execute as @a[scores={deDeathSequence=1..}] at @s run gamemode spectator @s

execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnDeath=1..}] at @s run execute as @a at @s run playsound minecraft:entity.wither.death master @s ~ ~ ~ 0.6 2
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnDeath=1..}] at @s run scoreboard players set @s deDeathSequence 9
execute if score dummy deInGame matches 1.. run execute as @a[scores={deOnDeath=1..}] at @s run scoreboard players operation dummy deRunnersLeft -= 1 constant
execute as @a[scores={deOnDeath=1..}] at @s run scoreboard players set @s deOnDeath 0

# run gate logic
execute if score dummy deInGame matches 1.. run function crc:deathescape/gates

# game end when no runners
execute if score dummy deInRound matches 1.. run execute if score dummy deRunnersLeft matches 0 run function crc:deathescape/endround

#start timer
execute unless score dummy deStartTimer matches ..-101 run scoreboard players remove dummy deStartTimer 1
execute unless score dummy deRoundStartTimer matches ..-101 run scoreboard players remove dummy deRoundStartTimer 1

execute if score dummy deStartTimer matches 900 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 900 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 900 run tellraw @a ["",{"text":"Welcome to Death Escape!","bold":true,"color":"aqua"},{"text":"\n\n"},{"text":"In this game, the runners must make it to the end of the obstacle course, before the hunter kills them!","color":"green"}]
execute if score dummy deStartTimer matches 900 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 800 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 800 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 800 run tellraw @a {"text":"Runners get a punch bow (with limited arrows) to keep the hunter away.\n\nThe hunter cannot take damage, but they can take knockback.","color":"green"}
execute if score dummy deStartTimer matches 800 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 700 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 700 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 700 run tellraw @a {"text":"There are gates that the runners need to open to progress.\n\nRunners should press the switch, then defend the gate until it opens!","color":"green"}
execute if score dummy deStartTimer matches 700 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 600 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 600 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 600 run tellraw @a {"text":"Make sure to be within the gate close (marked by yellow) when it closes!\n\nThe hunter path (marked by red) will open shortly after the main gate opens.","color":"green"}
execute if score dummy deStartTimer matches 600 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 500 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 500 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 500 run tellraw @a {"text":"The escape zone at the end will extract a while after it is activated.\n\nAny runners within the extraction (escape zone) location will win!\n\nThe hunter must kill the runners before they reach the end!","color":"green"}
execute if score dummy deStartTimer matches 500 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 400 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 400 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deStartTimer matches 400 run tellraw @a ["",{"text":"Scoring for this game (unmultiplied):","bold":true,"color":"green"},{"text":"\n\n"},{"text":"(Runner) A Gate opens and you are still alive -> 3","color":"aqua"},{"text":"\n"},{"text":"(Runner) Extracting at the Escape Zone -> 5","color":"gold"},{"text":"\n"},{"text":"(Runner) Killing another runner -> -10 :(","color":"aqua"},{"text":"\n\n"},{"text":"(Hunter) Getting a kill -> 5","color":"red"},{"text":"\n"},{"text":"(Hunter) Killing all players before extraction bonus -> 3","color":"light_purple"}]
execute if score dummy deStartTimer matches 400 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deStartTimer matches 330 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 0.5 1.5
execute if score dummy deStartTimer matches 330 run tellraw @a {"text":"The game will begin shortly...","color":"red"}

execute if score dummy deStartTimer matches 250 run function crc:deathescape/newround
execute if score dummy deStartTimer matches 250 run scoreboard players set dummy deInGame 1

# round start timer
execute if score dummy deRoundStartTimer matches 640 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"20 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 640 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1

execute if score dummy deRoundStartTimer matches 532 run execute as @a at @s run function de2_ost:play

execute if score dummy deRoundStartTimer matches 440 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"10 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 440 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1
execute if score dummy deRoundStartTimer matches 340 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"5 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 320 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"4 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 300 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"3 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 300 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.2
execute if score dummy deRoundStartTimer matches 280 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"2 seconds.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 280 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.2
execute if score dummy deRoundStartTimer matches 260 run tellraw @a ["",{"text":"The round will begin in ","color":"green"},{"text":"1 second.","color":"aqua"}]
execute if score dummy deRoundStartTimer matches 260 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 1.2
execute if score dummy deRoundStartTimer matches 240 run tellraw @a {"text":"Runners have been released!","color":"blue"}
execute if score dummy deRoundStartTimer matches 240 run execute as @a at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1

execute if score dummy deRoundStartTimer matches 240 run execute as @e[type=minecraft:marker,tag=deRunnerGateNS] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deRoundStartTimer matches 240 run execute as @e[type=minecraft:marker,tag=deRunnerGateEW] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air

execute if score dummy deRoundStartTimer matches 200 run tellraw @a ["",{"text":"The hunter will be released in ","color":"red"},{"text":"10 seconds.","color":"yellow"}]
execute if score dummy deRoundStartTimer matches 200 run execute as @a at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 1 0.5
execute if score dummy deRoundStartTimer matches 1 run tellraw @a {"text":"The hunter has been released!","color":"dark_red"}
execute if score dummy deRoundStartTimer matches 1 run execute as @a at @s run playsound minecraft:entity.ender_dragon.growl master @s ~ ~ ~ 0.5 1.2

execute if score dummy deRoundStartTimer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateNS] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute if score dummy deRoundStartTimer matches 1 run execute as @e[type=minecraft:marker,tag=deHunterGateEW] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air

# round cd control
execute unless score dummy deRoundCD matches ..-101 run scoreboard players remove dummy deRoundCD 1
execute if score dummy deRoundCD matches 1 run function crc:deathescape/newround


# end sequence
execute unless score dummy deEndSequence matches ..-101 run scoreboard players remove dummy deEndSequence 1

execute if score dummy deEndSequence matches 600 run execute as @a at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 0.6 1
execute if score dummy deEndSequence matches 590..600 run scoreboard players set dummy deInGame 0

execute if score dummy deEndSequence matches 10.. run team modify player1 suffix ""
execute if score dummy deEndSequence matches 10.. run team modify player2 suffix ""
execute if score dummy deEndSequence matches 10.. run team modify player3 suffix ""
execute if score dummy deEndSequence matches 10.. run team modify player4 suffix ""

execute if score dummy deEndSequence matches 500 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1
execute if score dummy deEndSequence matches 500 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deEndSequence matches 500 run tellraw @a {"text":"Kills Per Player:","bold":true,"color":"red"}
execute if score dummy deEndSequence matches 500 run execute as @a[team=!spec] at @s run tellraw @a ["",{"selector":"@s","bold":true,"color":"gold"},{"text":" - ","color":"gold"},{"score":{"name":"@s","objective":"deTotalKills"},"color":"gold"}]
execute if score dummy deEndSequence matches 500 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deEndSequence matches 400 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1
execute if score dummy deEndSequence matches 400 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deEndSequence matches 400 run tellraw @a {"text":"Zones Survived (gates opened + extractions):","bold":true,"color":"dark_aqua"}
execute if score dummy deEndSequence matches 400 run execute as @a[team=!spec] at @s run tellraw @a ["",{"selector":"@s","bold":true,"color":"aqua"},{"text":" - ","color":"aqua"},{"score":{"name":"@s","objective":"deZonesSurvived"},"color":"aqua"}]
execute if score dummy deEndSequence matches 400 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deEndSequence matches 300 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1
execute if score dummy deEndSequence matches 300 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deEndSequence matches 300 run tellraw @a {"text":"Arrows Fired:","bold":true,"color":"dark_green"}
execute if score dummy deEndSequence matches 300 run execute as @a[team=!spec] at @s run tellraw @a ["",{"selector":"@s","bold":true,"color":"green"},{"text":" - ","color":"green"},{"score":{"name":"@s","objective":"deArrowsFired"},"color":"green"}]
execute if score dummy deEndSequence matches 300 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deEndSequence matches 200 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1
execute if score dummy deEndSequence matches 200 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}
execute if score dummy deEndSequence matches 200 run tellraw @a {"text":"Scores this game (unmultiplied):","bold":true,"color":"green"}
execute if score dummy deEndSequence matches 200 run execute as @a[team=!spec] at @s run tellraw @a ["",{"selector":"@s","bold":true,"color":"aqua"},{"text":" - ","color":"aqua"},{"score":{"name":"@s","objective":"thisGameScore"},"color":"aqua"}]
execute if score dummy deEndSequence matches 200 run tellraw @a {"text":"====================","bold":true,"color":"dark_gray"}

execute if score dummy deEndSequence matches 100 run execute as @a at @s run playsound minecraft:entity.item.pickup master @s ~ ~ ~ 1 1
execute if score dummy deEndSequence matches 100 run tellraw @a {"text":"Returning to lobby in 5 seconds...","color":"red"}

execute if score dummy deEndSequence matches 1 run function crc:tolobby



