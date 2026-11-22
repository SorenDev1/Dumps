-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ChargeState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "charge-state").ChargeState
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "FryingPanController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "FryingPanController"
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: AudioManager (copy), KnitClient (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.FRYING_PAN, {
        animations = { AnimationType.PAN_CHARGE },
        sounds = {
            GameSound.FRYING_PAN_CHARGE,
            GameSound.FRYING_PAN_HIT
        }
    })

    local track

    ClientSyncEvents.SwordCharge:connect(function(p3) -- line: 42
        -- upvalues: p2 (copy), track (ref), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), ChargeState (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), GameSound (copy)
        EntityUtil:getEntity(Players.LocalPlayer)

        if p3.itemType ~= ItemType.FRYING_PAN then
            return nil
        end

        if p3.chargeState == ChargeState.Charging then
            local Character = Players.LocalPlayer.Character

            if Character ~= nil then
                Character = Character:FindFirstChild("Humanoid")

                if Character ~= nil then
                    Character = Character:FindFirstChild("Animator")
                end
            end

            if not Character then
                return nil
            end

            local v3 = getItemMeta(p3.itemType)
            local sword = v3.sword

            if sword ~= nil then
                sword = sword.chargedAttack
            end

            if not sword then
                return nil
            end

            track = Character:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PAN_CHARGE))

            local v4 = track.Length / v3.sword.chargedAttack.maxChargeTimeSec

            track:Play()
            track:AdjustSpeed(v4)
            track:GetMarkerReachedSignal("end"):Connect(function() -- line: 71
                -- upvalues: track (ref)
                local track2 = track

                if track2 ~= nil then
                    track2:AdjustSpeed(0)
                end
            end)
            p2.animationMaid:GiveTask(function() -- line: 77
                -- upvalues: track (ref)
                local track2 = track

                if track2 ~= nil then
                    track2:Stop()
                end

                local track3 = track

                if track3 ~= nil then
                    track3:Destroy()
                end
            end)

            local v5 = AudioManager:playAudio(GameSound.FRYING_PAN_CHARGE)

            if v5 then
                p2.animationMaid:GiveTask(function() -- line: 89
                    -- upvalues: v5 (copy)
                    v5:Stop()
                end)
            end
        elseif p3.chargeState == ChargeState.Charged then
        end

        if p3.chargeState == ChargeState.Idle then
            p2.animationMaid:DoCleaning()
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
