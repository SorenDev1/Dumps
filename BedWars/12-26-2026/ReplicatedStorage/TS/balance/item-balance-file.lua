-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

local function getItemBalanceFile(p1) -- line: 4
    return p1
end

return {
    ItemBalanceFile = {
        [ItemType.MYTHIC_DAGGER] = {
            poisonDurationSec = 4
        }
    }
}
