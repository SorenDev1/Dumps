-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCharacter, WatchCharacterAnimation = out.AudioManager, out.WatchCharacter, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local HttpService, Players, ReplicatedStorage = services.HttpService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local PyroUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "pyro-util").PyroUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "PyroController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PyroController"
end

function self.KnitStart(_) -- line: 41
    -- upvalues: RuntimeLib (copy), AudioManager (copy), WatchCharacter (copy), WatchCharacterAnimation (copy), KnitClient (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), PyroUtil (copy), GameSound (copy), WeldUtil (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.FLAMETHROWER_USE,
            AnimationType.FLAMETHROWER_UPGRADE,
            AnimationType.FLAMETHROWER_IDLE
        }
    })
    WatchCharacter(function(p3, p4, p5) -- line: 46
        -- upvalues: RuntimeLib (copy), Players (copy), ReplicatedStorage (copy)
        if p3 == Players.LocalPlayer then
            return nil
        end

        local v3, clone

        local function handleBrittle(p6) -- line: 52
            -- upvalues: p4 (copy), p5 (copy), v3 (ref), clone (ref), RuntimeLib (copy), ReplicatedStorage (copy)
            if p6 == 0 or p6 ~= p6 or not p6 or p6 < os.time() then
                local v4 = clone

                if v4 ~= nil then
                    v4 = v4.Parent
                end

                if v4 then
                    clone:Destroy()
                end

                return nil
            end

            local Head = p4:FindFirstChild("Head")

            if not Head then
                return nil
            end

            local v5 = clone

            if v5 ~= nil then
                v5 = v5.Parent
            end

            if not v5 then
                local v6 = ReplicatedStorage:WaitForChild("Assets", 10)

                if not v6 then
                    return nil
                end

                local v7 = v6:WaitForChild("Effects", 3)

                if not v7 then
                    return nil
                end

                local v8 = v7:WaitForChild("BrittleParticle", 3)

                if not v8 then
                    return nil
                end

                clone = v8:FindFirstChildWhichIsA("Attachment"):Clone()
                clone.Parent = Head
            end

            if v3 then
                v3:cancel()
            end

            v3 = RuntimeLib.Promise.delay(p6 - os.time()):andThen(function() -- line: 91
                -- upvalues: clone (ref)
                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end)
            p5:GiveTask(function() -- line: 98
                -- upvalues: v3 (ref), clone (ref)
                local v9 = v3

                if v9 ~= nil then
                    v9:cancel()
                end

                local clone2 = clone

                if clone2 ~= nil then
                    clone2:Destroy()
                end
            end)
        end

        handleBrittle(p3:GetAttribute("BrittleUntil"))
        p5:GiveTask(p3:GetAttributeChangedSignal("BrittleUntil"):Connect(function() -- line: 110
            -- upvalues: p3 (copy), handleBrittle (copy)
            handleBrittle(p3:GetAttribute("BrittleUntil"))
        end))
    end)

    local t4 = {}
    local t5 = {}

    WatchCharacterAnimation({
        GameAnimationUtil:getAssetId(AnimationType.FLAMETHROWER_UPGRADE),
        GameAnimationUtil:getAssetId(AnimationType.FLAMETHROWER_USE)
    }, function(p7, p8) -- line: 117
        -- upvalues: t4 (copy), t5 (copy), AudioManager (copy), HttpService (copy), Players (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), PyroUtil (copy), GameSound (copy), WeldUtil (copy)
        local Character = p7.Character

        if not Character then
            return nil
        end

        local Animation = p8.Animation

        if Animation ~= nil then
            Animation = Animation.AnimationId
        end

        local FLAMETHROWER_COOLDOWN_SEC = PyroUtil.FLAMETHROWER_COOLDOWN_SEC
        local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(FLAMETHROWER_COOLDOWN_SEC).cooldown

        if Animation == GameAnimationUtil:getAssetId(AnimationType.FLAMETHROWER_USE) then
            local v10 = tick()
            local v11 = t4[p7]

            if v11 == nil then
                v11 = 0
            end

            if v10 - v11 < cooldown * 0.95 then
                return nil
            end

            t4[p7] = tick()

            local v12 = EntityUtil:getEntity(p7)

            if v12 ~= nil then
                v12 = v12:getHandItemInstanceFromCharacter()
            end

            if v12 then
                local v13 = AudioManager:playAudio(GameSound.FLAMETHROWER_USE, {
                    position = if p7 == Players.LocalPlayer then nil else Character:GetPivot().Position
                })
                local v14 = HttpService:GenerateGUID()

                PyroUtil.setEnabled(v12, true, v14)

                local Destroying = p8.Destroying
                local v15 = v12

                Destroying:Connect(function() -- line: 156
                    -- upvalues: v13 (copy), v14 (copy), v15 (copy), PyroUtil (copy)
                    PyroUtil.setEnabled(v15, false, v14)

                    if v13 ~= nil then
                        v13:Stop()
                    end

                    if v13 ~= nil then
                        v13:Destroy()
                    end
                end)
            end
        end

        if Animation ~= GameAnimationUtil:getAssetId(AnimationType.FLAMETHROWER_UPGRADE) then
            return
        end

        local v16 = tick()
        local v17 = t5[p7]

        if v17 == nil then
            v17 = 0
        end

        if v16 - v17 < 1 then
            return nil
        end

        t5[p7] = tick()

        local v18 = AudioManager:playAudio(GameSound.FLAMETHROWER_UPGRADE, {
            position = if p7 == Players.LocalPlayer then nil else Character:GetPivot().Position
        })

        task.spawn(function() -- line: 188
            -- upvalues: p8 (copy), Character (copy), v18 (copy), ReplicatedStorage (copy), WeldUtil (copy)
            p8:GetMarkerReachedSignal("spawn_blowtorch"):Wait()

            local v19 = ReplicatedStorage:WaitForChild("Assets", 10)

            if not v19 then
                return nil
            end

            local v20 = v19:WaitForChild("Effects", 3)

            if not v20 then
                return nil
            end

            local v21 = v20:WaitForChild("BlowTorch", 3)

            if not v21 then
                return nil
            end

            local clone = v21:Clone()

            clone.Parent = Character
            WeldUtil:weldCharacterAccessories(Character)
            p8:GetMarkerReachedSignal("activate_blowtorch"):Wait()

            local Descendants = clone:GetDescendants()

            local function v22(p9) -- line: 207
                if p9:IsA("ParticleEmitter") then
                    p9.Enabled = true
                end

                if p9:IsA("Light") then
                    p9.Enabled = true
                end
            end

            for v23, v24 in Descendants do
                local _ = v23 - 1

                if v24:IsA("ParticleEmitter") then
                    v24.Enabled = true
                end

                if v24:IsA("Light") then
                    v24.Enabled = true
                end
            end

            p8:GetMarkerReachedSignal("despawn_blowtorch"):Wait()
            clone:Destroy()

            if v18 ~= nil then
                v18:Stop()
            end

            if v18 ~= nil then
                v18:Destroy()
            end
        end)
    end)
    EntityDamageEventZap.On(function(p10, _, _, _, _, _, _, p17, _, _, _, _, _, _) -- line: 232
        -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
        if not (if p17 == nil then p17 else p17.pyroBrittleAttack) then
            return
        end

        local BRITTLE_HIT = GameSound.BRITTLE_HIT
        local PrimaryPart

        if p10 ~= Players.LocalPlayer.Character then
            PrimaryPart = p10.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        end

        AudioManager:playAudio(BRITTLE_HIT, {
            position = PrimaryPart
        })
    end)
end

function self.openUpgradeMenu(_) -- line: 257
    -- upvalues: Flamework (copy), BedwarsAppIds (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.FLAMETHROWER_UPGRADES, {})
end

KnitClient.CreateController(self.new())

return nil
