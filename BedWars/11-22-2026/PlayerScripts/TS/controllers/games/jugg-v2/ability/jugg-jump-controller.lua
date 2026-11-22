-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "JuggJumpController"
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
    p1.Name = "JuggJumpController"
    p1.jumpMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Players (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("NewJuggernaut"):Connect(function(p3) -- line: 31
        -- upvalues: p2 (copy), KnitClient2 (copy), Players (copy)
        if p3.player ~= Players.LocalPlayer then
            return nil
        end

        task.wait(2)

        local v3 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
            airJumps = 1
        })

        p2.jumpMaid:GiveTask(v3)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p4) -- line: 41
        -- upvalues: p2 (copy), Players (copy)
        if Players:GetPlayerFromCharacter(p4.entityInstance) == Players.LocalPlayer then
            p2.jumpMaid:DoCleaning()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
