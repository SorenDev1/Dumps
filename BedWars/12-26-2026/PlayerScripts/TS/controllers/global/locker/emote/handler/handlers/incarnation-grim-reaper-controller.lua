-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, TweenService, Workspace = services.Players, services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent, "emote-handler").EmoteHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "IncarnationGrimReaperController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 32
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 36
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "IncarnationGrimReaperController"
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: BedWarsAudioBuses (copy), default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), EmoteType (copy), GameSound (copy), PlaceUtil (copy), EmoteHandler (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.HEAVENLY_SWORD, {
        animations = {
            AnimationType.HEAVENLY_SWORD_CHARGE,
            AnimationType.HEAVENLY_SWORD_SWING
        }
    })

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local INCARNATION_GRIM_REAPER = EmoteType.INCARNATION_GRIM_REAPER
    local self = setmetatable({}, {
        __tostring = function() -- __tostring | line: 51
            return "Anonymous"
        end,
        __index = EmoteHandler
    })

    self.__index = self

    function self.new(...) -- line: 57
        -- upvalues: self (copy)
        local self2 = setmetatable({}, self)

        return self2:constructor(...) or self2
    end

    function self.constructor(p3, ...) -- line: 61
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3, ...)
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 64
        -- upvalues: Players (copy), PlaceUtil (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p5)

        if PlaceUtil.isLobbyServer() then
            p4:lobbyEmote(PlayerByUserId, p5, p6, p8)
        else
            if not PlayerByUserId then
                return nil
            end

            p4:gameEmote(PlayerByUserId, p6, p8)
        end
    end

    function self.lobbyEmote(p9, p10, p11, p12, p13) -- line: 75
        -- upvalues: default (copy), AnimationUtil (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local clone = ReplicatedStorage.Assets.Effects.GrimReaperIncarnation:Clone()

        clone.PrimaryPart.Anchored = true
        clone.Parent = Workspace
        p13:GiveTask(clone)
        p9:setupInstance(clone)

        local PrimaryPart = p12.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if PrimaryPart then
            p9:playAudio(GameSound.KEEPER_SUMMON, p11, {
                rollOffMaxDistance = 220,
                position = PrimaryPart.Position
            })
            clone:PivotTo(PrimaryPart + Vector3.new(0, 7, 0))

            local v5
            local v6 = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_CHARGE))
            local v7 = v6

            if v6 then
                p13:GiveTask(v6)
                v6:GetMarkerReachedSignal("end"):Connect(function() -- line: 101
                    -- upvalues: v7 (ref)
                    local v8 = v7

                    if v8 ~= nil then
                        v8:AdjustSpeed(0)
                    end
                end)
            end

            local v9 = v7

            if v9 ~= nil then
                v9:AdjustSpeed(0.4)
            end

            if p11 == Players.LocalPlayer.UserId or p9:isPreview(p11) then
                local v10 = AnimationUtil:playAnimation(p12, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_CHARGE))

                v5 = v10

                if v10 ~= nil then
                    v10:AdjustSpeed(0.4)
                end

                if v10 then
                    v10:GetMarkerReachedSignal("end"):Connect(function() -- line: 119
                        -- upvalues: v5 (ref)
                        local v11 = v5

                        if v11 ~= nil then
                            v11:AdjustSpeed(0)
                        end
                    end)
                    p13:GiveTask(v5)
                end
            end

            local v13 = clone:WaitForChild("3DClothing", 3)

            if v13 then
                local Children = v13:GetChildren()

                local function v14(p14) -- line: 134
                    -- upvalues: TweenService (copy)
                    if not p14:IsA("MeshPart") then
                        return
                    end

                    TweenService:Create(p14, TweenInfo.new(2.5, Enum.EasingStyle.Linear), {
                        Transparency = 0
                    }):Play()

                    local Descendants = p14:GetDescendants()

                    local function v15(p15) -- line: 141
                        if p15:IsA("ParticleEmitter") then
                            p15.Enabled = true
                        end
                    end

                    for v16, v17 in Descendants do
                        local _ = v16 - 1

                        if v17:IsA("ParticleEmitter") then
                            v17.Enabled = true
                        end
                    end
                end

                for v18, v19 in Children do
                    v14(v19, v18 - 1, Children)
                end

                local ReaperScythe = clone:FindFirstChild("ReaperScythe")

                p13:GiveTask(task.delay(2.5, function() -- line: 155
                    -- upvalues: p9 (copy), p10 (copy), p11 (copy), p12 (copy), p13 (copy), clone (copy), v5 (ref), v7 (ref), ReaperScythe (copy), AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
                    if p10 == Players.LocalPlayer or p9:isPreview(p11) then
                        local v20 = v5

                        if v20 ~= nil then
                            v20:Stop()
                        end

                        local v21 = v5

                        if v21 ~= nil then
                            v21:Destroy()
                        end

                        v5 = AnimationUtil:playAnimation(p12, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_SWING))
                        p13:GiveTask(function() -- line: 166
                            -- upvalues: v5 (ref)
                            local v22 = v5

                            if v22 ~= nil then
                                v22:Destroy()
                            end
                        end)
                    end

                    if ReaperScythe then
                        local Descendants = ReaperScythe:GetDescendants()

                        local function v23(p16) -- line: 175
                            if p16:IsA("MeshPart") then
                                p16.Transparency = 0
                            end
                        end

                        for v24, v25 in Descendants do
                            local _ = v24 - 1

                            if v25:IsA("MeshPart") then
                                v25.Transparency = 0
                            end
                        end
                    end

                    v7 = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_SWING))
                    p13:GiveTask(function() -- line: 185
                        -- upvalues: v7 (ref)
                        local v26 = v7

                        if v26 ~= nil then
                            v26:Destroy()
                        end
                    end)

                    local v27 = v5

                    if v27 ~= nil then
                        v27:AdjustSpeed(0.25)
                    end

                    local v28 = v7

                    if v28 ~= nil then
                        v28:AdjustSpeed(0.25)
                    end
                end))

                local delay2 = task.delay
                local PrimaryPart2 = PrimaryPart

                p13:GiveTask(delay2(3, function() -- line: 200
                    -- upvalues: p9 (copy), p11 (copy), v5 (ref), v7 (ref), PrimaryPart2 (copy), GameSound (copy)
                    local v29 = v5

                    if v29 ~= nil then
                        v29:AdjustSpeed(1)
                    end

                    local v30 = v7

                    if v30 ~= nil then
                        v30:AdjustSpeed(1)
                    end

                    p9:playAudio(GameSound.KEEPER_ATTACK, p11, {
                        rollOffMaxDistance = 220,
                        position = PrimaryPart2.Position
                    })
                end))
                p13:GiveTask(task.delay(3.5, function() -- line: 214
                    -- upvalues: p13 (copy)
                    p13:DoCleaning()
                end))

                return
            end

            default.Warn("[IncarnationGrimReaperController] Missing 3DClothing on lobby reaper model")
        end

        return nil
    end

    function self.gameEmote(_, p18, p19, p20) -- line: 218
        -- upvalues: BedWarsAudioBuses (copy), AnimationUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local PrimaryPart = p19.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if not PrimaryPart then
            return nil
        end

        local v31, v32

        if p18 == Players.LocalPlayer then
            local v33 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_CHARGE))

            v31 = v33

            if v33 ~= nil then
                v33:AdjustSpeed(0.4)
            end

            if v33 then
                v33:GetMarkerReachedSignal("end"):Connect(function() -- line: 236
                    -- upvalues: v31 (ref)
                    local v34 = v31

                    if v34 ~= nil then
                        v34:AdjustSpeed(0)
                    end
                end)
                p20:GiveTask(v31)
            end
        end

        task.delay(2.5, function() -- line: 245
            -- upvalues: p18 (copy), p19 (copy), p20 (copy), v31 (ref), v32 (ref), AnimationUtil (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
            local PrimaryPart = p19.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.CFrame
            end

            if not PrimaryPart then
                return nil
            end

            local clone = ReplicatedStorage.Assets.Effects.GrimReaperEmote:Clone()

            clone.PrimaryPart.Anchored = true
            p20:GiveTask(clone)
            clone.Parent = Workspace
            clone:PivotTo(PrimaryPart + Vector3.new(0, 2, 0))

            if p18 == Players.LocalPlayer then
                local v36 = v31

                if v36 ~= nil then
                    v36:Stop()
                end

                local v37 = v31

                if v37 ~= nil then
                    v37:Destroy()
                end

                v31 = AnimationUtil:playAnimation(Players.LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_SWING))
                v32 = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.HEAVENLY_SWORD_SWING))
                p20:GiveTask(function() -- line: 273
                    -- upvalues: v31 (ref)
                    local v38 = v31

                    if v38 ~= nil then
                        v38:Destroy()
                    end
                end)
            end

            p20:GiveTask(function() -- line: 280
                -- upvalues: v32 (ref)
                local v39 = v32

                if v39 ~= nil then
                    v39:Destroy()
                end
            end)

            local v40 = v31

            if v40 ~= nil then
                v40:AdjustSpeed(0.5)
            end

            local v41 = v32

            if v41 ~= nil then
                v41:AdjustSpeed(0.5)
            end
        end)
        task.delay(3, function() -- line: 295
            -- upvalues: PrimaryPart (ref), v31 (ref), v32 (ref), BedWarsAudioBuses (copy), AudioManager (copy), GameSound (copy)
            local v42 = v31

            if v42 ~= nil then
                v42:AdjustSpeed(1)
            end

            local v43 = v32

            if v43 ~= nil then
                v43:AdjustSpeed(1)
            end

            AudioManager:playAudio(GameSound.KEEPER_ATTACK, {
                rollOffMaxDistance = 220,
                position = PrimaryPart.Position,
                bus = BedWarsAudioBuses.EMOTE_MUSIC
            })
        end)
        task.delay(3.5, function() -- line: 310
            -- upvalues: p20 (copy)
            p20:DoCleaning()
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 314
    end

    EmoteHandlerController:registerHandler(INCARNATION_GRIM_REAPER, self)
end

KnitClient.CreateController(self.new())

return nil
