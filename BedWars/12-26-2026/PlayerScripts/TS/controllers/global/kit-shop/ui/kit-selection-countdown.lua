-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, TimedProgressBar = out.ColorUtil, out.Empty, out.TimedProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CircleCountdown = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "circle-countdown").CircleCountdown
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local RankUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "rank", "rank-util").RankUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

return {
    getKitSelectionCountdownTiming = function(p1) -- getKitSelectionCountdownTiming | line: 14
        -- upvalues: getQueueMeta (copy), QueueType (copy), MatchState (copy), RankUtil (copy)
        local queueType = p1.Game.queueType

        if queueType == nil then
            return nil
        end

        local v1 = getQueueMeta(queueType)
        local v2

        if p1.Game.matchState == MatchState.PRE and p1.Game.customMatch == nil then
            v2 = not p1.Game.kitSelectionEnded

            if v2 then
                v2 = queueType ~= RankUtil.activeRankMeta.queueType and queueType ~= QueueType.CUSTOM_KIT_CREATION and queueType ~= QueueType.CUSTOM_KIT and queueType ~= QueueType.TRAINING_ROOM and v1.noKits ~= true
            end
        else
            v2 = false
        end

        local v3, _math, kitModelPreloadTime

        if not v2 or v1.matchStartTime == nil then
            return nil
        else
            v3 = math.max(p1.Game.startTime, 0)
            _math = math
            kitModelPreloadTime = v1.kitModelPreloadTime

            if kitModelPreloadTime == nil then
                kitModelPreloadTime = 0
            end
        end

        local v5 = v3 - _math.max(kitModelPreloadTime, 0)

        return {
            startTime = v5 - math.max(v1.matchStartTime, 0),
            endTime = v5
        }
    end,
    KitSelectionCountdown = function(p2) -- KitSelectionCountdown | line: 36
        -- upvalues: ColorUtil (copy), Empty (copy), TimedProgressBar (copy), src (copy), CircleCountdown (copy), GameSound (copy)
        return src.createFragment({
            CountdownTitle = src.createFragment({
                CountdownTitle = src.createElement("TextLabel", {
                    Text = "SELECT YOUR KIT",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    TextTransparency = 0,
                    ZIndex = 10,
                    LayoutOrder = 2,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.22),
                    Size = UDim2.fromScale(0.2, 0.4),
                    TextColor3 = ColorUtil.WHITE,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
                })
            }),
            CountdownSection = src.createFragment({
                CountdownSection = src.createElement(Empty, {
                    Size = p2.Size or UDim2.fromScale(0.7, 0.5),
                    AnchorPoint = p2.AnchorPoint or Vector2.new(0.5, 0.5),
                    Position = p2.Position or UDim2.fromScale(0.5, 0.68)
                }, {
                    src.createElement(Empty, {
                        Size = UDim2.new(0.45, 0, 0.15, 0),
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.fromScale(0, 0.5)
                    }, {
                        src.createElement("UIPadding", {
                            PaddingRight = UDim.new(0.1, 0),
                            PaddingLeft = UDim.new(0.1, 0)
                        }),
                        src.createElement(TimedProgressBar, {
                            Rotation = 180,
                            Size = UDim2.fromScale(1, 1),
                            StartTime = p2.StartTime,
                            EndTime = p2.EndTime,
                            BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                            ProgressBarConfig = {
                                GradientRotation = 180,
                                Flip = true,
                                BarGradient = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                                })
                            }
                        })
                    }),
                    src.createElement(CircleCountdown, {
                        OnlyPlaySoundLastNSec = 10,
                        EndTime = p2.EndTime,
                        FrameProps = {
                            ZIndex = 3,
                            Size = UDim2.fromScale(0.2, 0.9),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5)
                        },
                        PlayCustomSoundAtTime = {
                            timeLeftSec = 3,
                            sound = GameSound.LTM_GOAL_MOVING_SOUND
                        }
                    }),
                    src.createElement(Empty, {
                        Size = UDim2.new(0.45, 0, 0.15, 0),
                        AnchorPoint = Vector2.new(1, 0.5),
                        Position = UDim2.fromScale(1, 0.5)
                    }, {
                        src.createElement("UIPadding", {
                            PaddingRight = UDim.new(0.1, 0),
                            PaddingLeft = UDim.new(0.1, 0)
                        }),
                        src.createElement(TimedProgressBar, {
                            Size = UDim2.fromScale(1, 1),
                            StartTime = p2.StartTime,
                            EndTime = p2.EndTime,
                            BackgroundColor3 = Color3.fromRGB(64, 5, 5),
                            ProgressBarConfig = {
                                GradientRotation = 180,
                                Flip = true,
                                BarGradient = ColorSequence.new({
                                    ColorSequenceKeypoint.new(0, Color3.fromRGB(66, 0, 0)),
                                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 56, 56))
                                })
                            }
                        })
                    })
                })
            })
        })
    end
}
