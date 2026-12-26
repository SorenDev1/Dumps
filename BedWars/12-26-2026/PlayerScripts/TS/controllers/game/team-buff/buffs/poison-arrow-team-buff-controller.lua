-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local TeamBuffKnitController = RuntimeLib.import(script, script.Parent.Parent, "team-buff-base-controller").TeamBuffKnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 11
        return "PoisonArrowTeamBuffController"
    end,
    __index = TeamBuffKnitController
})

self.__index = self

function self.new(...) -- line: 17
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 21
    -- upvalues: TeamBuffKnitController (copy)
    TeamBuffKnitController.constructor(p1)
    p1.Name = "PoisonArrowTeamBuffController"
end

function self.onGameInit(_) -- line: 25
    -- upvalues: ClientSyncEvents (copy), StatusEffectType (copy)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 26
        -- upvalues: StatusEffectType (copy)
        if not p3:hasStatusEffect(StatusEffectType.SNAKE_POISON_ARROW) then
            return
        end

        local Descendants = p3.projectile:GetDescendants()

        local function v3(p4) -- line: 29
            if p4:IsA("Trail") then
                p4.Color = ColorSequence.new(Color3.fromRGB(10, 255, 56))
            end
        end

        for v4, v5 in Descendants do
            local _ = v4 - 1

            if v5:IsA("Trail") then
                v5.Color = ColorSequence.new(Color3.fromRGB(10, 255, 56))
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
