-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, UIUtil = out.AudioManager, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService = services.CollectionService, services.Players, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local IceFishingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "winter-event", "ice-fishing-fish").IceFishingUtil
local MinigameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "minigame-meta").MinigameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "IceFishingMinigameController"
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
    p1.Name = "IceFishingMinigameController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: AudioManager (copy), UIUtil (copy), KnitClient (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), TweenService (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), IceFishingUtil (copy), MinigameType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    default.Client:WaitFor("MinigameStarted"):expect():Connect(function(p3) -- line: 41
        -- upvalues: p2 (copy), MinigameType (copy)
        if p3.minigame.type == MinigameType.ICE_FISHING then
            p2:onMinigameStart()
        end
    end)
    default.Client:WaitFor("MinigameEnded"):expect():Connect(function(p4) -- line: 47
        -- upvalues: p2 (copy), MinigameType (copy)
        if p4.minigame.type == MinigameType.ICE_FISHING then
            p2:onMinigameEnded()
        end
    end)
    default.Client:OnEvent("IceFishingFishSpotUpdate", function(p5) -- line: 53
        -- upvalues: TweenService (copy)
        local v3 = TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.In)
        local open = p5.open
        local showEffect

        if open then
            p5.spot.Transparency = 0
            p5.spot.Color = p5.effectColor
            TweenService:Create(p5.spot, v3, {
                Size = Vector3.new(2.863, 11.65, 11.65)
            }):Play()
            showEffect = p5.showEffect
        else
            TweenService:Create(p5.spot, v3, {
                Size = Vector3.new(2.863, 0, 0)
            }):Play()

            local Descendants = p5.spot:GetDescendants()

            local function v4(p6) -- line: 80
                if p6:IsA("ParticleEmitter") then
                    p6.Enabled = false
                end
            end

            for v5, v6 in Descendants do
                local _ = v5 - 1

                if v6:IsA("ParticleEmitter") then
                    v6.Enabled = false
                end
            end

            task.delay(0.5, function() -- line: 88
                -- upvalues: p5 (copy)
                p5.spot.Transparency = 1
            end)
        end

        if (not open or showEffect) and open then
            local Descendants = p5.spot:GetDescendants()

            local function v7(p7) -- line: 65
                -- upvalues: p5 (copy)
                if p7:IsA("ParticleEmitter") then
                    p7.Enabled = true
                    p7.Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, p5.effectColor),
                        ColorSequenceKeypoint.new(1, p5.effectColor)
                    })
                end
            end

            for v8, v9 in Descendants do
                v7(v9, v8 - 1, Descendants)
            end
        end
    end)
    CollectionService:GetInstanceAddedSignal("ice-fishing-spot"):Connect(function(p8) -- line: 94
        -- upvalues: p2 (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), IceFishingUtil (copy), default (copy), GameSound (copy)
        local v10 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "IceFishingPrompt",
            HoldDuration = 0.01,
            RequiresLineOfSight = false,
            MaxActivationDistance = 10,
            ActionText = "Catch Fish",
            ClickablePrompt = false,
            Enabled = true,
            Parent = p8
        })

        v10:AddTag("FishingPrompt")
        v10.Triggered:Connect(function(p9) -- line: 106
            -- upvalues: p8 (copy), p2 (copy), AudioManager (copy), UIUtil (copy), KnitClient (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), IceFishingUtil (copy), default (copy), GameSound (copy)
            p2:disableFishingPrompts()

            local FishType = p8:GetAttribute("FishType")
            local v11 = if FishType then IceFishingUtil.getFishMetadata(FishType) else nil
            local v12 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.FISHING_ROD_PULLING, {
                looped = true
            })
            local FishingMinigameController = KnitClient.Controllers.FishingMinigameController
            local t4 = {
                id = "ice_fishing_fish",
                drops = {}
            }
            local v13 = if v11 == nil then v11 else v11.rarity

            t4.weight = if v13 ~= 0 and v13 == v13 and v13 then v11.rarity / 100 else 1

            if v11 ~= nil then
                v11 = v11.fishModel
            end

            t4.fishModel = if v11 == nil then "fish_iron" else v11
            FishingMinigameController:startMinigame(t4, function(p10) -- line: 139
                -- upvalues: p9 (copy), v12 (copy), p8 (copy), p2 (copy), AudioManager (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy), GameSound (copy)
                if v12 ~= nil then
                    v12:Stop()
                end

                GameAnimationUtil:playAnimation(Players.LocalPlayer, if p10.win then AnimationType.FISHING_ROD_CATCH_SUCCESS else AnimationType.FISHING_ROD_CATCH_FAIL, {
                    looped = false
                })

                if p10.win then
                    local FISHERMAN_GAME_FISH_MOVE = GameSound.FISHERMAN_GAME_FISH_MOVE
                    local Character

                    if Players.LocalPlayer.Character ~= p9.Character then
                        Character = p9.Character

                        if Character ~= nil then
                            Character = Character:GetPivot().Position
                        end
                    end

                    local t5 = {
                        position = Character
                    }

                    t5.volumeMultiplier = 5
                    AudioManager:playAudio(FISHERMAN_GAME_FISH_MOVE, t5)
                    default.Client:Get("IceFishingFishCaught"):SendToServer({
                        player = p9,
                        spot = p8
                    })
                end

                p2:enableFishingPrompts()
            end, {
                interactionRangeLimit = 15,
                customUI = {
                    size = UDim2.fromScale(0.3, 0.3),
                    position = UIUtil:getActionBarPosition(),
                    anchorPoint = Vector2.new(0.5, 1)
                }
            })
        end)
        v10.Triggered:Connect(function(p11) -- line: 181
            -- upvalues: AudioManager (copy), Players (copy), GameSound (copy)
            local FISHING_ROD_CAST = GameSound.FISHING_ROD_CAST
            local Character

            if Players.LocalPlayer.Character ~= p11.Character then
                Character = p11.Character

                if Character ~= nil then
                    Character = Character:GetPivot().Position
                end
            end

            local t6 = {
                position = Character
            }

            t6.volumeMultiplier = 1.75

            local v15 = AudioManager:playAudio(FISHING_ROD_CAST, t6):getAudioPlayer()

            if v15 ~= nil then
                v15.Ended:Once(function() -- line: 201
                    -- upvalues: p11 (copy), AudioManager (copy), Players (copy), GameSound (copy)
                    local FISHING_ROD_SPLASH = GameSound.FISHING_ROD_SPLASH
                    local Character

                    if Players.LocalPlayer.Character ~= p11.Character then
                        Character = p11.Character

                        if Character ~= nil then
                            Character = Character:GetPivot().Position
                        end
                    end

                    local t7 = {
                        position = Character
                    }

                    t7.volumeMultiplier = 2
                    AudioManager:playAudio(FISHING_ROD_SPLASH, t7)
                end)
            end
        end)
    end)
    CollectionService:GetInstanceRemovedSignal("ice-fishing-spot"):Connect(function(p12) -- line: 224
        local Descendants = p12:GetDescendants()

        local function v16(p13) -- line: 226
            if p13:IsA("ProximityPrompt") then
                p13:Destroy()
            end
        end

        for v17, v18 in Descendants do
            local _ = v17 - 1

            if v18:IsA("ProximityPrompt") then
                v18:Destroy()
            end
        end
    end)
end

function self.disableFishingPrompts(_) -- line: 236
    -- upvalues: CollectionService (copy)
    local FishingPrompt = CollectionService:GetTagged("FishingPrompt")

    local function v19(p15) -- line: 238
        if p15:IsA("ProximityPrompt") then
            p15.Enabled = false
        end
    end

    for v20, v21 in FishingPrompt do
        local _ = v20 - 1

        if v21:IsA("ProximityPrompt") then
            v21.Enabled = false
        end
    end
end

function self.enableFishingPrompts(_) -- line: 247
    -- upvalues: CollectionService (copy)
    local FishingPrompt = CollectionService:GetTagged("FishingPrompt")

    local function v22(p17) -- line: 249
        if p17:IsA("ProximityPrompt") then
            p17.Enabled = true
        end
    end

    for v23, v24 in FishingPrompt do
        local _ = v23 - 1

        if v24:IsA("ProximityPrompt") then
            v24.Enabled = true
        end
    end
end

function self.onMinigameStart(_) -- line: 258
end

function self.onMinigameEnded(_) -- line: 260
end

KnitClient.CreateController(self.new())

return nil
