-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AudioManager = out.AudioCategory, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "IceQueenEffectsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "IceQueenEffectsController"
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("IceQueenFreeze", function(p3) -- line: 38
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), ReplicatedStorage (copy), EntityUtil (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local v3 = EntityUtil:getEntity(p3.to)
        local HumanoidRootPart, IceQueenFreezeParticles, freiya, effects, v4

        if v3 then
            HumanoidRootPart = v3:getInstance():FindFirstChild("HumanoidRootPart")

            if HumanoidRootPart then
                IceQueenFreezeParticles = ReplicatedStorage.Assets.Effects.IceQueenFreezeParticles
                freiya = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(p3.from)].freiya

                if freiya ~= nil then
                    effects = freiya.effects

                    if effects ~= nil then
                        effects = effects.maxStacks
                    end
                else
                    effects = freiya
                end

                v4 = false
            else
                v4 = true
            end
        else
            v4 = true
        end

        if v4 then
            return
        end

        if effects then
            local effects

            if freiya ~= nil then
                effects = freiya.effects

                if effects ~= nil then
                    effects = effects.maxStacks
                end
            else
                effects = freiya
            end

            IceQueenFreezeParticles = effects
        end

        for _, child in IceQueenFreezeParticles:Clone():GetChildren() do
            if child:IsA("ParticleEmitter") then
                child.Parent = HumanoidRootPart
                child.Enabled = false
                child:Emit(p3.strong and 20 or 15)
                task.delay(5, function() -- line: 70
                    -- upvalues: child (copy)
                    child:Destroy()
                end)
            end
        end

        local v6 = Players.LocalPlayer.Character == p3.to
        local v7 = if p3.strong then GameSound.FREIYA_STRONG_PROC else GameSound.FREIYA_PROC
        local PrimaryPart

        if not v6 then
            PrimaryPart = p3.to.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.Position
            end
        end

        local t4 = {
            position = PrimaryPart,
            parent = if v6 then nil else p3.to.PrimaryPart
        }

        t4.category = AudioCategory.EFFECTS
        AudioManager:playAudio(v7, t4)
    end)
    default.Client:Get("IceQueenAbilityEffect"):Connect(function(p4) -- line: 97
        -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), ReplicatedStorage (copy), Workspace (copy), BedwarsKitSkinMeta (copy), GameSound (copy)
        local FrostBiteExplode = ReplicatedStorage.Assets.Effects.FrostBiteExplode
        local FREYA_EXPLOSION = GameSound.FREYA_EXPLOSION
        local Character = p4.user.Character
        local FrostBiteExplode2
        local v8 = FREYA_EXPLOSION

        if Character then
            local freiya = BedwarsKitSkinMeta[KnitClient2.Controllers.KitSkinController:getKitSkin(Character)].freiya
            local effects

            if freiya ~= nil then
                effects = freiya.effects

                if effects ~= nil then
                    effects = effects.explode
                end
            else
                effects = freiya
            end

            if effects then
                local effects

                if freiya ~= nil then
                    effects = freiya.effects

                    if effects ~= nil then
                        effects = effects.explode
                    end
                else
                    effects = freiya
                end

                FrostBiteExplode = effects
            end

            local v10 = if freiya == nil then freiya else freiya.explodeSound

            FrostBiteExplode2 = FrostBiteExplode

            local v11

            if v10 == "" then
            elseif v10 then
                v11 = if freiya ~= nil then freiya.explodeSound else freiya
                v8 = v11
            end
        else
            FrostBiteExplode2 = FrostBiteExplode
        end

        local victim = p4.victim

        if victim ~= nil then
            victim = victim.PrimaryPart

            if victim ~= nil then
                victim = victim.Position
            end
        end

        if not victim then
            return nil
        end

        local clone = FrostBiteExplode2:Clone()

        clone.Anchored = true
        clone.Position = victim
        clone.Parent = Workspace

        local v12 = clone:WaitForChild("CrackAttachment", 3)

        if v12 ~= nil then
            v12 = v12:WaitForChild("Crack", 3)
        end

        if p4.stacks >= 4 and v12 then
            v12:Emit(1)
        end

        local v13 = clone:WaitForChild("Attachment", 1)

        if v13 ~= nil then
            for v14, child in (v13:GetChildren()) do
                local _ = v14 - 1

                if child:IsA("ParticleEmitter") then
                    child:Emit(p4.stacks * 10)
                end
            end
        end

        AudioManager:playAudio(v8, {
            position = victim,
            category = AudioCategory.EFFECTS
        })
        task.delay(1, function() -- line: 173
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
    end)
end

function self.getAttackerKitSkin(_, p6) -- line: 178
    -- upvalues: KnitClient2 (copy), Players (copy)
    local IceQueenAttackerId = p6:GetAttribute("IceQueenAttackerId")
    local PlayerByUserId, v15

    if IceQueenAttackerId == 0 then
        v15 = true
    elseif IceQueenAttackerId == IceQueenAttackerId and IceQueenAttackerId then
        PlayerByUserId = Players:GetPlayerByUserId(IceQueenAttackerId)

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Character
        end

        v15 = false
    else
        v15 = true
    end

    if v15 then
        return nil
    end

    if PlayerByUserId then
        return KnitClient2.Controllers.KitSkinController:getKitSkin(PlayerByUserId)
    end

    return nil
end

KnitClient.CreateController(self.new())

return nil
