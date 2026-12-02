effect clear @a
clear @a[team=!spec]
tp @a @e[type=marker,limit=1,sort=random,tag=deLobby]


gamerule fall_damage false
gamerule keep_inventory true
gamerule pvp true

gamerule mob_drops false
gamerule natural_health_regeneration false

effect give @a resistance 10000 4 true
effect give @a regeneration 10000 4 true
effect give @a saturation 10000 4 true
effect give @a weakness 10000 4 true

title @s times 0 40 10

team modify player1 suffix ""
team modify player2 suffix ""
team modify player3 suffix ""
team modify player4 suffix ""

gamemode adventure @a[team=!spec]
gamemode spectator @a[team=spec]

scoreboard players set De mainInfo 13
scoreboard players set Map: mainInfo 12
#scoreboard players set Round: mainInfo 12
team join deDisplayRound Map:
team modify eventScoresDisp suffix {"text":"rrent Scores:","color":"gold"}
team modify deDisplayRound suffix {"text":" 체포하겠어 (You're Under Arrest)","color":"yellow"}

scoreboard players set Cu mainInfo 9

scoreboard players set dummy deStartTimer 1001
scoreboard players set dummy inGame 1
scoreboard players set dummy inLobby 0
scoreboard players set dummy inVoting 0

scoreboard players set dummy deCurrentRound 0

scoreboard players set @a deTotalKills 0
scoreboard players set @a deZonesSurvived 0
scoreboard players set @a deArrowsFired 0

scoreboard players set @a thisGameScore 0

bossbar set targethunters:timeleft visible false
