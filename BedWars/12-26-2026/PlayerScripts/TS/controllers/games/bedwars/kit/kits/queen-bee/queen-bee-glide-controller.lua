-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AudioManager, WatchCharacter = out.AbilityState, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, RunService, Workspace = services.Players, services.RunService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CloudEnchantUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "enchant", "cloud", "cloud-enchant-util").CloudEnchantUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local QueenBeeUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "queen-bee", "queen-bee-util").QueenBeeUtil
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BeeParticle = RuntimeLib.import(script, script.Parent, "bee-particle").BeeParticle
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "QueenBeeGlideController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.QUEEN_BEE)
    p1.Name = "QueenBeeGlideController"
    p1.gliding = false
    p1.glideEffects = {}
    p1.wingOriginalState = {}
end

function self.onKitLocalActivated(p2, p3) -- line: 49
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), RunService (copy), AbilityId (copy), CloudEnchantUtil (copy), EntityUtil (copy), default2 (copy)
    p3:GiveTask((default2.Client:Get("EndGlide"):Connect(function() -- line: 50
        -- upvalues: p2 (copy)
        local glideMaid = p2.glideMaid

        if glideMaid ~= nil then
            glideMaid:DoCleaning()
        end
    end)))
    p3:GiveTask(RunService.Heartbeat:Connect(function() -- line: 57
        -- upvalues: p2 (copy), Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), CloudEnchantUtil (copy), EntityUtil (copy)
        local v3 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.QUEEN_BEE_GLIDE)

        if v3 then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character.PrimaryPart
            end

            local v4 = EntityUtil:getEntity(Players.LocalPlayer)

            if v4 ~= nil then
                v4 = v4:getInstance()
            end

            if Character and v4 then
                if CloudEnchantUtil:isAboveVoid(v4, 15) then
                    if Character.AssemblyLinearVelocity.Y > -8 then
                        return nil
                    end

                    if not p2.gliding then
                        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v3, AbilityState.READY)
                    end

                    return
                end

                if v3.abilityState == AbilityState.READY then
                    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v3, AbilityState.DISABLED)
                end
            end
        end

        return nil
    end))
end

function self.onKitLocalDeactivated(_) -- line: 89
end

