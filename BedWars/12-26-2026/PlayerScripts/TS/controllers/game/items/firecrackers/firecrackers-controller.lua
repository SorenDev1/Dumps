-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "FirecrackersController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FirecrackersController"
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ExplosionType (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.FIRECRACKERS, {
        sounds = {
            GameSound.FIRECRACKER_BANG_SHORT_1,
            GameSound.FIRECRACKER_BANG_SHORT_2,
            GameSound.FIRECRACKER_BANG_SHORT_3,
            GameSound.FIRECRACKER_BANG_SHORT_4,
            GameSound.FIRECRACKER_BANG_SHORT_5,
            GameSound.FIRECRACKER_BANG_SHORT_6,
            GameSound.FIRECRACKER_BANG_SHORT_7,
            GameSound.FIRECRACKER_BANG_SHORT_8,
            GameSound.FIRECRACKER_BANG_SHORT_9,
            GameSound.FIRECRACKER_BANG_SHORT_10
        }
    })
    ClientSyncEvents.ExplosionEffect:connect(function(p3) -- line: 40
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), ExplosionType (copy), GameSound (copy), EffectUtil (copy)
        if p3.explosionType ~= ExplosionType.FIRECRACKER then
            return
        end

        AudioManager:playAudio(RandomUtil.fromList(GameSound.FIRECRACKER_BANG_SHORT_1, GameSound.FIRECRACKER_BANG_SHORT_2, GameSound.FIRECRACKER_BANG_SHORT_3, GameSound.FIRECRACKER_BANG_SHORT_4, GameSound.FIRECRACKER_BANG_SHORT_5, GameSound.FIRECRACKER_BANG_SHORT_6, GameSound.FIRECRACKER_BANG_SHORT_7, GameSound.FIRECRACKER_BANG_SHORT_8, GameSound.FIRECRACKER_BANG_SHORT_9, GameSound.FIRECRACKER_BANG_SHORT_10), {
            rollOffMaxDistance = 250,
            position = p3.position,
            category = AudioCategory.EFFECTS
        })

        local clone = ReplicatedStorage.Assets.Effects.FirecrackerExplosion:Clone()

        clone.Parent = Workspace
        clone.CFrame = CFrame.new(p3.position)
        EffectUtil:playEffects({
            clone
        }, nil, {
            sizeMultiplier = 0.7,
            destroyAfterSec = 3
        })
    end)
end

KnitClient.CreateController(self.new())

return nil
