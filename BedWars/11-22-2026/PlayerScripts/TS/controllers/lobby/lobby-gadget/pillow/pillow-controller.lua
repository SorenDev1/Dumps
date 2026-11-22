-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, RandomUtil, AudioManager = out.AudioCategory, out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "PillowController"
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
    -- upvalues: KnitController (copy), default (copy)
    KnitController.constructor(p1)
    p1.Name = "PillowController"
    p1.pillowRemote = default.Client:Get("PillowSwing")
    p1.playEffectsRemoteEvent = default.Client:Get("PillowEffects")
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SwordSwing:connect(function(p3) -- line: 40
        -- upvalues: p2 (copy), ItemType (copy)
        local pillowRemote, chargedAttack, v3

        if p3:isCancelled() then
            v3 = true
        elseif p3.swordType == ItemType.PILLOW then
            pillowRemote = p2.pillowRemote
            chargedAttack = p3.chargedAttack

            if chargedAttack ~= nil then
                chargedAttack = chargedAttack.chargeRatio
            end

            v3 = false
        else
            v3 = true
        end

        if v3 then
            return nil
        end

        if chargedAttack == nil then
            chargedAttack = 0
        end

        pillowRemote:CallServerAsync(chargedAttack)
    end)
    p2.playEffectsRemoteEvent:Connect(function(p4) -- line: 55
        -- upvalues: AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
        local v4 = Maid.new()
        local v5 = false
        local playerIds = p4.playerIds

        local function v6(p5) -- line: 59
            -- upvalues: p4 (copy), v4 (copy), v5 (ref), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
            local PlayerByUserId = Players:GetPlayerByUserId(p5)

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.Character
            end

            if PlayerByUserId ~= nil then
                PlayerByUserId = PlayerByUserId.PrimaryPart

                if PlayerByUserId ~= nil then
                    PlayerByUserId = PlayerByUserId.Position
                end
            end

            if not PlayerByUserId then
                return
            end

            if not v5 then
                AudioManager:playAudio(RandomUtil.fromList(GameSound.PILLOW_HIT_1, GameSound.PILLOW_HIT_2, GameSound.PILLOW_HIT_3), {
                    rollOffMaxDistance = 220,
                    volumeMultiplier = 1.8,
                    position = PlayerByUserId,
                    category = AudioCategory.COSMETICS
                })
                v5 = true
            end

            local clone = ReplicatedStorage.Assets.Effects.WhiteFeatherEffect:Clone()

            clone.Position = PlayerByUserId
            clone.Parent = Workspace
            task.delay(0.3, function() -- line: 86
                -- upvalues: clone (copy), p4 (copy)
                if clone == nil then
                    return
                end

                for v7, child in (clone:GetChildren()) do
                    local _ = v7 - 1

                    if child:IsA("ParticleEmitter") then
                        child:Emit(p4.charged and 30 or 5)
                    end
                end
            end)
            v4:GiveTask(clone)
        end

        for v8, v9 in playerIds do
            v6(v9, v8 - 1, playerIds)
        end

        task.delay(3, function() -- line: 106
            -- upvalues: v4 (copy)
            return v4:DoCleaning()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
