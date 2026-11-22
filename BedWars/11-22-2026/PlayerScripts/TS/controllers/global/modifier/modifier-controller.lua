-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "ModifierController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 22
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ModifierController"
    p1.airJumpModifierIdMap = {}
    p1.jumpHeightModifierIdMap = {}
    p1.speedModifierIdMap = {}
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitClient2 (copy), KnitController (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("UpdateScriptJumpModifier", function(p3) -- line: 31
        -- upvalues: p2 (copy), KnitClient2 (copy)
        local v3 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
            airJumps = p3.jumps
        })

        p2.airJumpModifierIdMap[p3.id] = {
            Destroy = v3.Destroy
        }
    end)
    default.Client:OnEvent("AddScriptJumpHeightModifier", function(p4) -- line: 42
        -- upvalues: p2 (copy), KnitClient2 (copy)
        local v4 = KnitClient2.Controllers.JumpHeightController:getJumpModifier():addModifier({
            jumpHeightMultiplier = p4.multiplier
        })

        p2.jumpHeightModifierIdMap[p4.id] = v4
    end)
    default.Client:OnEvent("UpdateScriptSpeedModifier", function(p5) -- line: 50
        -- upvalues: p2 (copy), KnitClient2 (copy)
        local v5 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = p5.multiplier
        })

        p2.speedModifierIdMap[p5.id] = v5
    end)
    default.Client:OnEvent("RemoveScriptJumpModifier", function(p6) -- line: 58
        -- upvalues: p2 (copy)
        local v6 = p2.airJumpModifierIdMap[p6.id]

        if v6 ~= nil then
            v6.Destroy()
        end
    end)
    default.Client:OnEvent("RemoveScriptJumpHeightModifier", function(p7) -- line: 67
        -- upvalues: p2 (copy)
        local v7 = p2.jumpHeightModifierIdMap[p7.id]

        if v7 ~= nil then
            v7.Destroy()
        end
    end)
    default.Client:OnEvent("RemoveScriptSpeedModifier", function(p8) -- line: 76
        -- upvalues: p2 (copy)
        local v8 = p2.speedModifierIdMap[p8.id]

        if v8 ~= nil then
            v8.Destroy()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