function self.onKitReplicationActivated(p5, p6) -- line: 91
    -- upvalues: WatchCharacter (copy), QueenBeeUtil (copy)
    p6:GiveTask(WatchCharacter(function(_, p8, p9) -- line: 92
        -- upvalues: p5 (copy), QueenBeeUtil (copy)
        p9:GiveTask(p8:GetAttributeChangedSignal(QueenBeeUtil.GLIDE_ATTRIBUTE):Connect(function() -- line: 101
            -- upvalues: p8 (copy), p5 (copy), QueenBeeUtil (copy)
            local Attribute = p8:GetAttribute(QueenBeeUtil.GLIDE_ATTRIBUTE)

            if Attribute == nil then
                Attribute = false
            end

            p5:setGlideEffectEnabled(p8, Attribute)
        end))
        p9:GiveTask(function() -- line: 104
            -- upvalues: p8 (copy), p5 (copy)
            return p5:setGlideEffectEnabled(p8, false)
        end)

        local Attribute = p8:GetAttribute(QueenBeeUtil.GLIDE_ATTRIBUTE)

        if Attribute == nil then
            Attribute = false
        end

        p5:setGlideEffectEnabled(p8, Attribute)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 110
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 112
end

function self.onAbilityUsed(p14, _, p16) -- line: 114
    -- upvalues: Players (copy), AbilityId (copy)
    if p16.userCharacter ~= Players.LocalPlayer.Character or p16.ability ~= AbilityId.QUEEN_BEE_GLIDE then
        return nil
    end

    p14:enableGlide()
end

function self.setGlideEffectEnabled(p17, p18, p19) -- line: 123
    -- upvalues: AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), RunService (copy), default (copy), GameSound (copy), BeeParticle (copy)
    local v5 = p17.glideEffects[p18]

    if v5 ~= nil then
        v5:DoCleaning()
    end

    if not p19 then
        return
    end

    local v6 = true
    local v7 = Maid.new()

    v7:GiveTask(function() -- line: 133
        -- upvalues: v6 (ref)
        v6 = false
    end)
    p17.glideEffects[p18] = v7

    local v8 = KnitClient.Controllers.KitSkinController:getCharacterKitSkinMeta(p18)

    if v8 ~= nil then
        v8 = v8.flora
    end

    if v8 ~= nil then
        v8 = v8.glideSound
    end

    if v8 == nil then
        v8 = GameSound.QUEEN_BEE_GLIDE
    end

    local v9 = AudioManager:playAudio(v8, {
        looped = true,
        volumeMultiplier = 3.4,
        parent = p18.PrimaryPart
    })

    v7:GiveTask(function() -- line: 158
        -- upvalues: v9 (copy)
        if v9 ~= nil then
            v9:Stop()
        end
    end)

    local n1 = 0
    local v10 = false

    while true do
        if v10 then
            n1 += 1
        else
            v10 = true
        end

        if n1 < 4 then
            v7:GiveTask(BeeParticle.new(p18))
            continue
        end

        break
    end

    task.spawn(function() -- line: 181
        -- upvalues: p17 (copy), p18 (copy), v6 (ref), v7 (copy), Linear (copy), RunService (copy), default (copy)
        local v11 = p18:FindFirstChild("3DClothing")

        if v11 ~= nil then
            v11 = v11:FindFirstChild("UpperTorso")
        end

        if v11 then
            local n2 = 0
            local v12 = false

            while true do
                if v12 then
                    n2 += 1
                else
                    v12 = true
                end

                if not (n2 < 3 and v6) then
                    break
                end

                local v15 = v11:FindFirstChild("transparent" .. (if n2 == 0 then "" else tostring(n2 + 1)))

                if v15 then
                    local n3 = 0
                    local connection = RunService.Heartbeat:Connect(function(p20) -- line: 206
                        -- upvalues: v15 (copy), n3 (ref), p17 (copy)
                        n3 += p20
                        p17:lerpWingNeon(v15, (math.sin(n3 * 2.5)))
                    end)

                    v7:GiveTask(function() -- line: 210
                        -- upvalues: v15 (copy), n3 (ref), connection (copy), p17 (copy), Linear (copy), default (copy)
                        connection:Disconnect()

                        local v18 = math.sin(n3 * 2.5)

                        default(0.4, Linear, function(p21) -- line: 213
                            -- upvalues: v18 (copy), v15 (copy), p17 (copy)
                            p17:lerpWingNeon(v15, (1 - p21) * v18)
                        end)
                    end)
                    task.wait(0.12)
                end
            end
        end
    end)
end

function self.enableGlide(p22) -- line: 224
    -- upvalues: Maid (copy), make (copy), Players (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), CloudEnchantUtil (copy), EntityUtil (copy), QueenBeeUtil (copy)
    local glideMaid = p22.glideMaid

    if glideMaid ~= nil then
        glideMaid:DoCleaning()
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    p22.glideMaid = Maid.new()
    p22.gliding = true
    p22.glideMaid:GiveTask(function() -- line: 239
        -- upvalues: p22 (copy)
        p22.gliding = false
    end)

    local v20 = make("BodyForce", {
        Parent = Character,
        Force = Vector3.new(0, Character.AssemblyMass * Workspace.Gravity / 2, 0)
    })

    p22.glideMaid:GiveTask(function() -- line: 246
        -- upvalues: v20 (copy)
        v20:Destroy()
    end)
    p22.glideMaid:GiveTask(function() -- line: 249
        -- upvalues: p22 (copy), Character (ref), Players (copy), RunService (copy), CloudEnchantUtil (copy), EntityUtil (copy)
        RunService.Heartbeat:Connect(function() -- line: 250
            -- upvalues: p22 (copy), Character (ref), Players (copy), CloudEnchantUtil (copy), EntityUtil (copy)
            local v21 = EntityUtil:getEntity(Players.LocalPlayer)

            if v21 ~= nil then
                v21 = v21:getInstance()
            end

            if Character and v21 then
                if CloudEnchantUtil:isAboveVoid(v21, 8) then
                    return
                end

                local glideMaid = p22.glideMaid

                if glideMaid ~= nil then
                    glideMaid:DoCleaning()
                end

                return nil
            end

            local glideMaid = p22.glideMaid

            if glideMaid ~= nil then
                glideMaid:DoCleaning()
            end

            return nil
        end)
    end)
    p22.glideMaid:GiveTask(QueenBeeUtil:runGlidePhysics(function(p23) -- line: 272
        -- upvalues: p22 (copy), Character (ref)
        if not Character.Parent then
            local glideMaid = p22.glideMaid

            if glideMaid ~= nil then
                glideMaid:DoCleaning()
            end

            return nil
        end

        if not (Character.AssemblyLinearVelocity.Y < p23) then
            return
        end

        local AssemblyLinearVelocity = Character.AssemblyLinearVelocity
        local v22 = Vector3.new(0, p23, 0)

        Character.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 1) + v22
    end))

    local v23 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.QUEEN_BEE_FLOAT, {
        looped = true
    })

    if v23 then
        p22.glideMaid:GiveTask(function() -- line: 292
            -- upvalues: v23 (copy)
            return v23:Stop()
        end)
    end

    local v24 = true

    p22.glideMaid:GiveTask(function() -- line: 298
        -- upvalues: v24 (ref)
        v24 = false
    end)
    task.delay(QueenBeeUtil.GLIDE_DURATION_SEC, function() -- line: 301
        -- upvalues: p22 (copy), v24 (ref)
        if not v24 then
            return nil
        end

        local glideMaid = p22.glideMaid

        if glideMaid ~= nil then
            glideMaid:DoCleaning()
        end
    end)
end

function self.lerpWingNeon(p24, p25, p26) -- line: 311
    for _, child in p25:GetChildren() do
        if child:IsA("BasePart") or child:IsA("Decal") then
            p24:lerpWingNeon(child, p26)
        end
    end

    local v25 = math.clamp(p26, 0, 1)
    local v26 = p24.wingOriginalState[p25]
    local v27

    if v26 then
        v27 = v26
    else
        local v28 = v26

        if p25:IsA("BasePart") then
            v28 = {
                transparency = p25.Transparency,
                color = p25.Color
            }
            p24.wingOriginalState[p25] = v28
        end

        if p25:IsA("Decal") then
            v27 = {
                transparency = p25.Transparency
            }
            p24.wingOriginalState[p25] = v27
        else
            v27 = v28
        end
    end

    if p25:IsA("BasePart") and (if v27 == nil then v27 else v27.color) then
        local color = v27.color

        p25.Color = if color ~= nil then color:Lerp(Color3.fromRGB(250, 166, 83), v25) else color
    end

    local v29 = p25:IsA("BasePart") and (if v27 == nil then v27 else v27.transparency)

    if v29 ~= 0 and v29 == v29 and v29 then
        p25.Transparency = (1 - v25) * v27.transparency + v25 * 0
    end

    local v30 = p25:IsA("Decal") and (if v27 == nil then v27 else v27.transparency)

    if v30 ~= 0 and v30 == v30 and v30 then
        p25.Transparency = (1 - v25) * v27.transparency + v25 * 1
    end
end

KnitClient.CreateController(self.new())

return nil
