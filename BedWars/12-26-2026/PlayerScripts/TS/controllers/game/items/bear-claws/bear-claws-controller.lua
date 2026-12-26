-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BEAR_CLAWS_FLURRY = AnimationType.BEAR_CLAWS_FLURRY
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "BearClawsController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy), ChargeState (copy), ItemType (copy)
    KnitController.constructor(p1)
    p1.Name = "BearClawsController"
    p1.bearClawsType = ItemType.BEAR_CLAWS
    p1.chargeState = ChargeState.Idle
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: ClientSyncEvents (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.SwordCharge:connect(function(p3) -- line: 41
        -- upvalues: p2 (copy)
        if p3.itemType == p2.bearClawsType then
            if p2:isCharging(p3.chargeState) then
                p2:handleCharging()
            elseif p2:isCharged(p3.chargeState) then
                p2:handleChargedSwipe()
            end
        end

        p2.chargeState = p3.chargeState
    end)
end

function self.isCharging(_, p5) -- line: 53
    -- upvalues: ChargeState (copy)
    return p5 == ChargeState.Charging
end

function self.isCharged(p6, p7) -- line: 56
    -- upvalues: ChargeState (copy)
    if p6.chargeState == ChargeState.Charged then
        return p7 == ChargeState.Idle
    end

    return false
end

function self.handleCharging(_) -- line: 59
end

function self.handleChargedSwipe(p9) -- line: 61
    p9:playFlurryAnimation()
    p9:playFlurrySound()
end

function self.playFlurryAnimation(_) -- line: 65
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy), BEAR_CLAWS_FLURRY (copy)
    AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(BEAR_CLAWS_FLURRY))
    KnitClient.Controllers.ViewmodelController:playAnimation(BEAR_CLAWS_FLURRY)
end

function self.playFlurrySound(_) -- line: 69
    -- upvalues: AudioManager (copy), GameSound (copy)
    task.delay(0.33, function() -- line: 70
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.BEAR_CLAWS_FLURRY)
    end)
end

KnitClient.CreateController(self.new())

return nil
