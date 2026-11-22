-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local isDagger = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "weapons", "dagger-util").isDagger
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "DaggerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 31
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DaggerController"
    p1.isHolding = false
end

function self.isRelevantItem(_, p3) -- line: 36
    -- upvalues: isDagger (copy)
    return isDagger(p3.itemType)
end

function self.onEnable(p4, _, _) -- line: 39
    -- upvalues: Flamework (copy), Players (copy), AbilityId (copy)
    p4.isHolding = true

    local DaggerCoolDown = Players.LocalPlayer:GetAttribute("DaggerCoolDown")

    if DaggerCoolDown == 0 or DaggerCoolDown ~= DaggerCoolDown or DaggerCoolDown == "" or not DaggerCoolDown then
        p4:enableInticator()
    end

    p4:setupDestroyableYield(function() -- line: 45
        -- upvalues: Flamework (copy), AbilityId (copy)
        return Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.DAGGER_DASH, nil):expect()
    end)
end

function self.onDisable(p7) -- line: 49
    p7.isHolding = false
    p7:disableIndicator()
end

function self.KnitStart(p8) -- line: 53
    -- upvalues: KnitClient (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), AnimationType (copy), BLOCK_SIZE (copy), EntityUtil (copy), isDagger (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:runPreload({
        animations = {
            AnimationType.DAGGER_SWING_1,
            AnimationType.DAGGER_SWING_2,
            AnimationType.DAGGER_SWING_FP,
            AnimationType.DAGGER_SWING_2_FP
        },
        sounds = {
            GameSound.DAGGER_SWING_1,
            GameSound.DAGGER_SWING_2,
            GameSound.DAGGER_SWING_3,
            GameSound.DAGGER_SWING_4,
            GameSound.DAGGER_READY
        }
    })
    Players.LocalPlayer:GetAttributeChangedSignal("DaggerCoolDown"):Connect(function() -- line: 59
        -- upvalues: p8 (copy), Players (copy)
        local DaggerCoolDown = Players.LocalPlayer:GetAttribute("DaggerCoolDown")

        if DaggerCoolDown == 0 then
            DaggerCoolDown = false
        elseif DaggerCoolDown ~= DaggerCoolDown or DaggerCoolDown == "" then
            DaggerCoolDown = false
        end

        if not DaggerCoolDown and p8.isHolding then
            p8:enableInticator()
        else
            local DaggerCoolDown = Players.LocalPlayer:GetAttribute("DaggerCoolDown")

            if DaggerCoolDown ~= 0 and DaggerCoolDown == DaggerCoolDown and DaggerCoolDown ~= "" and DaggerCoolDown then
                p8:disableIndicator()
            end
        end
    end)
    ClientSyncEvents.BeforeSwordSwing:connect(function(p9) -- line: 74
        -- upvalues: Players (copy), BLOCK_SIZE (copy), EntityUtil (copy), isDagger (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not isDagger(p9.swordType) then
            return nil
        end

        local DaggerCoolDown = Players.LocalPlayer:GetAttribute("DaggerCoolDown")

        if DaggerCoolDown ~= 0 and DaggerCoolDown == DaggerCoolDown and DaggerCoolDown ~= "" and DaggerCoolDown then
            return nil
        end

        local v3 = EntityUtil:getLocalPlayerEntity()

        if not v3 or StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.GROUNDED) then
            return nil
        end

        local weaponMetaClone

        if not v3 or StatusEffectUtil:isActive(v3:getInstance(), StatusEffectType.FROSTED) then
            return nil
        else
            weaponMetaClone = p9.weaponMetaClone

            if weaponMetaClone ~= nil then
                weaponMetaClone = weaponMetaClone.sword

                if weaponMetaClone ~= nil then
                    weaponMetaClone = weaponMetaClone.attackRange
                end
            end
        end

        if weaponMetaClone ~= 0 and weaponMetaClone == weaponMetaClone and weaponMetaClone then
            p9.weaponMetaClone.sword.attackRange = 6.5 * BLOCK_SIZE
        end
    end)
end

function self.enableInticator(_) -- line: 113
    -- upvalues: AudioManager (copy), Players (copy), EntityUtil (copy), isDagger (copy), GameSound (copy)
    local v5 = EntityUtil:getEntity(Players.LocalPlayer)

    if v5 ~= nil then
        v5 = v5:getHandItemInstanceFromCharacter()
    end

    if v5 and isDagger(v5.Name) then
        local Handle = v5:FindFirstChild("Handle")

        if Handle ~= nil then
            Handle = Handle:FindFirstChild("Pulse")
        end

        if Handle then
            Handle:Emit(1)
            AudioManager:playAudio(GameSound.DAGGER_READY)
        end
    end
end

function self.disableIndicator(_) -- line: 132
end

KnitClient.CreateController(self.new())

return nil
