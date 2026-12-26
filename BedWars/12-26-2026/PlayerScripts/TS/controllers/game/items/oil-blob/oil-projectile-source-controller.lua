-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ProjectileSourceController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "combat", "projectile", "projectile-source-controller").ProjectileSourceController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "OilProjectileController"
    end,
    __index = ProjectileSourceController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 27
    -- upvalues: Maid (copy), ProjectileSourceController (copy)
    ProjectileSourceController.constructor(p1, ...)
    p1.Name = "OilProjectileController"
    p1.Client = {}
    p1.eatingMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: AudioManager (copy), ClientSyncEvents (copy), ProjectileSourceController (copy), GameSound (copy)
    ProjectileSourceController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 35
        -- upvalues: AudioManager (copy), GameSound (copy)
        if p3.projectileType == "oil_projectile" then
            AudioManager:playAudio(GameSound.GOO_SPIT, {
                rollOffMaxDistance = 150,
                position = p3.origin
            })
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 44
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.OIL_CONSUMABLE
end

function self.onStartCharging(p6) -- line: 47
    -- upvalues: AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
    local GOO_EAT = GameSound.GOO_EAT
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame().Position
    end

    local v3 = AudioManager:playAudio(GOO_EAT, {
        position = Character,
        parent = Players.LocalPlayer.Character,
        rollOffMaxDistance = 100,
        looped = true
    })

    if v3 then
        p6.eatingMaid:GiveTask(function() -- line: 62
            -- upvalues: v3 (copy)
            v3:Stop()
            v3:Destroy()
        end)
    end

    local v4 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OIL_EAT, {
        looped = true
    })

    if v4 then
        p6.eatingMaid:GiveTask(function() -- line: 71
            -- upvalues: v4 (copy)
            v4:Stop()
        end)
    end
end

function self.onStopCharging(p7) -- line: 76
    p7.eatingMaid:DoCleaning()
end

function self.onLaunch(_) -- line: 79
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.OIL_SPIT, {
        looped = false
    })
end

function self.onStartReload(_) -- line: 84
end

function self.onMaxCharge(_) -- line: 86
end

KnitClient.CreateController(self.new())

return nil
