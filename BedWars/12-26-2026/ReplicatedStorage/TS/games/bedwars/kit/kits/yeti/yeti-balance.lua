-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType

return {
    YetiBalance = {
        ROAR_RADIUS = 3.5 * BLOCK_SIZE,
        NEARSIGHT_DURATION = 5,
        ENRAGE_DURATION = 4,
        ENRAGE_MOVE_SPEED_MULTIPLIER = 1.1,
        ENRAGE_MINING_SPEED_MULTIPLIER = 1.1,
        PRIMAL_STRENGTH_STACKS = 3,
        PRIMAL_STRENGTH_KNOCKBACK_HORIZONTAL = 1.25,
        canMineFaster = function(p1) -- canMineFaster | line: 22
            -- upvalues: ItemType (copy)
            if p1 == nil or p1 == ItemType.BED then
                return false
            end

            return p1 ~= ItemType.OG_BED
        end,
        DEN_COOLDOWN = 22,
        DEN_DURATION = 5,
        DEN_DISMISS_DELAY = 0.5,
        DEN_FORMATION_TIME = 0.18,
        DEN_THICKNESS = 2,
        DEN_BLOCK_HEALTH = 10,
        DEN_CAN_DISMISS_ATTRIBUTE = "YetiCanDismissDen",
        SHATTER_RADIUS = 3.5 * BLOCK_SIZE,
        SHATTER_DAMAGE = 15,
        SHATTER_KNOCKBACK_HORIZONTAL = 1.25,
        SHATTER_SLOW_DURATION = 1.5
    }
}
