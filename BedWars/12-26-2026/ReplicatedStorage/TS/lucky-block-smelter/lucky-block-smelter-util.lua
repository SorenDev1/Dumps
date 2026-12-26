-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local LuckyBlockRarity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "lucky-block", "lucky-block-drop-enums").LuckyBlockRarity

return {
    LuckyBlockSmelterUtil = {
        RarityEffectColors = {
            [LuckyBlockRarity.COMMON] = Color3.new(1, 1, 1),
            [LuckyBlockRarity.UNCOMMON] = Color3.new(0.25, 0.94, 0.22),
            [LuckyBlockRarity.RARE] = Color3.fromRGB(40, 101, 234),
            [LuckyBlockRarity.EPIC] = Color3.new(0.87, 0.24, 0.85),
            [LuckyBlockRarity.LEGENDARY] = Color3.new(0.85, 0.7, 0.09)
        },
        NeonEffectColors = {
            [LuckyBlockRarity.COMMON] = Color3.fromRGB(165, 164, 167),
            [LuckyBlockRarity.UNCOMMON] = Color3.fromRGB(54, 171, 62),
            [LuckyBlockRarity.RARE] = Color3.fromRGB(72, 108, 174),
            [LuckyBlockRarity.EPIC] = Color3.fromRGB(120, 72, 172),
            [LuckyBlockRarity.LEGENDARY] = Color3.fromRGB(192, 113, 55)
        },
        guaranteedRarityToWeightedSelect = {
            [LuckyBlockRarity.COMMON] = WeightedSelect.new({
                {
                    weight = 80,
                    luckyBlockRarity = LuckyBlockRarity.COMMON
                },
                {
                    weight = 10,
                    luckyBlockRarity = LuckyBlockRarity.UNCOMMON
                },
                {
                    weight = 5,
                    luckyBlockRarity = LuckyBlockRarity.RARE
                },
                {
                    weight = 3,
                    luckyBlockRarity = LuckyBlockRarity.EPIC
                },
                {
                    weight = 2,
                    luckyBlockRarity = LuckyBlockRarity.LEGENDARY
                }
            }),
            [LuckyBlockRarity.UNCOMMON] = WeightedSelect.new({
                {
                    weight = 82,
                    luckyBlockRarity = LuckyBlockRarity.UNCOMMON
                },
                {
                    weight = 10,
                    luckyBlockRarity = LuckyBlockRarity.RARE
                },
                {
                    weight = 5,
                    luckyBlockRarity = LuckyBlockRarity.EPIC
                },
                {
                    weight = 3,
                    luckyBlockRarity = LuckyBlockRarity.LEGENDARY
                }
            }),
            [LuckyBlockRarity.RARE] = WeightedSelect.new({
                {
                    weight = 85,
                    luckyBlockRarity = LuckyBlockRarity.RARE
                },
                {
                    weight = 10,
                    luckyBlockRarity = LuckyBlockRarity.EPIC
                },
                {
                    weight = 5,
                    luckyBlockRarity = LuckyBlockRarity.LEGENDARY
                }
            }),
            [LuckyBlockRarity.EPIC] = WeightedSelect.new({
                {
                    weight = 87,
                    luckyBlockRarity = LuckyBlockRarity.EPIC
                },
                {
                    weight = 13,
                    luckyBlockRarity = LuckyBlockRarity.LEGENDARY
                }
            }),
            [LuckyBlockRarity.LEGENDARY] = WeightedSelect.new({
                {
                    weight = 100,
                    luckyBlockRarity = LuckyBlockRarity.LEGENDARY
                }
            }),
            [LuckyBlockRarity.ZERO] = WeightedSelect.new({})
        },
        getGuaranteedLowestRarityFromSmeltPoints = function(p1) -- getGuaranteedLowestRarityFromSmeltPoints | line: 79
            -- upvalues: LuckyBlockRarity (copy)
            if p1 < 0.03 then
                return nil
            end

            if p1 < 0.1 then
                return LuckyBlockRarity.COMMON
            end

            if p1 < 0.2 then
                return LuckyBlockRarity.UNCOMMON
            end

            if p1 < 0.4 then
                return LuckyBlockRarity.RARE
            end

            if p1 < 0.8 then
                return LuckyBlockRarity.EPIC
            end

            return LuckyBlockRarity.LEGENDARY
        end
    }
}
