-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BedWarsAudioBuses = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "audio", "bedwars-audio-buses").BedWarsAudioBuses
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local RandomUtil, AudioManager = out.RandomUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-type").EmoteType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local EmoteHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "emote-handler").EmoteHandler
local LanternFlicker = RuntimeLib.import(script, script.Parent, "lantern-flicker").LanternFlicker
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "PaperLanternReleaseController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "PaperLanternReleaseController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), KnitClient (copy), Linear (copy), Maid (copy), make (copy), src (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), EmoteType (copy), GameSound (copy), WeldUtil (copy), EmoteHandler (copy), LanternFlicker (copy)
    KnitController.KnitStart(p2)

    local EmoteHandlerController = KnitClient.Controllers.EmoteHandlerController
    local PAPER_LANTERN_RELEASE = EmoteType.PAPER_LANTERN_RELEASE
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

    function self.constructor(p3) -- line: 61
        -- upvalues: EmoteHandler (copy)
        EmoteHandler.constructor(p3)
        p3.playerLanternMaidMap = {}
    end

    function self.onEnable(p4, p5, p6, _, p8) -- line: 65
        -- upvalues: BedWarsAudioBuses (copy), RandomUtil (copy), AudioManager (copy), Linear (copy), Maid (copy), make (copy), src (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), default (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), WeldUtil (copy), LanternFlicker (copy)
        local v5 = false
        local v6 = Maid.new()
        local v7 = RandomUtil.fromList(unpack(ReplicatedStorage.Assets.Misc.LNYLanterns:GetChildren()))
        local clone = v7:Clone()

        clone.Frame.BallSocketConstraint.Enabled = false

        local v8 = make("WeldConstraint", {
            Parent = clone.Charm,
            Part0 = clone.Charm,
            Part1 = clone.Frame
        })
        local Paper = clone.Paper
        local v9 = make("Part", {
            Name = "Handle",
            Size = Vector3.new(1, 1, 1),
            Transparency = 1,
            CanCollide = false,
            Anchored = false,
            CanQuery = false,
            CanTouch = false,
            Children = { clone },
            Position = v7:GetPivot().Position
        })

        make("WeldConstraint", {
            Parent = v9,
            Part0 = v9,
            Part1 = Paper
        })

        local v10 = make("Attachment", {
            Name = "LeftGripAttachment",
            Orientation = Vector3.new(0, 130, 0),
            Position = Vector3.new(1, 0, 0),
            Parent = v9
        })

        make("PointLight", {
            Brightness = 3,
            Range = 9,
            Parent = Paper,
            Color = Color3.fromRGB(255, 183, 0)
        })

        local v11 = src.mount(src.createElement(LanternFlicker), Paper)

        v6:GiveTask(function() -- line: 106
            -- upvalues: v11 (copy), src (copy)
            src.unmount(v11)
        end)

        local v12 = make("Accessory", {
            Name = "LanternEmoteAccesory",
            Children = { v9 }
        })

        v12.Parent = p6
        WeldUtil:weldCharacterAccessories(p6)
        v6:GiveTask(function() -- line: 115
            -- upvalues: v5 (ref), v12 (copy), TweenService (copy)
            if not v5 then
                v12:Destroy()

                return
            end

            local Descendants = v12:GetDescendants()

            local function v13(p9) -- line: 118
                -- upvalues: TweenService (copy)
                if p9:IsA("BasePart") then
                    TweenService:Create(p9, TweenInfo.new(2), {
                        Transparency = 1
                    }):Play()
                end
            end

            for v14, v15 in Descendants do
                v13(v15, v14 - 1, Descendants)
            end

            task.delay(2, function() -- line: 128
                -- upvalues: v12 (copy)
                v12:Destroy()
            end)
        end)

        local v16 = GameAnimationUtil:getAssetId(AnimationType.SUMMON_SNOW)

        p8:GiveTask(p6.Humanoid.Animator.AnimationPlayed:Connect(function(p10) -- line: 139
            -- upvalues: p4 (copy), p5 (copy), v5 (ref), v6 (copy), clone (copy), v8 (copy), Paper (copy), v9 (copy), v10 (copy), v12 (copy), v16 (copy), BedWarsAudioBuses (copy), AudioManager (copy), Linear (copy), Workspace (copy), default (copy), GameSound (copy)
            local Animation = p10.Animation

            if Animation ~= nil then
                Animation = Animation.AnimationId
            end

            if Animation ~= v16 then
                return nil
            end

            v6:GiveTask(p10:GetMarkerReachedSignal("LeaveHand"):Connect(function() -- line: 147
                -- upvalues: p4 (copy), p5 (copy), v5 (ref), v6 (copy), clone (copy), v8 (copy), Paper (copy), v9 (copy), v10 (copy), v12 (copy), BedWarsAudioBuses (copy), AudioManager (copy), Linear (copy), Workspace (copy), default (copy), GameSound (copy)
                AudioManager:playAudio(GameSound.LANTERN_RELEASE, {
                    rollOffMaxDistance = 50,
                    volumeMultiplier = 0.7,
                    position = Paper:GetPivot().Position,
                    bus = BedWarsAudioBuses.EMOTE_MUSIC
                })

                local v17 = p4.playerLanternMaidMap[p5]

                if v17 then
                    v17:Destroy()
                end

                local n1 = 0

                v6:GiveTask(task.spawn(function() -- line: 161
                    -- upvalues: n1 (ref), clone (copy)
                    while true do
                        local v19 = task.wait(0.01)

                        if v19 == 0 or v19 ~= v19 or not v19 then
                            break
                        end

                        n1 += 1

                        local Charm = clone.Charm
                        local v20 = n1 % 10
                        local v21 = if v20 == 0 then (math.random() - 0.5) / 35 elseif v20 == v20 and v20 then 0 else (math.random() - 0.5) / 35
                        local v22 = (math.random() - 1) / 15
                        local v23 = n1 % 10

                        Charm:ApplyImpulse((Vector3.new(v21, v22, if v23 ~= 0 and v23 == v23 and v23 then 0 else (math.random() - 0.5) / 35)))
                    end
                end))
                clone.Frame.BallSocketConstraint.Enabled = true
                v8:Destroy()
                p4.playerLanternMaidMap[p5] = v6
                v6:GiveTask(function() -- line: 181
                    -- upvalues: p4 (copy), p5 (copy), v6 (copy)
                    v6:Destroy()
                    p4.playerLanternMaidMap[p5] = nil
                end)
                v5 = true
                v9.Anchored = true
                v10:Destroy()
                v12.Parent = Workspace

                local _CFrame = v9.CFrame
                local n2 = 0
                local n3 = 0
                local n4 = 0
                local n5 = 0
                local n6 = 20
                local n7 = 20

                v6:GiveTask((task.spawn(function() -- line: 200
                    -- upvalues: n4 (ref), n5 (ref)
                    while true do
                        local v26 = task.wait(1)

                        if v26 ~= 0 and v26 == v26 and v26 then
                            n4 = math.round((math.random()))
                            n5 = math.round((math.random()))
                            continue
                        end

                        break
                    end
                end)))
                v6:GiveTask((task.spawn(function() -- line: 211
                    -- upvalues: n2 (ref), n3 (ref), n4 (ref), n5 (ref)
                    while true do
                        local v30 = task.wait(0.25)

                        if v30 == 0 or v30 ~= v30 or not v30 then
                            break
                        end

                        n2 = (if n4 == 1 then 1 else -1) * 0.005
                        n3 = (n5 == 1 and 1 or -1) * 0.005
                    end
                end)))

                local v31 = default(45, Linear, function(p11) -- line: 222
                    -- upvalues: _CFrame (copy), n2 (ref), n3 (ref), n6 (ref), n7 (ref), v9 (copy)
                    n6 += n2
                    n7 += n3
                    n6 = math.clamp(n6, 19.5, 20.5)
                    n7 = math.clamp(n7, 19.5, 20.5)

                    local v38 = Vector3.new(math.sin(p11 * (5 / (2.71828 ^ ((n6 - 15) * -0.2) + 1) + 10)) * 10, 30, math.cos(p11 * (5 / (2.71828 ^ ((n7 - 15) * -0.2) + 1) + 10)) * 10)
                    local v40 = 1 - math.min(p11 / 0.15555555555555556, 1)
                    local v41 = _CFrame + v38
                    local t7 = { _CFrame:ToEulerAnglesXYZ() }
                    local v42 = CFrame.new(_CFrame.Position)
                    local v51 = CFrame.Angles(t7[1] * v40 + math.rad((1 - n6 / 20) * 150), t7[2] * v40 + math.rad((1 - n6 / 20) * 150), t7[3] * v40 + math.rad((1 - n7 / 20) * 150))
                    local v52 = CFrame.new(v41.Position)
                    local v61 = CFrame.Angles(t7[1] * v40 + math.rad((1 - n6 / 20) * 150), t7[2] * v40 + math.rad((1 - n6 / 20) * 150), t7[3] * v40 + math.rad((1 - n7 / 20) * 150))

                    v9:PivotTo((v42 * v51):Lerp(v52 * v61, p11))
                end)

                v6:GiveTask(function() -- line: 238
                    -- upvalues: v31 (copy)
                    v31:Cancel()
                end)
                v6:GiveTask(task.delay(43, function() -- line: 241
                    -- upvalues: v6 (copy)
                    v6:DoCleaning()
                end))
            end))
        end))
        p8:GiveTask(function() -- line: 246
            -- upvalues: v5 (ref), v6 (copy)
            if not v5 then
                v6:Destroy()
            end
        end)
    end

    function self.onDisable(_, _, _, _) -- line: 252
    end

    EmoteHandlerController:registerHandler(PAPER_LANTERN_RELEASE, self)
end

KnitClient.CreateController(self.new())

return nil
