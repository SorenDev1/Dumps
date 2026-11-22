-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage = services.CollectionService, services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "MageFireController"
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
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "MageFireController"
    p1.maid = Maid.new()
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileHit:connect(function(p3) -- line: 39
        -- upvalues: p2 (copy), EntityUtil (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if p3:isCancelled() or p3.projectileType ~= "mage_spell_fire" or p3.shooter == nil then
            return nil
        end

        local v3 = p3.shooter:getInstance()

        if not v3 then
            return nil
        end

        local v4 = EntityUtil:getPlayerFromEntityInstance(v3)

        if not v4 then
            return nil
        end

        local hitEntity = p3.hitEntity

        if hitEntity ~= nil then
            hitEntity = hitEntity:getInstance()
        end

        if not hitEntity then
            return nil
        end

        if StatusEffectUtil:isActive(v3, StatusEffectType.MAGE_FIRE_ELEMENT) then
            p2:playFireElementExplosion(v4, p3.hitData.hitCFrame.Position)
            p2:applyBurnParticles(hitEntity)
        end
    end)
end

function self.playFireElementExplosion(_, _, p6) -- line: 71
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), GameSound (copy), EffectUtil (copy)
    local clone = ReplicatedStorage.Assets.Effects.Explosion:Clone()

    clone.Transparency = 1
    clone:PivotTo(CFrame.new(p6))
    EffectUtil:playEffects({
        clone
    }, nil, {
        sizeMultiplier = 0.5,
        particleMultiplier = 0.5
    })
    AudioManager:playAudio(GameSound.BURN_HIT, {
        position = p6
    })
    task.delay(1.5, function() -- line: 82
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

function self.applyBurnParticles(p7, p8) -- line: 86
    -- upvalues: AudioManager (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), BalanceFile (copy), GameSound (copy)
    if p8.PrimaryPart == nil then
        return nil
    end

    local v5 = p8 == Players.LocalPlayer.Character
    local UpperTorso = p8:FindFirstChild("UpperTorso")

    if not UpperTorso then
        return nil
    end

    local t4 = {}

    for _, child in ReplicatedStorage.Assets.Effects.Burn:GetChildren() do
        local clone = child:Clone()

        clone.Parent = UpperTorso

        if v5 and (clone:IsA("ParticleEmitter") or clone:IsA("Beam")) then
            CollectionService:AddTag(clone, "FirstPersonHidden")
        end

        table.insert(t4, clone)
    end

    local BURN_LOOP = GameSound.BURN_LOOP
    local t5 = {
        looped = true
    }

    if v5 then
        t5.position = nil
        t5.parent = nil
    else
        t5.position = p8.PrimaryPart.Position
        t5.parent = p8.PrimaryPart
    end

    local v6 = AudioManager:playAudio(BURN_LOOP, t5)

    p7.maid:GiveTask(function() -- line: 114
        -- upvalues: t4 (copy), v6 (copy)
        if v6 ~= nil then
            v6:Stop()
        end

        local function v7(p9) -- line: 120
            if p9:IsA("ParticleEmitter") then
                p9.Enabled = false
                task.delay(0.5, function() -- line: 123
                    -- upvalues: p9 (copy)
                    p9:Destroy()
                end)
            else
                p9:Destroy()
            end
        end

        for v8, v9 in t4 do
            v7(v9, v8 - 1, t4)
        end
    end)
    task.delay(BalanceFile.MAGE_BURN_DURATION, function() -- line: 134
        -- upvalues: p7 (copy)
        p7.maid:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
