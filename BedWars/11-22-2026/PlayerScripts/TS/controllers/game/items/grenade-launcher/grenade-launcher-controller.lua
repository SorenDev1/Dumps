-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "GrenadeLauncherController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GrenadeLauncherController"
end

function self.isRelevantItem(_, p3) -- line: 30
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.GRENADE_LAUNCHER
end

function self.onEnable(p4, _, _) -- line: 33
    -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
    p4:setupYield(function() -- line: 34
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v3 = Maid.new()

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.GRENADE_LAUNCHER))

        return function() -- line: 37
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 42
end

function self.KnitStart(p8) -- line: 44
    -- upvalues: KnitClient (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.GRENADE_LAUNCHER, {
        animations = {
            AnimationType.ROCKET_LAUNCHER_IDLE,
            AnimationType.ROCKET_LAUNCHER_SHOT
        },
        sounds = { GameSound.CARROT_LAUNCHER_FIRE }
    })
    ClientSyncEvents.ProjectileLaunched:connect(function(p9) -- line: 50
        if p9:isLocalShooter() and p9.projectileType == "stun_grenade" then
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
