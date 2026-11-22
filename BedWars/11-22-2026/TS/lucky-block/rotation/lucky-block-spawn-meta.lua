-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "weighted-select").WeightedSelect
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local LuckyBlockTheme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "rotation", "lucky-block-spawn-type").LuckyBlockTheme

return {
    LuckyBlockSpawnDefinitions = {
        {
            rotating = true,
            chanceToOccurAtAll = 80,
            luckyBlockTheme = LuckyBlockTheme.RAINBOW,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 60,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "rainbow_lucky_block",
                    weight = 100
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 80,
            luckyBlockTheme = LuckyBlockTheme.GLITCHED,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 60,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "glitched_lucky_block",
                    weight = 100
                }
            })
        },
        {
            disabled = true,
            chanceToOccurAtAll = 80,
            seasonal = true,
            luckyBlockTheme = LuckyBlockTheme.HALLOWEEN,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 60,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "halloween_lucky_block",
                    weight = 50
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 100,
            luckyBlockTheme = LuckyBlockTheme.FOOD,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 45,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "food_lucky_block",
                    weight = 100
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 100,
            luckyBlockTheme = LuckyBlockTheme.COSMIC,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 45,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "cosmic_lucky_block",
                    weight = 100
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 100,
            luckyBlockTheme = LuckyBlockTheme.FORGE,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 45,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "forge_lucky_block",
                    weight = 100
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 80,
            luckyBlockTheme = LuckyBlockTheme.MAGICAL_HERO_VILLAIN,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 15 or 45,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "magical_hero_lucky_block",
                    weight = 100
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 100,
            luckyBlockTheme = LuckyBlockTheme.FLYING,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 180,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 80,
            spawnCooldown = RunService:IsStudio() and 5 or 45,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "flying_lucky_block",
                    weight = 50
                },
                {
                    luckyBlockType = "flying_lucky_block_flock",
                    weight = 30
                }
            })
        },
        {
            rotating = true,
            chanceToOccurAtAll = 100,
            seasonal = true,
            luckyBlockTheme = LuckyBlockTheme.NEW_YEARS,
            minimumMatchTimeToSpawn = RunService:IsStudio() and 0 or 90,
            chanceToOccurRandomly = RunService:IsStudio() and 100 or 60,
            spawnCooldown = RunService:IsStudio() and 5 or 30,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "new_years_lucky_block",
                    weight = 50
                },
                {
                    luckyBlockType = "new_years_lucky_block",
                    weight = 30
                }
            })
        },
        {
            minimumMatchTimeToSpawn = 360,
            chanceToOccurRandomly = 50,
            spawnCooldown = 180,
            chanceToOccurAtAll = 80,
            luckyBlockTheme = LuckyBlockTheme.PURPLE,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "purple_lucky_block",
                    weight = 100
                }
            })
        },
        {
            minimumMatchTimeToSpawn = 240,
            chanceToOccurRandomly = 50,
            spawnCooldown = 150,
            chanceToOccurAtAll = 100,
            luckyBlockTheme = LuckyBlockTheme.HUGE,
            spawnEvents = WeightedSelect.new({
                {
                    luckyBlockType = "huge_lucky_block",
                    weight = 100
                }
            })
        }
    }
}
