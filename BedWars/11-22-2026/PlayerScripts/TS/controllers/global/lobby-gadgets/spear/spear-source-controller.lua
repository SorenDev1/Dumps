-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent, "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "SpearSourceController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 26
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "SpearSourceController"
    p1.chargingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: ProjectileSourceController (copy)
    ProjectileSourceController.KnitStart(p2)
end

function self.isRelevantItem(_, p4) -- line: 34
    -- upvalues: ItemType (copy)
    if p4.itemType == ItemType.SPEAR or p4.itemType == ItemType.SAND_SPEAR then
        return true
    end

    return p4.itemType == ItemType.HARPOON
end

function self.onStartCharging(p5) -- line: 37
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v3 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_STARTUP)

    if not v3 then
        return
    end

    p5.chargingMaid:GiveTask(v3)
    p5.chargingMaid:GiveTask(v3.Stopped:Connect(function() -- line: 41
        -- upvalues: p5 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
        local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_IDLE, {
            looped = true
        })

        if v4 then
            p5.chargingMaid:GiveTask(function() -- line: 46
                -- upvalues: v4 (copy)
                v4:Stop()
            end)
        end
    end))
end

function self.onStopCharging(p6) -- line: 53
    p6.chargingMaid:DoCleaning()
end

function self.onLaunch(_) -- line: 56
    -- upvalues: AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local SPEAR_THROW = GameSound.SPEAR_THROW
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame().Position
    end

    local t4 = {
        position = Character
    }

    t4.parent = Players.LocalPlayer.Character
    AudioManager:playAudio(SPEAR_THROW, t4)
    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.SPEAR_THROW)
end

function self.onStartReload(_) -- line: 70
end

function self.onMaxCharge(_) -- line: 72
end

KnitClient.CreateController(self.new())

return nil
