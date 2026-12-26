-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent, "client-status-effect-handler").ClientStatusEffectHandler
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "FrankensteinCurseClientStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 23
    -- upvalues: Maid (copy), ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
    p1.neckBoltMaid = Maid.new()
end

function self.onApply(p2, p3, _) -- line: 27
    -- upvalues: Players (copy), ReplicatedStorage (copy), EntityUtil (copy)
    if not Players.LocalPlayer.Character or p3 ~= Players.LocalPlayer.Character then
        return nil
    end

    p2.neckBoltMaid:DoCleaning()

    local v3 = EntityUtil:getEntity(Players.LocalPlayer)
    local clone = ReplicatedStorage.Assets.Misc.FrankenBolt:Clone()

    if v3 ~= nil then
        local v4 = v3:getHumanoid()

        if v4 ~= nil then
            v4:AddAccessory(clone)
        end
    end

    p2.neckBoltMaid:GiveTask(clone)
end

function self.onRemove(p5, p6, _) -- line: 43
    -- upvalues: Players (copy)
    if not Players.LocalPlayer.Character or p6 ~= Players.LocalPlayer.Character then
        return nil
    end

    p5.neckBoltMaid:DoCleaning()
end

return {
    FrankensteinCurseClientStatusEffectHandler = self
}
