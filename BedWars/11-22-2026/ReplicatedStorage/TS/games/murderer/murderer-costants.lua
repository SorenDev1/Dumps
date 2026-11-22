-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MurdererBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "murderer-game", "murderer-balance").MurdererBalance
local MurderGameRole = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "murderer", "murder-game-roles").MurderGameRole
local t1 = {}
local self = setmetatable({}, {
    __index = t1
})

self.IDLE = "idle"
t1.idle = "IDLE"
self.REPAIRING = "repairing"
t1.repairing = "REPAIRING"

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "MurderGameConstants"
    end
})

self2.__index = self2

function self2.new(...) -- line: 26
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(_) -- line: 30
end

function self2.getBedStageInfo(_, p3) -- line: 32
    -- upvalues: self2 (copy)
    return if not (p3 < 1) and not (#self2.BED_REPAIR_STAGES < p3) then self2.BED_REPAIR_STAGES[p3 - 1 + 1] else nil
end

function self2.getRoleColor(p4, p5) -- line: 41
    return p4.roleColors[p5]
end

self2.BED_REPAIR_STAGES = {
    {
        name = "Mattress",
        cost = 4,
        currency = ItemType.WOOL_WHITE,
        repairDuration = RunService:IsStudio() and 1 or 30
    },
    {
        name = "Blanket",
        cost = 8,
        currency = ItemType.WOOL_WHITE,
        repairDuration = RunService:IsStudio() and 1 or 45
    },
    {
        name = "Pillow",
        cost = 16,
        currency = ItemType.WOOL_WHITE,
        repairDuration = RunService:IsStudio() and 1 or 70
    }
}
self2.ROLE_INSTRUCTIONS = {
    [MurderGameRole.CIVILIAN] = { "Find and eliminate the murderers", "Shear sheep to get wool", "Use wool to repair the bed" },
    [MurderGameRole.SHERIFF] = { "Find and eliminate the murderers", "Shear sheep to get wool", "Use wool to repair the bed" },
    [MurderGameRole.MURDERER] = {
        "Kill all innocents",
        tostring(MurdererBalance.MURDERER_KILL_COOLDOWN) .. " second kill cooldown",
        "Prevent the bed from getting repaired"
    }
}
self2.NUM_SHERIFFS = 1
self2.ROLE_REVEAL_DISPLAY_DURATION = 9
self2.GAME_NAME = "Murder in Bedtown"
self2.roleColors = {
    [MurderGameRole.CIVILIAN] = Color3.fromRGB(73, 180, 242),
    [MurderGameRole.MURDERER] = Color3.fromRGB(255, 69, 69),
    [MurderGameRole.SHERIFF] = Color3.fromRGB(74, 242, 112)
}

return {
    MurderBedState = self,
    MurderGameConstants = self2
}
