-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MountType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "mount", "mount-type").MountType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local t1 = {
    MountType.FISH_TANK_TINKER,
    MountType.FISH_TANK_IRON_TINKER,
    MountType.FISH_TANK_DIAMOND_TINKER,
    MountType.FISH_TANK_EMERALD_TINKER,
    MountType.FISH_TANK_VOID_TINKER
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "FishTankTinkerSkinController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FishTankTinkerSkinController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: ReplicatedStorage (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), WeldUtil (copy), t1 (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.GenericMountMounted:connect(function(p3) -- line: 32
        -- upvalues: ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), WeldUtil (copy), t1 (copy)
        local mountType = p3.mountType

        if table.find(t1, mountType) == nil then
            return
        end

        local clone = ReplicatedStorage.Assets.Effects.GoldFish:Clone()

        clone.Parent = p3.model
        WeldUtil:weldAccessory(p3.model, clone)

        local v3 = clone:WaitForChild("Handle", 1)

        if v3 ~= nil then
            v3 = v3:WaitForChild("rig", 1)

            if v3 ~= nil then
                v3 = v3:WaitForChild("AnimationController", 1)

                if v3 ~= nil then
                    v3 = v3:WaitForChild("Animator", 1)
                end
            end
        end

        if v3 then
            GameAnimationUtil:playAnimation(v3, AnimationType.GOLD_FISH_SWIM)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
