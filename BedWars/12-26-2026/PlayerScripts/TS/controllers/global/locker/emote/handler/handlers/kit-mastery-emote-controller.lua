-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local OutElastic = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").OutElastic
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local KitContractEmoteDefinitions = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-emote-definitions").KitContractEmoteDefinitions
local KitContractUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "kit-contract", "kit-contract-utils").KitContractUtils
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local getPrimaryActiveKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").getPrimaryActiveKit
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "KitMasteryEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "KitMasteryEmoteController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: KnitClient (copy), KnitClient2 (copy), OutElastic (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), KitContractEmoteDefinitions (copy), KitContractUtils (copy), EmoteType (copy), default (copy), GameSound (copy), getPrimaryActiveKit (copy), ModelUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local KIT_MASTERY_EMOTE = EmoteType.KIT_MASTERY_EMOTE
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 46
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 52
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 56
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, p7, p8) -- line: 59
        -- upvalues: KnitClient2 (copy), OutElastic (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KitContractEmoteDefinitions (copy), KitContractUtils (copy), default (copy), GameSound (copy), getPrimaryActiveKit (copy), ModelUtil (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5)

        if not PlayerByUserId then
            return nil
        end

        local v5 = getPrimaryActiveKit(PlayerByUserId)

        if not (KitContractUtils.isKitContractAvailable(v5) and KitContractUtils.isKitContractEmoteAvailable(v5)) then
            return nil
        end

        local t7 = {
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteBronze,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteSilver,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteGold,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmotePlatinum,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteDiamond,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteEmerald,
            ReplicatedStorage.Assets.Effects.KitMasteryEmotes.KitMasteryEmoteNightmare
        }
        local t8 = {
            GameSound.KIT_MASTERY_EMOTE_BRONZE,
            GameSound.KIT_MASTERY_EMOTE_SILVER,
            GameSound.KIT_MASTERY_EMOTE_GOLD,
            GameSound.KIT_MASTERY_EMOTE_PLATINUM,
            GameSound.KIT_MASTERY_EMOTE_DIAMOND,
            GameSound.KIT_MASTERY_EMOTE_EMERALD,
            GameSound.KIT_MASTERY_EMOTE_NIGHTMARE
        }

        default.Client:GetNamespace("KitStat"):Get("GetActiveKitStats"):CallServerAsync(PlayerByUserId):andThen(function(p9) -- line: 70
            -- upvalues: p4 (copy), p5 (copy), p6 (copy), p7 (copy), p8 (copy), PlayerByUserId (copy), v5 (copy), t7 (copy), t8 (copy), KnitClient2 (copy), OutElastic (copy), Workspace (copy), KitContractEmoteDefinitions (copy), KitContractUtils (copy), ModelUtil (copy)
            if KnitClient2.Controllers.EmoteController:getPlayingEmote(PlayerByUserId) ~= p7 or p9 == nil then
                return nil
            end

            local v6 = KitContractUtils.getKitMasteryTierData(v5, p9)

            if (if v6 == nil then v6 else v6.selectedKitMasteryTier) == nil then
                return nil
            end

            if v6 ~= nil then
                v6 = v6.selectedKitMasteryTier
            end

            local v7 = v6 - 1
            local v8 = t7[v7 + 1]

            if not v8 then
                return nil
            end

            local clone = v8:Clone()

            p8:GiveTask(function() -- line: 97
                -- upvalues: clone (copy)
                if clone ~= nil then
                    clone:Destroy()
                end
            end)

            local Descendants = clone:GetDescendants()

            local function v9(p10) -- line: 104
                -- upvalues: v5 (copy), KitContractEmoteDefinitions (copy)
                if p10:IsA("BasePart") then
                    p10.CanCollide = false
                    p10.CanQuery = false
                    p10.CanTouch = false
                end

                if p10:IsA("ParticleEmitter") then
                    p10.Enabled = true
                end

                if p10:IsA("ImageLabel") then
                    local v10 = KitContractEmoteDefinitions[v5]

                    if v10 ~= nil then
                        p10.Position += v10.imageLabelOffset
                        p10.Image = v10.imageId
                    end
                end
            end

            for v11, v12 in Descendants do
                v9(v12, v11 - 1, Descendants)
            end

            local PrimaryPart = clone.PrimaryPart
            local PrimaryPart2 = p6.PrimaryPart

            if PrimaryPart == nil or PrimaryPart2 == nil then
                return nil
            end

            local v14 = p4:playAudio(t8[v7 + 1], p5, {
                rollOffMaxDistance = 180,
                looped = false,
                volumeMultiplier = 0.8,
                position = PrimaryPart2.Position
            })

            p8:GiveTask(function() -- line: 138
                -- upvalues: v14 (copy)
                if v14 ~= nil then
                    v14:Destroy()
                end
            end)
            clone.Parent = Workspace
            PrimaryPart.Anchored = true

            local v15 = PrimaryPart2.Position + Vector3.new(0, 5, 0)
            local v16 = PrimaryPart2:GetPivot().LookVector * 5

            PrimaryPart:PivotTo(CFrame.new(v15, v15 + v16))
            ModelUtil.tweenModelSize(clone, 1.2, OutElastic, 2)
            task.delay(5, function() -- line: 155
                -- upvalues: p8 (copy)
                p8:DoCleaning()
            end)
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 160
    end

    EmoteHandlerController:registerHandler(KIT_MASTERY_EMOTE, self)
end

KnitClient.CreateController(self.new())

return nil
