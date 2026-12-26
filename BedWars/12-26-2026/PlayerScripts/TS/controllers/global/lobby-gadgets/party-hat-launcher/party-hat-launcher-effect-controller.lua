-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, PlayerUtil, AudioManager, WatchCharacterAnimation = out.AudioCategory, out.PlayerUtil, out.AudioManager, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "PartyHatLauncherEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PartyHatLauncherEffectController"
    p1.playerHatMap = {}
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: default (copy), AudioCategory (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), FireworkType (copy), ItemType (copy), default2 (copy), GameSound (copy), PlaceUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p3) -- line: 43
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy), PlaceUtil (copy)
        if not PlaceUtil.isLobbyServer() or p3.projectile.Name ~= "party_hat_missile" then
            return nil
        end

        KnitClient.Controllers.FireworkController:playFireworkEffect(p3.hitPosition, FireworkType.CONFETTI, {
            sizeMultiplier = 1,
            noSound = true
        })
        AudioManager:playAudio(GameSound.CONFETTI, {
            volumeMultiplier = 0.8,
            rollOffMaxDistance = 1000,
            rollOffMinDistance = 200,
            position = p3.hitPosition,
            category = AudioCategory.COSMETICS
        })
        AudioManager:playAudio(GameSound.CONFETTI_POPPER, {
            volumeMultiplier = 0.4,
            rollOffMaxDistance = 1000,
            rollOffMinDistance = 200,
            position = p3.hitPosition,
            category = AudioCategory.COSMETICS
        })
    end)
    default2.Client:Get("PartyHatMissileHit"):Connect(function(p4) -- line: 69
        -- upvalues: p2 (copy)
        p2:giveHat(p4.playerInRange, p4.hatAccessory)
    end)
    default2.Client:Get("PartyHatSyncHats"):Connect(function(p5) -- line: 72
        -- upvalues: p2 (copy)
        for v3, v4 in p5.playerHatMap do
            p2:giveHat(v3, v4)
        end
    end)
    WatchCharacterAnimation({
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT),
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD)
    }, function(p6, p7) -- line: 82
        -- upvalues: default (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy), WeldUtil (copy)
        local Character = p6.Character

        if not Character then
            return nil
        end

        local Animation = p7.Animation

        if Animation ~= nil then
            Animation = Animation.AnimationId
        end

        if Animation == GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT) then
            local v5 = EntityUtil:getEntity(p6)

            if v5 ~= nil then
                v5 = v5:getHandItemInstanceFromCharacter()
            end

            if v5 and v5.Name == ItemType.PARTY_HAT_LAUNCHER then
                v5.Handle.Missile.Transparency = 1

                local Descendants = v5:GetDescendants()

                local function v6(p8) -- line: 102
                    if p8:IsA("ParticleEmitter") then
                        p8:Emit(5)
                    end
                end

                for v7, v8 in Descendants do
                    local _ = v7 - 1

                    if v8:IsA("ParticleEmitter") then
                        v8:Emit(5)
                    end
                end
            end
        end

        if Animation ~= GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD) then
            return
        end

        local v9 = EntityUtil:getEntity(p6)

        if v9 ~= nil then
            v9 = v9:getHandItemInstanceFromCharacter()
        end

        if not v9 or v9.Name ~= ItemType.PARTY_HAT_LAUNCHER then
            return
        end

        p7:GetMarkerReachedSignal("grab_missile"):Connect(function() -- line: 120
            -- upvalues: p7 (copy), Character (copy), v9 (ref), default (copy), ReplicatedStorage (copy), ItemType (copy), WeldUtil (copy)
            local v10 = ReplicatedStorage:WaitForChild("Items", 10)

            if v10 ~= nil then
                v10 = v10:WaitForChild(ItemType.PARTY_HAT_MISSILE, 3)
            end

            if not v10 then
                default.Warn("[PartyHatLauncherEffectController] Missile template was not available.")

                return nil
            end

            local clone = v10:Clone()

            p7:GetMarkerReachedSignal("insert_missile"):Connect(function() -- line: 131
                -- upvalues: clone (copy), v9 (ref)
                clone:Destroy()

                if v9.Parent and v9:FindFirstChild("Handle") then
                    v9.Handle.Missile.Transparency = 0
                end
            end)

            local Humanoid = Character:FindFirstChildWhichIsA("Humanoid")

            if Humanoid ~= nil then
                Humanoid:AddAccessory(clone)
            end

            WeldUtil:weldCharacterAccessories(Character)
        end)
    end)
end

function self.giveHat(p9, p10, p11) -- line: 148
    -- upvalues: PlayerUtil (copy), WeldUtil (copy)
    if p9.playerHatMap[p10] ~= nil then
        local v11 = p9.playerHatMap[p10]

        if v11 then
            v11:Destroy()
        end
    end

    local v12 = PlayerUtil.waitForCharacter(p10)

    if not v12 then
        return nil
    end

    local clone = p11:Clone()

    clone.Parent = v12
    WeldUtil:weldAccessory(v12, clone)
    p9.playerHatMap[p10] = clone
end

KnitClient.CreateController(self.new())

return nil
