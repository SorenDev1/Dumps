-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil

Color3.fromRGB(237, 74, 74)
Color3.fromRGB(0, 0, 0)

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "TennisRacketController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "TennisRacketController"
end

function self.isRelevantItem(_, p3) -- line: 41
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.TENNIS_RACKET
end

function self.onEnable(p4, _, _) -- line: 44
    -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
    p4:setupYield(function() -- line: 45
        -- upvalues: Flamework (copy), Maid (copy), CooldownId (copy)
        local v3 = Maid.new()

        v3:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):createCooldownBar(CooldownId.TENNIS_RACKET))

        return function() -- line: 48
            -- upvalues: v3 (copy)
            v3:DoCleaning()
        end
    end)
end

function self.onDisable(_) -- line: 53
end

function self.KnitStart(p8) -- line: 55
    -- upvalues: Flamework (copy), KnitClient (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.TENNIS_RACKET, {
        animations = {
            AnimationType.TENNIS_RACKET_IDLE,
            AnimationType.TENNIS_RACKET_HIT
        },
        sounds = {
            GameSound.TENNIS_BALL_HIT_1,
            GameSound.TENNIS_BALL_HIT_2
        }
    })
    ClientSyncEvents.ProjectileLaunched:connect(function(p9) -- line: 61
        -- upvalues: Flamework (copy), Workspace (copy), CooldownId (copy), getItemMeta (copy), ItemType (copy)
        if not p9:isLocalShooter() or p9.projectileType ~= "tennis_ball" then
            return
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.TENNIS_RACKET, getItemMeta(ItemType.TENNIS_RACKET).projectileSource.fireDelaySec, {
            cooldownBar = {
                color = Color3.fromRGB(156, 222, 84)
            }
        })

        local Trail = p9.projectile:FindFirstChild("Handle"):FindFirstChild("Trail")

        if Trail then
            Trail.Parent = Workspace
        end

        task.spawn(function() -- line: 72
            -- upvalues: Trail (copy)
            task.wait(3)

            if Trail then
                Trail:Destroy()
            end
        end)
    end)
    default.Client:Get("TennisBallExplode"):Connect(function(p10) -- line: 80
        -- upvalues: p8 (copy)
        p8:playExplosion(p10.position)
    end)
end

function self.playExplosion(_, p12) -- line: 84
    -- upvalues: AudioCategory (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 0.75
    })
    AudioManager:playAudio(GameSound.TNT_EXPLODE_1, {
        volumeMultiplier = 1.1,
        rollOffMinDistance = 50,
        rollOffMaxDistance = 400,
        position = p12,
        category = AudioCategory.EFFECTS
    })
    clone.CFrame = CFrame.new(p12)
    task.delay(1, function() -- line: 98
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
