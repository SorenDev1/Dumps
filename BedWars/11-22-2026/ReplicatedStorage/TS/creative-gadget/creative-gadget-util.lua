-- https://lua.expert

local ItemType = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.Field = "Field"
t1.Field = "Field"
self.Team = "Team"
t1.Team = "Team"
self.Item = "Item"
t1.Item = "Item"

local t4 = {
    [ItemType.GLOBAL_GENERATOR_GADGET] = {
        config = {
            Item = self.Item,
            Cooldown = self.Field,
            ["Max Stack Size"] = self.Field
        }
    },
    [ItemType.TEAM_GENERATOR_GADGET] = {
        config = {
            Team = self.Team,
            Cooldown = self.Field,
            ["Max Stack Size"] = self.Field
        }
    },
    [ItemType.BED_GADGET] = {
        removeOnConfig = true,
        config = {
            Team = self.Team
        }
    },
    [ItemType.SPAWN_GADGET] = {
        removeOnConfig = true,
        config = {
            Team = self.Team
        }
    }
}

return {
    getCreativeGadgetMeta = function(p1) -- getCreativeGadgetMeta | line: 45
        -- upvalues: t4 (copy)
        return t4[p1]
    end,
    GadgetConfigOptions = self,
    CreativeGadgetMeta = t4
}
