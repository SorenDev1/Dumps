-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "GumballLauncherController"
    end
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), GameSound (copy)
    p1.jumpStuckSounds = {
        GameSound.GUMBALL_LAUNCHER_JUMP_STUCK_1,
        GameSound.GUMBALL_LAUNCHER_JUMP_STUCK_2,
        GameSound.GUMBALL_LAUNCHER_JUMP_STUCK_3
    }
    p1.rng = Random.new()
    p1.denyJumpMaid = Maid.new()
end

function self.onStart(p2) -- line: 35
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), UserInputService (copy), ClientSyncEvents (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    local PreloadController = KnitClient.Controllers.PreloadController
    local GUMBALL_LAUNCHER = ItemType.GUMBALL_LAUNCHER
    local t4 = {}
    local t5 = {}
    local v3 = #t5
    local jumpStuckSounds = p2.jumpStuckSounds
    local v4 = #jumpStuckSounds

    table.move(jumpStuckSounds, 1, v4, v3 + 1, t5)

    local v5 = v3 + v4

    t5[v5 + 1] = GameSound.GUMBALL_LAUNCHER_SPLATTER_1
    t5[v5 + 2] = GameSound.GUMBALL_LAUNCHER_SPLATTER_2
    t5[v5 + 3] = GameSound.GUMBALL_LAUNCHER_SPLATTER_3
    t5[v5 + 4] = GameSound.GUMBALL_LAUNCHER_SHOT_1
    t5[v5 + 5] = GameSound.GUMBALL_LAUNCHER_SHOT_2
    t5[v5 + 6] = GameSound.GUMBALL_LAUNCHER_SHOT_3
    t5[v5 + 7] = GameSound.GUM_FOOTSTEP_1
    t5[v5 + 8] = GameSound.GUM_FOOTSTEP_2
    t5[v5 + 9] = GameSound.GUM_FOOTSTEP_3
    t5[v5 + 10] = GameSound.GUM_FOOTSTEP_4
    t4.sounds = t5
    t4.animations = { AnimationType.ROCKET_LAUNCHER_IDLE }
    PreloadController:preloadForItemType(GUMBALL_LAUNCHER, t4)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 59
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), UserInputService (copy)
        if p2:isInvalidStatusEffectEvent(p3.entityInstance, p3.statusEffect) then
            return nil
        end

        p2.denyJumpMaid:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 63
            -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy)
            local v7 = math.floor(p2.rng:NextNumber() * #p2.jumpStuckSounds)

            AudioManager:playAudio(p2.jumpStuckSounds[v7 + 1], {
                category = AudioCategory.EFFECTS
            })
        end))
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 71
        -- upvalues: p2 (copy)
        if p2:isInvalidStatusEffectEvent(p4.entityInstance, p4.statusEffect) then
            return nil
        end

        p2.denyJumpMaid:DoCleaning()
    end)
end

function self.isInvalidStatusEffectEvent(_, p6, p7) -- line: 78
    -- upvalues: Players (copy), StatusEffectType (copy)
    if p6 == Players.LocalPlayer.Character then
        return p7 ~= StatusEffectType.STICKY_BOOTS
    end

    return true
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/items/gumball-launcher/gumball-launcher-controller@GumballLauncherController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
