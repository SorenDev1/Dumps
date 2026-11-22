-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "PortalGunController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 28
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "PortalGunController"
end

function self.KnitStart(p2) -- line: 32
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 34
        -- upvalues: Flamework (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if p3:isLocalShooter() and p3.projectileType == "portal_projectile" then
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.PORTAL_GUN, getItemMeta(ItemType.PORTAL_GUN).projectileSource.fireDelaySec)
        end
    end)
    ClientSyncEvents.ProjectileRender:connect(function(p4) -- line: 39
        if p4.projectile.Name == "portal_projectile" then
            p4.cframe *= CFrame.Angles(0, p4.totalTime * 2 * 3.141592653589793, 0)
        end
    end)
    ClientSyncEvents.ProjectileLaunched:connect(function(p5) -- line: 46
        -- upvalues: AudioManager (copy), GameSound (copy)
        if p5.projectileType == "portal_projectile" then
            AudioManager:createAudioPlayer(GameSound.TORNADO_LOOP, {
                looping = true,
                play = true,
                parent = p5.projectile.PrimaryPart
            })
        end
    end)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.PORTAL_GUN, {
        animations = {
            AnimationType.TORNADO_LAUNCHER_SHOOT,
            AnimationType.TORNADO_LAUNCHER_HOLD
        },
        sounds = {
            GameSound.TORNADO_LAUNCHER_SHOOT,
            GameSound.TORNADO_LOOP
        }
    })
end

function self.isRelevantItem(_, p7) -- line: 60
    -- upvalues: ItemType (copy)
    return p7.itemType == ItemType.PORTAL_GUN
end

function self.onEnable(p8, _, _) -- line: 63
    -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
    p8:setupYield(function() -- line: 64
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v3 = Maid.new()

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.PORTAL_GUN))

        return function() -- line: 67
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 72
end

KnitClient.CreateController(self.new())

return nil
