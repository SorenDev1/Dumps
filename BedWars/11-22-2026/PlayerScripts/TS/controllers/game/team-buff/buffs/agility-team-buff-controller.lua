-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local TeamBuffBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "snake-shrine-buff", "team-buff-balance").TeamBuffBalance
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "AgilityTeamBuffController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "AgilityTeamBuffController"
    p1.speedMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), TeamBuffBalance (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 31
        -- upvalues: p2 (copy), KnitClient (copy), Players (copy), TeamBuffBalance (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.SNAKE_AGILITY_INVISIBLE then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if PlayerFromCharacter and PlayerFromCharacter == Players.LocalPlayer then
            p2.speedMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                blockSprint = false,
                moveSpeedMultiplier = TeamBuffBalance.SNAKE_AGILITY_SPEED_MULTIPLIER
            }))
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 43
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p4.statusEffect ~= StatusEffectType.SNAKE_AGILITY_INVISIBLE then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p4.entityInstance)

        if PlayerFromCharacter and PlayerFromCharacter == Players.LocalPlayer then
            p2.speedMaid:DoCleaning()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
