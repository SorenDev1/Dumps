-- https://lua.expert

local ArmorTrimType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-type").ArmorTrimType

return {
    armorTrimUnlockDefinition = {
        [ArmorTrimType.TRIM_2] = {
            requiredUnlockCount = 0
        },
        [ArmorTrimType.TRIM_3] = {
            requiredUnlockCount = 0
        },
        [ArmorTrimType.TRIM_4] = {
            requiredUnlockCount = 0
        },
        [ArmorTrimType.TRIM_5] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_6] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_7] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_8] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_9] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_10] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_11] = {
            requiredUnlockCount = 1
        },
        [ArmorTrimType.TRIM_12] = {
            requiredUnlockCount = 1
        }
    }
}
