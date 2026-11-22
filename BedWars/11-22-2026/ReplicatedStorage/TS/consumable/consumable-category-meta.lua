-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types")
local ConsumableCategory, ConsumableStatus = v1.ConsumableCategory, v1.ConsumableStatus
local t1 = {
    [ConsumableCategory.BATTLE_PASS_XP] = {
        displayName = "Battle Pass XP Boost",
        blockMultipleActive = true,
        statusOnConsume = ConsumableStatus.ACTIVE
    },
    [ConsumableCategory.ARMOR_TRIM_XP] = {
        displayName = "Armor Trim XP Boost",
        blockMultipleActive = true,
        statusOnConsume = ConsumableStatus.ACTIVE
    },
    [ConsumableCategory.KIT_RENTAL] = {
        displayName = "Kit Rental Pass",
        statusOnConsume = ConsumableStatus.ACTIVE
    },
    [ConsumableCategory.MISSION_TICKET] = {
        displayName = "Mission Ticket",
        statusOnConsume = ConsumableStatus.DEPLETED
    },
    [ConsumableCategory.REWARD_CRATE] = {
        displayName = "Reward Crate",
        statusOnConsume = ConsumableStatus.DEPLETED
    },
    [ConsumableCategory.KIT_TOKEN] = {
        displayName = "Kit Token",
        statusOnConsume = ConsumableStatus.DEPLETED
    },
    [ConsumableCategory.RED_ENVELOPE] = {
        displayName = "Red Envelope",
        statusOnConsume = ConsumableStatus.DEPLETED
    },
    [ConsumableCategory.LOBBY_ITEM] = {
        displayName = "One Time Use Lobby Gadget",
        statusOnConsume = ConsumableStatus.DEPLETED
    },
    [ConsumableCategory.CRATE_ALTAR] = {
        displayName = "Crate Altar",
        statusOnConsume = ConsumableStatus.ACTIVE
    },
    [ConsumableCategory.CURRENCY] = {
        displayName = "Currency",
        statusOnConsume = ConsumableStatus.DEPLETED
    }
}

return {
    consumableCategoryMeta = t1,
    getConsumableCategoryMeta = function(p1) -- line: 50
        -- upvalues: t1 (copy)
        return t1[p1]
    end
}
