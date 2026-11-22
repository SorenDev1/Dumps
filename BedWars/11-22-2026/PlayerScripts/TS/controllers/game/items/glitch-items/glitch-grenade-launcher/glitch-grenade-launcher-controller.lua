-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "GlitchGrenadeLauncherController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "GlitchGrenadeLauncherController"
end

function self.isRelevantItem(_, p3) -- line: 31
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.GLITCH_GRENADE_LAUNCHER
end

function self.onEnable(p4, _, _) -- line: 34
    -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
    p4:setupYield(function() -- line: 35
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v3 = Maid.new()

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.GLITCH_GRENADE_LAUNCHER))

        return function() -- line: 38
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 43
end

function self.KnitStart(p8) -- line: 45
    -- upvalues: Flamework (copy), KnitClient (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.GLITCH_GRENADE_LAUNCHER, {
        animations = {
            AnimationType.ROCKET_LAUNCHER_IDLE,
            AnimationType.ROCKET_LAUNCHER_SHOT
        },
        sounds = { GameSound.CARROT_LAUNCHER_FIRE }
    })
    ClientSyncEvents.ProjectileLaunched:connect(function(p9) -- line: 51
        -- upvalues: Flamework (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p9:isLocalShooter() and p9.projectileType == "glitch_stun_grenade" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.GLITCH_GRENADE_LAUNCHER, getItemMeta(ItemType.GLITCH_GRENADE_LAUNCHER).projectileSource.fireDelaySec)
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
