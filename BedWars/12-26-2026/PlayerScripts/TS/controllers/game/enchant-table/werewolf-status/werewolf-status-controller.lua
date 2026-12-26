-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local ClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "status-effect", "handlers", "client-status-effect-handler").ClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 12
        return "WerewolfStatusEffectHandler"
    end,
    __index = ClientStatusEffectHandler
})

self.__index = self

function self.new(...) -- line: 18
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 22
    -- upvalues: ClientStatusEffectHandler (copy)
    ClientStatusEffectHandler.constructor(p1, ...)
end

function self.onApply(_, p3, _) -- line: 25
    -- upvalues: ReplicatedStorage (copy), WeldUtil (copy)
    local clone = ReplicatedStorage.Assets.Misc.WerewolfEars:Clone()

    p3.Humanoid:AddAccessory(clone)

    local clone2 = ReplicatedStorage.Assets.Misc.WerewolfTail:Clone()

    p3.Humanoid:AddAccessory(clone2)
    WeldUtil:weldCharacterAccessories(p3)
end

function self.onRemove(_, p6, _) -- line: 33
    -- upvalues: Players (copy)
    if not Players:GetPlayerFromCharacter(p6) then
        return nil
    end

    local WerewolfEars = p6:FindFirstChild("WerewolfEars")

    if WerewolfEars then
        WerewolfEars:Destroy()
    end

    local WerewolfTail = p6:FindFirstChild("WerewolfTail")

    if WerewolfTail then
        WerewolfTail:Destroy()
    end
end

return {
    WerewolfStatusEffectHandler = self
}
