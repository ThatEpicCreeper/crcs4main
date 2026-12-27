
#add multipled score
execute if score dummy gameNumber matches 2 run execute as @a[team=!spec] run scoreboard players operation @s thisGameScore *= 3 constant
execute if score dummy gameNumber matches 2 run execute as @a[team=!spec] run scoreboard players operation @s thisGameScore /= 2 constant

execute if score dummy gameNumber matches 3 run execute as @a[team=!spec] run scoreboard players operation @s thisGameScore *= 2 constant

execute if score dummy gameNumber matches 4 run execute as @a[team=!spec] run scoreboard players operation @s thisGameScore *= 5 constant
execute if score dummy gameNumber matches 4 run execute as @a[team=!spec] run scoreboard players operation @s thisGameScore /= 2 constant


execute as @a[team=!spec] run scoreboard players operation @s personalScore += @s thisGameScore



tp @a 0 50 0 0 0
spawnpoint @a 0 50 0



scoreboard players set @a thisGameScore 0
scoreboard players set dummy inLobby 1
scoreboard players set dummy inVoting 0
scoreboard players set dummy inGame 0
scoreboard players add dummy gameNumber 1
scoreboard players set dummy pgInGame 0
gamemode adventure @a[team=!spec]
tag @a remove hrFinished
tag @a remove hrDNF
tag @a remove thTarget

clear @a
effect clear @a

function crc:resetcolor

scoreboard players reset H mainInfo
scoreboard players reset B mainInfo
scoreboard players reset Map: mainInfo
scoreboard players reset Map mainInfo
scoreboard players reset Cu mainInfo
scoreboard players reset Pa mainInfo
scoreboard players reset Round: mainInfo
scoreboard players reset Ch mainInfo
scoreboard players reset Pl mainInfo
scoreboard players reset C mainInfo
scoreboard players reset Ta mainInfo
scoreboard players reset De mainInfo

gamerule fall_damage false
gamerule keep_inventory true
gamerule block_drops false
gamerule natural_health_regeneration true
gamerule mob_drops true
gamerule mob_griefing false
gamerule spawn_mobs false
gamerule pvp true
worldborder set 999999
scoreboard objectives setdisplay below_name

execute as @a at @s run attribute @s minecraft:knockback_resistance modifier remove de_runner
execute as @a at @s run attribute @s minecraft:armor modifier remove de_runner
execute as @a at @s run attribute @s minecraft:armor_toughness modifier remove de_runner

#st reset
execute as @a at @s run function hybridracersost:stop
execute as @a at @s run function buildoffshowdowniiost:stop
execute as @a at @s run function bs_dm_ost:stop
execute as @a at @s run function chaotic_spleef_ost:stop
execute as @a at @s run function cryptcavesost:stop
execute as @a at @s run function de2_ost:stop
execute as @a at @s run function th_dm_ost:stop
execute as @a at @s run function th_ost_2:stop
execute as @a at @s run function party_arena_ost:stop
