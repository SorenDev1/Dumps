-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ButtonComponent, ColorUtil, DeviceUtil = out.AutoSizedText, out.ButtonComponent, out.ColorUtil, out.DeviceUtil
local Empty, Padding, AudioManager, StringUtil = out.Empty, out.Padding, out.AudioManager, out.StringUtil
local TooltipContainer, UIUtil = out.TooltipContainer, out.UIUtil
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local RewardShowcase = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "global", "reward", "ui", "reward-showcase").RewardShowcase
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EventCurrencyMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-currency", "event-currency-metadata").EventCurrencyMeta
local EventCurrencyType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-metadata").EventCurrencyType
local EventUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-utils").EventUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 25
    -- upvalues: AutoSizedText (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), StringUtil (copy), TooltipContainer (copy), UIUtil (copy), KnitClient (copy), src (copy), UserInputService (copy), RewardShowcase (copy), ClientStore (copy), EventCurrencyMeta (copy), EventCurrencyType (copy), EventUtil (copy), GameSound (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = p1.Progress >= p1.Stage.progress
    local v3 = src.createRef()
    local v4 = src.createRef()
    local v5 = false
    local v6 = ""
    local reward = p1.Mission.reward

    if reward ~= nil then
        local rewards = reward.rewards

        if rewards ~= nil then
            for v7, v8 in rewards do
                local _ = v7 - 1

                if v8.globalTeamCurrency then
                    v5 = true
                    v6 = StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(v8.globalTeamCurrency.amount, 0))))
                end
            end
        end
    end

    local function v9(_, _, _) -- line: 57
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), DeviceUtil (copy), AudioManager (copy), KnitClient (copy), ClientStore (copy), EventCurrencyType (copy), EventUtil (copy), GameSound (copy)
        if not DeviceUtil.isHoarceKat() then
            if not KnitClient.Controllers.EventMissionsController:claimMission(p1.Mission, p1.EventType) then
                return nil
            end

            AudioManager:playAudio(GameSound.UI_REWARD)
        end

        local v10 = v3:getValue()
        local v11 = v4:getValue()

        if not (v10 and v11 and p1.Mission.reward and DeviceUtil.isHoarceKat()) then
            return
        end

        local t1 = {
            type = "SetEventPartial"
        }
        local t2 = {}
        local t3 = {}

        for v12, v13 in EventUtil.makeStarterEventData() do
            t3[v12] = v13
        end

        local t4 = {}
        local DOUBLOONS = EventCurrencyType.DOUBLOONS
        local v14 = ClientStore:getState().Event.profileData.currencies[EventCurrencyType.DOUBLOONS]

        if v14 ~= nil then
            v14 = v14.currAmount
        end

        if v14 == nil then
            v14 = 0
        end

        local t5 = {
            currAmount = v14 + 300,
            amountEarned = 0
        }

        t5.amountSpent = 0
        t4[DOUBLOONS] = t5
        t3.currencies = t4
        t2.profileData = t3
        t1.data = t2
        ClientStore:dispatch(t1)
    end

    useEffect(function() -- line: 106
        -- upvalues: v3 (copy), UIUtil (copy), UserInputService (copy)
        if UserInputService.GamepadEnabled then
            UIUtil:selectGui(v3:getValue())
        end
    end, {})

    local v15 = StringUtil.formatNumberWithCommas((tonumber(StringUtil.roundNumber(p1.Mission.rewardAmount, 0))))
    local t6 = {
        Size = UDim2.new(0.98, 0, 0, 80),
        BackgroundColor3 = Color3.fromHex("#6B6EB5"),
        BorderSizePixel = 0,
        LayoutOrder = p1.LayoutOrder,
        [src.Ref] = v4
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        GradientGlow = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 1,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIGradient", {
                Rotation = 180,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, ColorUtil.BLACK),
                    ColorSequenceKeypoint.new(1, if v2 or p1.Claimed then Color3.fromHex("#FFDF38") else Color3.fromHex("#3894FF"))
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(1, 0.4)
                })
            })
        })
    }
    local _ = #t7
    local t10 = {
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1)
    }
    local t11 = {
        src.createElement(Padding, {
            Padding = {
                Top = 10,
                Bottom = 20,
                Left = 14,
                Right = 14
            }
        }),
        MissionInfoContainer = src.createElement(Empty, {
            LayoutOrder = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.15, 0)
            }),
            MissionTask = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                TextScaled = true,
                RichText = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 0.5),
                Text = "<b>" .. p1.Mission.name .. "</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            }),
            Progress = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                ZIndex = 2,
                Size = UDim2.fromScale(1, 0.3),
                Text = if v2 or p1.Claimed then "<b><font transparency=\".3\">Completed</font></b>" else "<b><font transparency=\".3\">Progress:</font> (" .. StringUtil.roundNumber(p1.Progress, 1) .. " / <font transparency=\".3\">" .. tostring(p1.Mission.stages[1].progress) .. "</font>)</b>",
                TextColor3 = Color3.fromRGB(255, 255, 255)
            })
        })
    }
    local _ = #t11
    local currencyReward = p1.Mission.currencyReward

    if currencyReward then
        local t15 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0.5)
        }
        local t16 = {}
        local v17 = #t16
        local t17 = {
            SizeConstraint = "RelativeYY",
            Size = UDim2.new(1, 0, 0.9, 0)
        }
        local reward = p1.Mission.reward

        if reward ~= nil then
            reward = reward.icon
        end

        local reward2, v18

        if reward == "" then
            v18 = true
        elseif reward then
            reward2 = p1.Mission.reward

            if reward2 ~= nil then
                reward2 = reward2.icon
            end

            v18 = false
        else
            v18 = true
        end

        if v18 then
            reward2 = if p1.Mission.currencyReward then EventCurrencyMeta[p1.Mission.currencyReward].icon else ""
        end

        t17.Image = reward2
        t17.ScaleType = "Fit"
        t17.BackgroundTransparency = 1
        t17.LayoutOrder = -1
        t17.ZIndex = 2
        t17.Position = UDim2.new(0.5, 0, 0.5, 0)
        t17.AnchorPoint = Vector2.new(0.5, 0.5)

        local t18 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        }
        local v19 = #t18
        local t19 = {}
        local v20 = #t19
        local reward3 = p1.Mission.reward

        if reward3 ~= nil then
            reward3 = reward3.name
        end

        local reward4, v21

        if reward3 == "" then
            v21 = true
        elseif reward3 then
            reward4 = p1.Mission.reward

            if reward4 ~= nil then
                reward4 = reward4.name
            end

            v21 = false
        else
            v21 = true
        end

        if v21 then
            reward4 = if p1.Mission.currencyReward then EventCurrencyMeta[p1.Mission.currencyReward].name else ""
        end

        local t20 = {
            Text = reward4,
            Font = Enum.Font.SourceSansBold,
            TextSize = 16,
            Limits = Vector2.new(300, 60)
        }

        t19[v20 + 1] = src.createElement(AutoSizedText, t20)
        t18[v19 + 1] = src.createElement(TooltipContainer, {}, t19)
        t16.CurrencyIcon = src.createElement("ImageLabel", t17, t18)
        t16[v17 + 1] = src.createElement(AutoSizedText, {
            TextSize = 15,
            BackgroundTransparency = 1,
            ZIndex = 2,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(1, 0.5),
            Position = UDim2.fromScale(1, 0.5),
            Text = if v5 then v6 elseif v15 == "0" then "" else v15,
            Font = Enum.Font.SourceSansBold,
            TextColor3 = ColorUtil.WHITE,
            TextYAlignment = Enum.TextYAlignment.Top,
            TextXAlignment = Enum.TextXAlignment.Left
        })
        currencyReward = src.createFragment({
            CurrencyContainer = src.createElement(Empty, t15, t16)
        })
    end

    local t22 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.2, 1.4),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(0.7749999999999999, 0.5)
    }
    local t23 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v23 = #t23

    if currencyReward then
        t23[v23 + 1] = currencyReward
    end

    local v24 = #t23
    local reward2 = p1.Mission.reward

    if reward2 then
        local reward = p1.Mission.reward

        if reward ~= nil then
            reward = reward.rewards

            if reward ~= nil then
                local function v25(p6) -- line: 297
                    -- upvalues: p1 (copy), src (copy), RewardShowcase (copy)
                    local _UDim2 = UDim2
                    local reward = p1.Mission.reward

                    if reward ~= nil then
                        reward = reward.rewards

                        if reward ~= nil then
                            reward = #reward
                        end
                    end

                    if reward == nil then
                        reward = 1
                    end

                    local t24 = {
                        Size = _UDim2.fromScale(1 / reward, 1),
                        Reward = p6
                    }

                    return src.createElement(RewardShowcase, t24)
                end

                local v27 = table.create(#reward)

                for v28, v29 in reward do
                    v27[v28] = v25(v29, v28 - 1, reward)
                end

                reward = v27
            end
        end

        local t25 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.5),
            AnchorPoint = Vector2.new(1, 0.5)
        }
        local t26 = {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Right",
                Padding = UDim.new(0, 3)
            })
        }
        local v30 = #t26

        if reward then
            for v31, v32 in reward do
                t26[v30 + v31] = v32
            end
        end

        local v33 = #t26
        local reward3 = p1.Mission.reward

        if reward3 ~= nil then
            reward3 = reward3.icon
        end

        local v34 = reward3 ~= nil

        if v34 then
            local t27 = {}
            local v35 = #t27
            local t28 = {
                SizeConstraint = "RelativeYY",
                Size = UDim2.new(1, 0, 0.8, 0)
            }
            local reward = p1.Mission.reward

            t28.Image = if reward ~= nil then reward.icon else reward
            t28.ScaleType = "Fit"
            t28.BackgroundTransparency = 1
            t28.LayoutOrder = -1
            t28.ZIndex = 2
            t28.Position = UDim2.new(0.5, 0, 0.5, 0)
            t28.AnchorPoint = Vector2.new(0.5, 0.5)

            local t29 = {}
            local v36 = #t29
            local t30 = {}
            local v37 = #t30
            local reward2 = p1.Mission.reward

            if reward2 ~= nil then
                reward2 = reward2.name
            end

            if reward2 == nil then
                reward2 = ""
            end

            local t31 = {
                Text = reward2,
                Font = Enum.Font.SourceSansBold,
                TextSize = 16,
                Limits = Vector2.new(300, 60)
            }

            t30[v37 + 1] = src.createElement(AutoSizedText, t31)
            t29[v36 + 1] = src.createElement(TooltipContainer, {}, t30)
            t27.Icon = src.createFragment({
                Icon = src.createElement("ImageLabel", t28, t29)
            })

            local v38 = v35 + 1
            local createElement = src.createElement
            local t32 = {
                TextSize = 15,
                BackgroundTransparency = 1,
                ZIndex = 2,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.fromScale(1, 0.5)
            }

            if v5 then
                v15 = v6
            elseif v15 == "0" then
                v15 = ""
            end

            t32.Text = v15
            t32.Font = Enum.Font.SourceSansBold
            t32.TextColor3 = ColorUtil.WHITE
            t32.TextYAlignment = Enum.TextYAlignment.Top
            t32.TextXAlignment = Enum.TextXAlignment.Left
            t27[v38] = createElement(AutoSizedText, t32)
            v34 = src.createFragment(t27)
        end

        if v34 then
            t26[v33 + 1] = v34
        end

        reward2 = src.createFragment({
            RewardsContainer = src.createElement(Empty, t25, t26)
        })
    end

    if reward2 then
        t23[v24 + 1] = reward2
    end

    t11.RewardContainer = src.createElement(Empty, t22, t23)

    local t33 = {
        Size = UDim2.fromScale(0.175, 0.8),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.fromScale(1, 0.5),
        Text = if v2 and not p1.Claimed then "CLAIM REWARD" elseif p1.Claimed then "CLAIMED" else StringUtil.formatPercentage(p1.Progress, p1.Stage.progress, 1) .. " COMPLETE",
        BackgroundColor3 = if not v2 or p1.Claimed then Color3.fromHex("#525585") else Theme.backgroundSuccess,
        OnClick = function(p7, p8) -- OnClick | line: 421
            -- upvalues: p1 (copy), v9 (copy), ClientStore (copy)
            local t34

            if p1.Mission.currencyReward then
                t34 = {}

                local v39 = ClientStore:getState().Event.currencyGuiLocations[p1.Mission.currencyReward]

                if v39 == nil then
                    v39 = Vector2.new(0, 0)
                end

                t34.endPos = v39
            end

            v9(p7, p8, t34)
        end,
        TextColor3 = if p1.Claimed then Color3.fromHex("#FFDF38") else ColorUtil.WHITE,
        BackgroundTransparency = p1.Claimed and 1 or 0,
        Disabled = not v2 or p1.Claimed,
        LayoutOrder = 3,
        Selectable = true,
        [src.Ref] = v3
    }
    local t35 = {}
    local v40 = #t35
    local v41 = v2 and not p1.Claimed and src.createFragment({
        CompletedButtonStroke = src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UICorner"),
            src.createElement("UIStroke", {
                Thickness = 2,
                Color = ColorUtil.WHITE
            }, {
                src.createElement("UIGradient", {
                    Rotation = 90,
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, Color3.fromHex("#5DFF4F")),
                        ColorSequenceKeypoint.new(1, Color3.fromHex("#5DFF4F"))
                    }),
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 1),
                        NumberSequenceKeypoint.new(1, 0)
                    })
                })
            })
        })
    })

    if v41 then
        t35[v40 + 1] = v41
    end

    t11.ClaimRewardButton = src.createElement(ButtonComponent, t33, t35)
    t7.Content = src.createElement(Empty, t10, t11)
    t7.ProgressBarContainer = src.createElement("Frame", {
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 10),
        Position = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0, 1),
        BackgroundColor3 = Color3.fromHex("#787EC8")
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        ProgressBar = src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(math.clamp(p1.Progress / p1.Stage.progress, 0, 1), 1),
            BackgroundColor3 = if v2 then Color3.fromHex("#FFDF38") else Theme.textPrimary
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            })
        })
    })

    return src.createElement("Frame", t6, t7)
end

return {
    EventMissionsCard = src2.new(src)(v1)
}
