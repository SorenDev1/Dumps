-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CardUpgradeType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "card", "card-util").CardUpgradeType
local CardKit = RuntimeLib.import(script, script.Parent, "card-tracker").CardKit

return function(p1) -- line: 6
    -- upvalues: src (copy), CardUpgradeType (copy), CardKit (copy)
    local v1 = src.mount(src.createElement(CardKit, {
        cardProgress = 450,
        cardUpgrades = {
            CardUpgradeType.MOONLIT,
            CardUpgradeType.ELECTRIFYING_I,
            CardUpgradeType.STICKY
        }
    }), p1)

    return function() -- line: 11
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
