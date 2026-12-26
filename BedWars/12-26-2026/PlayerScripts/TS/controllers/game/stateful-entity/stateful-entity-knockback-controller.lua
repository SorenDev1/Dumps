-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "StatefulEntityKnockbackController"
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
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StatefulEntityKnockbackController"
    p1.lastImpulseTime = 0
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: Players (copy), KnitController (copy), KnockbackUtil (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("StatefulEntityPlayerKnockbackRequest"):expect():Connect(function(p3) -- line: 32
        -- upvalues: p2 (copy), Players (copy), KnockbackUtil (copy)
        local v3 = time()
        local v4 = v3 - p2.lastImpulseTime

        p2.lastImpulseTime = v3

        if not (v4 >= 0.016) then
            return
        end

        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end

        if not Character then
            return nil
        end

        KnockbackUtil.applyKnockbackPlatformStand(Character)
        Character:ApplyImpulse(p3)
    end)
end

KnitClient.CreateController(self.new())

return nil
