-- https://lua.expert

local ArmorTrimColor = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "armor-trim", "armor-trim-colors").ArmorTrimColor

return {
    ArmorTrimColorMeta = {
        [ArmorTrimColor.RED] = {
            color = Color3.fromRGB(255, 99, 99)
        },
        [ArmorTrimColor.ORANGE] = {
            color = Color3.fromRGB(255, 181, 107)
        },
        [ArmorTrimColor.YELLOW] = {
            color = Color3.fromRGB(255, 255, 94)
        },
        [ArmorTrimColor.GREEN] = {
            color = Color3.fromRGB(128, 255, 128)
        },
        [ArmorTrimColor.BLUE] = {
            color = Color3.fromRGB(74, 74, 255)
        },
        [ArmorTrimColor.INDIGO] = {
            color = Color3.fromRGB(171, 166, 255)
        },
        [ArmorTrimColor.PURPLE] = {
            color = Color3.fromRGB(176, 84, 255)
        },
        [ArmorTrimColor.WHITE] = {
            color = Color3.fromRGB(255, 255, 255)
        },
        [ArmorTrimColor.BLACK] = {
            color = Color3.fromRGB(0, 0, 0)
        },
        [ArmorTrimColor.BROWN] = {
            color = Color3.fromRGB(148, 97, 46)
        },
        [ArmorTrimColor.PINK] = {
            color = Color3.fromRGB(255, 156, 255)
        }
    }
}
