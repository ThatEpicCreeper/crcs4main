
# switches
execute as @e[type=minecraft:marker,tag=deGateSwitch1] at @s run setblock ~ ~ ~ minecraft:stone_button[face=floor]
execute as @e[type=minecraft:marker,tag=deGateSwitch2] at @s run setblock ~ ~ ~ minecraft:stone_button[face=floor]
execute as @e[type=minecraft:marker,tag=deGateSwitch3] at @s run setblock ~ ~ ~ minecraft:stone_button[face=floor]
execute as @e[type=minecraft:marker,tag=deEscapeSwitch] at @s run setblock ~ ~ ~ minecraft:stone_button[face=floor]

# gates
execute as @e[type=minecraft:marker,tag=deGateOpenNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:lime_stained_glass
execute as @e[type=minecraft:marker,tag=deGateOpenEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:lime_stained_glass

execute as @e[type=minecraft:marker,tag=deGateCloseNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute as @e[type=minecraft:marker,tag=deGateCloseEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air

execute as @e[type=minecraft:marker,tag=deHunterGateNS1] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:red_stained_glass
execute as @e[type=minecraft:marker,tag=deHunterGateEW1] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:red_stained_glass

execute as @e[type=minecraft:marker,tag=deGateOpenNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:lime_stained_glass
execute as @e[type=minecraft:marker,tag=deGateOpenEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:lime_stained_glass

execute as @e[type=minecraft:marker,tag=deGateCloseNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute as @e[type=minecraft:marker,tag=deGateCloseEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air

execute as @e[type=minecraft:marker,tag=deHunterGateNS2] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:red_stained_glass
execute as @e[type=minecraft:marker,tag=deHunterGateEW2] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:red_stained_glass

execute as @e[type=minecraft:marker,tag=deGateOpenNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:lime_stained_glass
execute as @e[type=minecraft:marker,tag=deGateOpenEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:lime_stained_glass

execute as @e[type=minecraft:marker,tag=deGateCloseNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:air
execute as @e[type=minecraft:marker,tag=deGateCloseEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:air

execute as @e[type=minecraft:marker,tag=deHunterGateNS3] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:red_stained_glass
execute as @e[type=minecraft:marker,tag=deHunterGateEW3] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:red_stained_glass

# spawn
execute as @e[type=minecraft:marker,tag=deRunnerGateNS] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:light_blue_stained_glass
execute as @e[type=minecraft:marker,tag=deRunnerGateEW] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:light_blue_stained_glass

execute as @e[type=minecraft:marker,tag=deHunterGateNS] at @s run fill ~ ~ ~1 ~ ~2 ~-1 minecraft:red_stained_glass
execute as @e[type=minecraft:marker,tag=deHunterGateEW] at @s run fill ~1 ~ ~ ~-1 ~2 ~ minecraft:red_stained_glass

# exit zone
execute as @e[type=minecraft:marker,tag=deEscapeZone] at @s run fill ~1 ~-1 ~2 ~-1 ~-1 ~-2 lapis_block
execute as @e[type=minecraft:marker,tag=deEscapeZone] at @s run fill ~2 ~-1 ~1 ~-2 ~-1 ~-1 lapis_block
