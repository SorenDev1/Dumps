-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "KnightShieldController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "KnightShieldController"
    p1.shieldRaisedMaidMap = {}
    p1.charactersInShield = {}
    p1.shieldLastThresholdMap = {}
end

function self.isRelevantItem(_, p3) -- line: 41
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.KNIGHT_SHIELD
end

function self.onEnable(_, _, _) -- line: 44
    -- upvalues: Flamework (copy), AbilityId (copy), AbilityMeta (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE, AbilityMeta[AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE].triggerConfig)
end

function self.onDisable(_) -- line: 47
    -- upvalues: Flamework (copy), AbilityId (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):disableAbility(AbilityId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE)
end

function self.KnitStart(p8) -- line: 51
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AbilityId (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    HandKnitController.KnitStart(p8)
    ClientSyncEvents.EntityChangeHeldItem:connect(function(p9) -- line: 53
        -- upvalues: p8 (copy), ItemType (copy)
        local item = p9.item

        if item ~= nil then
            item = item.Name
        end

        if item ~= ItemType.KNIGHT_SHIELD and p8.shieldRaisedMaidMap[p9.entity:getInstance()] ~= nil then
            p8:lowerShield(p9.entity:getInstance())
        end
    end)
    ClientSyncEvents.SwordSwing:connect(function(p10) -- line: 68
        -- upvalues: p8 (copy), KnitClient (copy), Players (copy), AnimationType (copy), ItemType (copy)
        if p10:isCancelled() or p10.swordType ~= ItemType.KNIGHT_SHIELD then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        if p8.charactersInShield[Character] == nil then
            p10:setCancelled(true)

            return nil
        end

        local v3 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.KNIGHT_SHIELD_FP_BASH, {
            looped = false
        })

        if v3 ~= nil then
            v3.Stopped:Connect(function() -- line: 88
                -- upvalues: v3 (copy)
                v3:Destroy()
            end)
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p11) -- line: 93
        -- upvalues: p8 (copy), AbilityId (copy)
        if p11:isCancelled() then
            return nil
        end

        if p11.ability == AbilityId.ENTER_KNIGHT_SHIELD_DEFENSIVE_STANCE then
            p8:raiseShield(p11.userCharacter)
        elseif p11.ability == AbilityId.EXIT_KNIGHT_SHIELD_DEFENSIVE_STANCE then
            p8:lowerShield(p11.userCharacter)
        end
    end)
    ClientSyncEvents.ItemDurabilityBroken:connect(function(p12) -- line: 103
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.KNIGHT_SHIELD_BROKEN, {
            volumeMultiplier = 0.6,
            position = p12.lastPosition
        })
    end)
    ClientSyncEvents.ItemDurabilityChanged:connect(function(p13) -- line: 109
        -- upvalues: p8 (copy), AudioManager (copy), Players (copy), GameSound (copy)
        if p13.itemHolder ~= Players.LocalPlayer then
            return nil
        end

        local Handle = p13.itemInstance:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle.Position
        end

        if not Handle then
            return nil
        end

        if p8.shieldLastThresholdMap[p13.itemInstance] == nil then
            p8.shieldLastThresholdMap[p13.itemInstance] = 0
        end

        if p13.newDurability < 70 and p8.shieldLastThresholdMap[p13.itemInstance] == 0 then
            p8.shieldLastThresholdMap[p13.itemInstance] = 1
            AudioManager:playAudio(GameSound.KNIGHT_SHIELD_DAMAGED_1, {
                volumeMultiplier = 0.6,
                position = Handle
            })
            p8:changeShieldLevel(p13.itemInstance, 1)
        elseif p13.newDurability < 30 and p8.shieldLastThresholdMap[p13.itemInstance] == 1 then
            p8.shieldLastThresholdMap[p13.itemInstance] = 2
            AudioManager:playAudio(GameSound.KNIGHT_SHIELD_DAMAGED_2, {
                volumeMultiplier = 0.6,
                position = Handle
            })
            p8:changeShieldLevel(p13.itemInstance, 2)
        end
    end)
end

function self.raiseShield(p14, p15) -- line: 163
    -- upvalues: KnitClient (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    if p14.shieldRaisedMaidMap[p15] == nil then
        local v4 = Maid.new()

        p14.shieldRaisedMaidMap[p15] = v4
    end

    p14.charactersInShield[p15] = true

    if Players.LocalPlayer.Character == p15 then
        local v5 = KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
            moveSpeedMultiplier = 0.6
        })
        local v6 = p14.shieldRaisedMaidMap[p15]

        if v6 ~= nil then
            v6:GiveTask(v5)
        end
    end

    local v7 = p14.shieldRaisedMaidMap[p15]

    if v7 ~= nil then
        v7:GiveTask(function() -- line: 190
            -- upvalues: p14 (copy), p15 (copy)
            if p15 then
                p14.shieldRaisedMaidMap[p15] = nil
                p14.charactersInShield[p15] = nil
            end
        end)
    end

    local v8 = if p15 == nil then p15 else p15:FindFirstChild("Humanoid")
    local v9 = if v8 == nil then v8 else v8:FindFirstChild("Animator")

    if v8 and v9 then
        local track = v9:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.KNIGHT_SHIELD_RAISE_SHIELD))

        track.Looped = true
        track:Play()

        local v10 = p14.shieldRaisedMaidMap[p15]

        if v10 ~= nil then
            v10:GiveTask(function() -- line: 219
                -- upvalues: track (copy)
                if track ~= nil then
                    track:Stop()
                end

                if track ~= nil then
                    track:Destroy()
                end
            end)
        end

        if p15 ~= Players.LocalPlayer.Character then
            return
        end

        local v11 = KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.KNIGHT_SHIELD_FP_DEFEND, {
            looped = true
        })
        local v12 = p14.shieldRaisedMaidMap[p15]

        if v12 ~= nil then
            v12:GiveTask(function() -- line: 238
                -- upvalues: v11 (copy)
                if v11 ~= nil then
                    v11:Stop()
                end
            end)
        end
    end
end

function self.lowerShield(p16, p17) -- line: 248
    local v13 = p16.shieldRaisedMaidMap[p17]

    if v13 ~= nil then
        v13:DoCleaning()
    end
end

function self.changeShieldLevel(_, p19, p20) -- line: 256
    local Handle = p19:FindFirstChild("Handle")

    if not Handle then
        return nil
    end

    local Level0Body = Handle:FindFirstChild("Level0Body")
    local Level1Body = Handle:FindFirstChild("Level1Body")
    local Level2Body = Handle:FindFirstChild("Level2Body")

    if not (Level0Body and Level1Body and Level2Body) then
        return nil
    end

    Level0Body.Transparency = 1
    Level1Body.Transparency = 1
    Level2Body.Transparency = 1

    local function v14(p21, p22) -- line: 271
        if not p21 then
            return
        end

        p21.Transparency = p22

        local Border = p21:FindFirstChild("Border")

        if Border then
            Border.Transparency = p22
        end
    end

    if p20 == 1 then
        Level1Body.Transparency = 0

        local Border = Level1Body:FindFirstChild("Border")

        if Border then
            Border.Transparency = 0
        end
    elseif p20 == 2 then
        Level2Body.Transparency = 0

        local Border = Level2Body:FindFirstChild("Border")

        if Border then
            Border.Transparency = 0
        end
    else
        Level0Body.Transparency = 0

        local Border = Level0Body:FindFirstChild("Border")

        if Border then
            Border.Transparency = 0
        end
    end
end

KnitClient.CreateController(self.new())

return nil
