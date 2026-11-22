-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 13
        return "SandSpearController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SandSpearController"
end

function self.KnitStart(p2) -- line: 27
    -- upvalues: Players (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    Players.LocalPlayer:GetAttributeChangedSignal("RecentSpearBounce"):Connect(function() -- line: 29
        -- upvalues: Players (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        local LocalPlayer = Players.LocalPlayer
        local RecentSpearBounce = LocalPlayer:GetAttribute("RecentSpearBounce")
        local SandSpearBounceStrength = LocalPlayer:GetAttribute("SandSpearBounceStrength")

        if RecentSpearBounce == 0 or RecentSpearBounce ~= RecentSpearBounce or RecentSpearBounce == "" or not RecentSpearBounce then
            return nil
        end

        local v3 = EntityUtil:getLocalPlayerEntity()
        local Character = LocalPlayer.Character

        if not Character or v3 and StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.GROUNDED) or v3 and StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.FROSTED) then
            return nil
        end

        Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)

        local PrimaryPart = Character.PrimaryPart
        local v4 = Character.PrimaryPart.AssemblyMass * 125

        if SandSpearBounceStrength == nil then
            SandSpearBounceStrength = 1
        end

        PrimaryPart:ApplyImpulse((Vector3.new(0, v4 * SandSpearBounceStrength, 0)))
    end)
end

KnitClient.CreateController(self.new())

return nil
