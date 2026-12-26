-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService = services.ReplicatedStorage, services.RunService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "TitanBlessingStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "TitanBlessingStatusEffectController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: ClientSyncEvents (copy), KnitController (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p3.statusEffect == StatusEffectType.TITANS_BLESSING or p3.statusEffect == StatusEffectType.SPIRIT_TITANS_BLESSING or p3.statusEffect == StatusEffectType.VOID_TITANS_BLESSING then
            p2:createWingEffect(p3.entityInstance, p3.statusEffect)
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p4) -- line: 38
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p4.statusEffect == StatusEffectType.TITANS_BLESSING or p4.statusEffect == StatusEffectType.SPIRIT_TITANS_BLESSING or p4.statusEffect == StatusEffectType.VOID_TITANS_BLESSING then
            p2:removeWings(p4.entityInstance)
        end
    end)
end

function self.createWingEffect(_, p6, p7) -- line: 44
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), RunService (copy), GameSound (copy), StatusEffectType (copy), WeldUtil (copy)
    if p6:FindFirstChild("BossWings") or p6:FindFirstChild("BossWingsSpirit") or p6:FindFirstChild("BossWingsVoid") then
        return nil
    end

    local clone

    if p7 == StatusEffectType.TITANS_BLESSING then
        clone = ReplicatedStorage.Assets.Effects.BossWings:Clone()
    elseif p7 == StatusEffectType.SPIRIT_TITANS_BLESSING then
        clone = ReplicatedStorage.Assets.Effects.BossWingsSpirit:Clone()
    else
        if p7 ~= StatusEffectType.VOID_TITANS_BLESSING then
            ReplicatedStorage.Assets.Effects.BossWings:Clone()

            return nil
        end

        clone = ReplicatedStorage.Assets.Effects.BossWingsVoid:Clone()
    end

    local v3 = clone or ReplicatedStorage.Assets.Effects.BossWings:Clone()

    v3.Parent = p6

    local v4 = p6:WaitForChild("UpperTorso", 5)

    if v4 ~= nil then
        v4 = v4:WaitForChild("BodyBackAttachment", 3)
    end

    if not v4 then
        return
    end

    WeldUtil:weldAccessory(p6, v3)

    local FROST_STORM_START = GameSound.FROST_STORM_START
    local PrimaryPart = p6.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    local t4 = {
        position = PrimaryPart
    }

    t4.rollOffMaxDistance = 220
    AudioManager:playAudio(FROST_STORM_START, t4)

    local t5 = {}

    for v5, descendant in (v3:GetDescendants()) do
        local _ = v5 - 1

        if (descendant.Name == "grey" or descendant.Name == "neon") and descendant:IsA("MeshPart") then
            table.insert(t5, descendant)
        end

        if descendant:IsA("ParticleEmitter") then
            descendant:Emit(30)
        end
    end

    local n1 = 0
    local connection

    connection = RunService.Heartbeat:Connect(function(p8) -- line: 106
        -- upvalues: t5 (copy), n1 (ref), connection (ref)
        n1 += p8

        if n1 >= 1 then
            connection:Disconnect()
        end

        local function v6(p9) -- line: 112
            -- upvalues: n1 (ref)
            p9.Transparency = 1 - n1

            if p9.Name == "grey" then
                local Descendants = p9:GetDescendants()

                local function v7(p10) -- line: 116
                    if p10:IsA("ParticleEmitter") and p10.Enabled == false then
                        p10.Enabled = true
                    end
                end

                for v8, v9 in Descendants do
                    local _ = v8 - 1

                    if v9:IsA("ParticleEmitter") and v9.Enabled == false then
                        v9.Enabled = true
                    end
                end
            end
        end

        for v10, v11 in t5 do
            v6(v11, v10 - 1, t5)
        end
    end)
end

function self.removeWings(_, p12) -- line: 132
    local BossWings = p12:FindFirstChild("BossWings")

    if BossWings then
        BossWings:Destroy()
    end

    local BossWingsSpirit = p12:FindFirstChild("BossWingsSpirit")

    if BossWingsSpirit then
        BossWingsSpirit:Destroy()
    end

    local BossWingsVoid = p12:FindFirstChild("BossWingsVoid")

    if BossWingsVoid then
        BossWingsVoid:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
