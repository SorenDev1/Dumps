-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local EventType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventType
local EggHunt2026EggMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-eggs").EggHunt2026EggMeta
local EggHunt2026MilestoneMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-milestone-meta").EggHunt2026MilestoneMeta
local Easter2026MilestoneRewardMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "events", "egg-hunt-types", "egg-hunt-2026-milestone-reward-meta").Easter2026MilestoneRewardMeta
local EggHuntLobbyController = RuntimeLib.import(script, script.Parent, "egg-hunt-lobby-controller").EggHuntLobbyController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "Easter2026Controller"
    end,
    __index = EggHuntLobbyController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: ReplicatedStorage (copy), EventType (copy), EggHunt2026EggMeta (copy), EggHunt2026MilestoneMeta (copy), Easter2026MilestoneRewardMeta (copy), EggHuntLobbyController (copy)
    EggHuntLobbyController.constructor(p1, EventType.EGG_HUNT_2026, EggHunt2026EggMeta, EggHunt2026MilestoneMeta, Easter2026MilestoneRewardMeta, ReplicatedStorage.Assets.Misc.Easter2026.Eggs)
    p1.Name = "Easter2026Controller"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: EggHuntLobbyController (copy)
    EggHuntLobbyController.KnitStart(p2)
end

KnitClient.CreateController(self.new())

return nil
