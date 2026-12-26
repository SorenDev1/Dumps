-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Reflect = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Reflect
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Controller = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Controller
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local HotdogBatBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "hotdog-bat-balance").HotdogBatBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "HotdogBatController"
    end
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 26
end

function self.onStart(p2) -- line: 28
    -- upvalues: AudioManager (copy), KnitClient (copy), ClientSyncEvents (copy), AnimationType (copy), HotdogBatBalance (copy), ItemType (copy), GameSound (copy)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HOTDOG_BAT, {
        sounds = {
            GameSound.HOTDOG_BAT_HIT_1,
            GameSound.HOTDOG_BAT_HIT_2,
            GameSound.HOTDOG_BAT_HIT_3,
            GameSound.FRYING_PAN_CHARGE
        },
        animations = {
            AnimationType.INFERNO_SWORD_SPIN,
            AnimationType.FP_INFERNO_SWORD_SPIN,
            AnimationType.INFERNO_SWORD_CHARGE,
            AnimationType.FP_INFERNO_SWORD_CHARGE
        }
    })
    ClientSyncEvents.SwordChargedSwing:connect(function(p3) -- line: 33
        -- upvalues: p2 (copy), AudioManager (copy), HotdogBatBalance (copy), ItemType (copy), GameSound (copy)
        if p3.weapon.Name ~= ItemType.HOTDOG_BAT then
            return nil
        end

        local v3 = not p2:hasTargets()

        if not v3 then
            local chargedAttack = p3.chargedAttack

            if chargedAttack ~= nil then
                chargedAttack = chargedAttack.chargeTime
            end

            if chargedAttack == nil then
                chargedAttack = 0
            end

            v3 = chargedAttack < HotdogBatBalance.MIN_CHARGE_TIME
        end

        if v3 then
            return nil
        end

        local chargedAttack = p3.chargedAttack

        if chargedAttack ~= nil then
            chargedAttack = chargedAttack.chargeTime
        end

        if chargedAttack == nil then
            chargedAttack = 0
        end

        local v4 = chargedAttack / HotdogBatBalance.MAX_CHARGE_TIME
        local HOTDOG_BAT_HIT_1 = GameSound.HOTDOG_BAT_HIT_1

        if v4 > 0.9 then
            HOTDOG_BAT_HIT_1 = GameSound.HOTDOG_BAT_HIT_3
        elseif v4 > 0.4 then
            HOTDOG_BAT_HIT_1 = GameSound.HOTDOG_BAT_HIT_2
        end

        AudioManager:playAudio(HOTDOG_BAT_HIT_1)
    end)
end

function self.hasTargets(_) -- line: 70
    -- upvalues: HotdogBatBalance (copy), EntityUtil (copy), GameWorldUtil (copy)
    local v5 = EntityUtil:getLocalPlayerEntity()

    if not v5 then
        return false
    end

    local Position = v5:getInstance():GetPivot().Position
    local v6 = GameWorldUtil.getEntitiesWithinRadius(Position, HotdogBatBalance.ATTACK_RANGE)
    local t4 = {}
    local n1 = 0

    for v7, v8 in v6 do
        local _ = v7 - 1

        if (v8:getInstance() ~= (if v5 == nil then v5 else v5:getInstance()) and v5:canAttack(v8)) == true then
            n1 += 1
            t4[n1] = v8
        end
    end

    return #t4 ~= 0
end

Reflect.defineMetadata(self, "identifier", "client/controllers/game/items/hotdog-bat/hotdog-bat-controller@HotdogBatController")
Reflect.defineMetadata(self, "flamework:implements", { "$:flamework@OnStart" })
Reflect.decorate(self, "$:flamework@Controller", Controller, { {} })

return {
    default = self
}
