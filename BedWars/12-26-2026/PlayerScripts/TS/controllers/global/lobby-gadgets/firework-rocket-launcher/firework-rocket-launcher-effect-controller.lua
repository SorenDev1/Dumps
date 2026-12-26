-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, WatchCharacterAnimation = out.RandomUtil, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ExplosionType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "explosion", "explosion-type").ExplosionType
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "FireworkRocketLauncherEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FireworkRocketLauncherEffectController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: default (copy), RandomUtil (copy), WatchCharacterAnimation (copy), KnitClient (copy), v1 (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ExplosionType (copy), FireworkType (copy), ItemType (copy), PlaceUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p3) -- line: 41
        -- upvalues: RandomUtil (copy), KnitClient (copy), v1 (copy), FireworkType (copy), PlaceUtil (copy)
        if not PlaceUtil.isLobbyServer() or p3.projectile.Name ~= "firework_rocket_missile" then
            return nil
        end

        local v4 = v1.values(FireworkType)

        KnitClient.Controllers.FireworkController:playFireworkEffect(p3.hitPosition, RandomUtil.fromList(unpack(v4)), {
            sizeMultiplier = 1,
            volumeMultiplier = 0.8
        })
    end)
    ClientSyncEvents.ExplosionEffect:connect(function(p4) -- line: 55
        -- upvalues: RandomUtil (copy), KnitClient (copy), v1 (copy), ExplosionType (copy), FireworkType (copy), PlaceUtil (copy)
        if p4.explosionType == ExplosionType.FIREWORK_ROCKET and PlaceUtil.isGameServer() then
            local v5 = v1.values(FireworkType)

            KnitClient.Controllers.FireworkController:playFireworkEffect(p4.position, RandomUtil.fromList(unpack(v5)), {
                sizeMultiplier = 1.2,
                volumeMultiplier = 0.8
            })
        end
    end)
    WatchCharacterAnimation({
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT),
        GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD)
    }, function(p5, p6) -- line: 65
        -- upvalues: default (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), ItemType (copy), WeldUtil (copy)
        local Character = p5.Character

        if not Character then
            return nil
        end

        local Animation = p6.Animation

        if Animation ~= nil then
            Animation = Animation.AnimationId
        end

        if Animation == GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_SHOT) then
            local v6 = EntityUtil:getEntity(p5)

            if v6 ~= nil then
                v6 = v6:getHandItemInstanceFromCharacter()
            end

            if v6 and v6.Name == ItemType.FIREWORK_ROCKET_LAUNCHER then
                v6.Handle.Missile.Transparency = 1

                local Descendants = v6:GetDescendants()

                local function v7(p7) -- line: 85
                    if p7:IsA("ParticleEmitter") then
                        p7:Emit(5)
                    end
                end

                for v8, v9 in Descendants do
                    local _ = v8 - 1

                    if v9:IsA("ParticleEmitter") then
                        v9:Emit(5)
                    end
                end
            end
        end

        if Animation ~= GameAnimationUtil:getAssetId(AnimationType.ROCKET_LAUNCHER_RELOAD) then
            return
        end

        local v10 = EntityUtil:getEntity(p5)

        if v10 ~= nil then
            v10 = v10:getHandItemInstanceFromCharacter()
        end

        if not v10 or v10.Name ~= ItemType.FIREWORK_ROCKET_LAUNCHER then
            return
        end

        p6:GetMarkerReachedSignal("grab_missile"):Connect(function() -- line: 103
            -- upvalues: p6 (copy), Character (copy), v10 (ref), default (copy), ReplicatedStorage (copy), ItemType (copy), WeldUtil (copy)
            local v11 = ReplicatedStorage:WaitForChild("Items", 10)

            if v11 ~= nil then
                v11 = v11:WaitForChild(ItemType.FIREWORK_ROCKET_MISSILE, 3)
            end

            if not v11 then
                default.Warn("[FireworkRocketLauncherEffectController] Missile template was not available.")

                return nil
            end

            local clone = v11:Clone()

            p6:GetMarkerReachedSignal("insert_missile"):Connect(function() -- line: 114
                -- upvalues: clone (copy), v10 (ref)
                clone:Destroy()

                if v10.Parent and v10:FindFirstChild("Handle") then
                    v10.Handle.Missile.Transparency = 0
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

KnitClient.CreateController(self.new())

return nil
