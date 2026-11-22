-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WeightedSelect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WeightedSelect
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    MakeSnowConePrice = 1,
    TimeToMakeSnowCone = 2,
    MakeSnowConeCurrency = ItemType.EMERALD,
    snowConeDropSelect = WeightedSelect.new({
        {
            weight = 100,
            amount = 1,
            itemType = ItemType.SNOW_CONE
        },
        {
            weight = 1,
            amount = 1,
            itemType = ItemType.LUCKY_SNOW_CONE
        }
    })
}
