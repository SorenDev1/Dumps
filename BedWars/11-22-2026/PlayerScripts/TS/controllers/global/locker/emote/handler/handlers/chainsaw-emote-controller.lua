-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContentProvider, Players, ReplicatedStorage, RunService = services.ContentProvider, services.Players, services.ReplicatedStorage, services.RunService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "ChainsawEmoteController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 37
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "ChainsawEmoteController"
end

function self.KnitStart(p2) -- line: 41
    -- upvalues: KnitClient (copy), make (copy), ContentProvider (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), InventoryUtil (copy), ItemUtil (copy), EmoteType (copy), GameSound (copy), EffectUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local CHAINSAW = EmoteType.CHAINSAW
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 49
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 55
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 59
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 62
        -- upvalues: KnitClient (copy), make (copy), ContentProvider (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), InventoryUtil (copy), ItemUtil (copy), GameSound (copy), EffectUtil (copy)
        local Animator = p6.Humanoid:FindFirstChildWhichIsA("Animator")

        if Animator then
            local EasyChainsaw = ReplicatedStorage.Assets.ScriptModels.EasyChainsaw

            if if EasyChainsaw == nil then EasyChainsaw else EasyChainsaw:IsA("Model") then
                task.spawn(function() -- line: 75
                    -- upvalues: EasyChainsaw (copy), ContentProvider (copy)
                    return ContentProvider:PreloadAsync({ EasyChainsaw })
                end)

                local clone = EasyChainsaw:Clone()
                local Handle = clone:FindFirstChild("Handle")

                if if Handle == nil then Handle else Handle:IsA("BasePart") then
                    local v5 = CFrame.new(-0.053985596, -0.30695486, -0.3999939)
                    local v6 = CFrame.new(-0.4074215, 1.9309604, 0.975816, -0.09734717, -0.709216, 0.69823724, -0.0713407, 0.7047378, 0.7058726, -0.9926903, 0.018902015, -0.119200185)

                    clone:PivotTo(p6.RightHand.CFrame * v5 * v6)

                    local t7 = {}

                    for v7, descendant in (clone:GetDescendants()) do
                        local _ = v7 - 1

                        if descendant:IsA("BasePart") then
                            descendant.Anchored = false
                            descendant.CanCollide = false
                            descendant.CanQuery = false
                            descendant.CanTouch = false
                            descendant.Massless = true

                            local v8 = descendant.Name == "teeth_1" or descendant.Name == "teeth_2"

                            if descendant.Transparency < 1 then
                                t7[descendant] = if v8 then 0 else descendant.Transparency
                                descendant.Transparency = 1
                            elseif v8 then
                                t7[descendant] = 0
                                descendant.Transparency = 1
                            end
                        end
                    end

                    clone.Parent = p6
                    p4:setupInstance(clone)

                    local MainBase = clone:FindFirstChild("MainBase")

                    if not (if MainBase == nil then MainBase else MainBase:IsA("BasePart")) then
                        MainBase = Handle
                    end

                    local v11 = make("Attachment", {
                        Name = "ChainsawSmoke",
                        Parent = MainBase,
                        Position = Vector3.new(0, MainBase.Size.Y / 2, 0)
                    })
                    local clone2 = ReplicatedStorage.Assets.Effects.CloakSmokePuff:Clone()

                    clone2.Enabled = false
                    clone2.Parent = v11

                    local PlayerByUserId = Players:GetPlayerByUserId(p5)
                    local v12

                    if PlayerByUserId then
                        v12 = EntityUtil:getEntity(PlayerByUserId)

                        if v12 ~= nil then
                            v12 = v12:hideHandItem()
                        end
                    end

                    if PlayerByUserId == Players.LocalPlayer then
                        KnitClient.Controllers.ViewmodelController:setHeldItem(nil)
                    end

                    local v13 = make("Motor6D", {
                        Name = "Handle",
                        Enabled = true,
                        Parent = p6.RightHand,
                        C0 = v5,
                        C1 = CFrame.new(),
                        Transform = v6,
                        Part0 = p6.RightHand,
                        Part1 = Handle
                    })

                    p8:GiveTask(function() -- line: 154
                        -- upvalues: p6 (copy), clone (copy), PlayerByUserId (copy), v12 (ref), v13 (copy), KnitClient (copy), Players (copy), InventoryUtil (copy), ItemUtil (copy)
                        v13:Destroy()
                        clone:Destroy()

                        if v12 ~= nil then
                            v12:DoCleaning()
                        end

                        if PlayerByUserId ~= Players.LocalPlayer or PlayerByUserId.Character ~= p6 then
                            return nil
                        end

                        local v14 = InventoryUtil.getHandItem(PlayerByUserId)

                        if v14 ~= nil then
                            v14 = v14.itemType
                        end

                        if v14 then
                            KnitClient.Controllers.ViewmodelController:setHeldItem(ItemUtil.createItemInstance(v14))
                        end
                    end)

                    local v15 = GameAnimationUtil:getAssetId(AnimationType.CHAINSAW_EMOTE)
                    local v16, v17, TimePosition

                    local function v18(p9) -- line: 177
                        -- upvalues: p4 (copy), p5 (copy), p6 (copy), p8 (copy), clone2 (copy), v15 (copy), v16 (ref), v17 (ref), TimePosition (ref), GameSound (copy), EffectUtil (copy)
                        local v19 = v17

                        if not v19 then
                            local Animation = p9.Animation

                            if Animation ~= nil then
                                Animation = Animation.AnimationId
                            end

                            v19 = Animation ~= v15
                        end

                        if v19 then
                            return nil
                        end

                        v17 = p9
                        v16 = p4:playAudio(GameSound.CHAINSAW_EMOTE_SOUND, p5, {
                            looped = false,
                            parent = p6.PrimaryPart
                        })

                        local v20 = v16

                        v20:setProperty("TimePosition", p9.TimePosition + 0.1)
                        p8:GiveTask(function() -- line: 195
                            -- upvalues: v16 (ref)
                            local v21 = v16

                            if v21 ~= nil then
                                v21 = v21:Destroy()
                            end

                            return v21
                        end)
                        p8:GiveTask(p9:GetMarkerReachedSignal("start"):Connect(function() -- line: 202
                            -- upvalues: p9 (copy), clone2 (copy), TimePosition (ref), EffectUtil (copy)
                            if TimePosition ~= nil then
                                return nil
                            end

                            TimePosition = p9.TimePosition
                            EffectUtil:playEffects({
                                clone2
                            }, nil, {
                                particleMultiplier = 0.5,
                                sizeMultiplier = 0.3
                            })
                        end))
                        p8:GiveTask(p9.Stopped:Connect(function() -- line: 212
                            -- upvalues: p8 (copy)
                            return p8:DoCleaning()
                        end))
                    end

                    p8:GiveTask(Animator.AnimationPlayed:Connect(v18))

                    local PlayingAnimationTracks = Animator:GetPlayingAnimationTracks()

                    for v22, v23 in PlayingAnimationTracks do
                        v18(v23, v22 - 1, PlayingAnimationTracks)
                    end

                    p8:GiveTask(RunService.RenderStepped:Connect(function() -- line: 221
                        -- upvalues: t7 (copy), v16 (ref), v17 (ref), TimePosition (ref)
                        local v24

                        if not v17 or v17.Length <= 0 then
                            return nil
                        else
                            v24 = v16

                            if v24 ~= nil then
                                v24 = v24:getAudioPlayer()
                            end
                        end

                        if if v24 == nil then v24 else v24.IsReady then
                            local v26 = v17.TimePosition + 0.1

                            if v24.TimeLength <= v26 then
                                local v27 = v16

                                if v27 ~= nil then
                                    v27:Destroy()
                                end

                                v16 = nil
                            elseif math.abs(v24.TimePosition - v26) > 0.05 then
                                local v29 = v16

                                if v29 ~= nil then
                                    v29:setProperty("TimePosition", v26)
                                end
                            end
                        end

                        local v32 = math.clamp(math.min(v17.TimePosition, v17.Length - v17.TimePosition) / 0.15, 0, 1)
                        local v34 = if math.floor((if TimePosition == nil then 0 else v17.TimePosition - TimePosition) / 0.05) % 2 == 0 then "teeth_2" else "teeth_1"

                        for v35, v36 in t7 do
                            if v35.Name == v34 then
                                v35.Transparency = 1
                            else
                                v35.Transparency = 1 - (1 - v36) * v32
                            end
                        end
                    end))

                    return
                end

                clone:Destroy()
            end
        end

        return nil
    end

    function self.onDisable(_, _, _, _) -- line: 262
    end

    EmoteHandlerController:registerHandler(CHAINSAW, self, true)
end

KnitClient.CreateController(self.new())

return nil
