-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, UIUtil = out.DeviceUtil, out.UIUtil
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out", "shared", "util", "color-util").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local MatchEndScreensMeta = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "match-end-screen-meta").MatchEndScreensMeta
local MatchEndArmorTrimXp = RuntimeLib.import(script, script.Parent, "armor-trim", "match-end-armor-trim-xp").MatchEndArmorTrimXp
local MatchEndCurrencyEarned = RuntimeLib.import(script, script.Parent, "currency", "match-end-currency-earned").MatchEndCurrencyEarned
local KitContractProgress = RuntimeLib.import(script, script.Parent, "kit-contract", "kit-contract-progress").KitContractProgress
local MatchOutcome = RuntimeLib.import(script, script.Parent, "match-outcome").MatchOutcome
local MatchEndMissionProgress = RuntimeLib.import(script, script.Parent, "mission", "match-end-mission-progress").MatchEndMissionProgress
local BattlePassProgression = RuntimeLib.import(script, script.Parent, "progression", "battle-pass-progression").BattlePassProgression
local PlayerLevelProgression = RuntimeLib.import(script, script.Parent, "progression", "player-level-progression").PlayerLevelProgression
local RankedSummary = RuntimeLib.import(script, script.Parent, "ranked", "ranked-summary").RankedSummary

local function v1(p1, p2) -- line: 22
    -- upvalues: DeviceUtil (copy), UIUtil (copy), ColorUtil (copy), src (copy), TweenService (copy), MatchEndScreensMeta (copy), MatchEndArmorTrimXp (copy), MatchEndCurrencyEarned (copy), KitContractProgress (copy), MatchOutcome (copy), MatchEndMissionProgress (copy), BattlePassProgression (copy), PlayerLevelProgression (copy), RankedSummary (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = p1.BattlePassMatchExperienceEarned ~= nil or p1.PlayerMatchExperienceEarned ~= nil
    local v3 = p1.ArmorTrimXpEarned ~= nil or p1.KitStatsDelta ~= nil
    local v4 = src.createRef()
    local v5 = src.createRef()

    useEffect(function() -- line: 30
        -- upvalues: p1 (copy), v4 (copy), v5 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy), MatchEndScreensMeta (copy)
        task.spawn(function() -- line: 31
            -- upvalues: p1 (copy), v4 (copy), v5 (copy), DeviceUtil (copy), UIUtil (copy), TweenService (copy), MatchEndScreensMeta (copy)
            local v6 = v5:getValue()
            local v7 = v4:getValue()

            if p1.DisableAnimation then
                v7.Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.8 or 0.75)

                return nil
            end

            if DeviceUtil.isHoarceKat() then
                task.wait(0.1)
            end

            local v8 = TweenInfo.new(0.4, Enum.EasingStyle.Cubic)

            TweenService:Create(v7, v8, {
                Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.8 or 0.75)
            }):Play()
            UIUtil:setContainerTransparency(v6, 1, {
                onSetTweenInfo = TweenInfo.new(0),
                onCleanUpTweenInfo = v8
            }):DoCleaning()

            local displaySecs = MatchEndScreensMeta[5].displaySecs

            if displaySecs == nil then
                displaySecs = 1
            end

            local v9 = displaySecs - 0.4
            local v10 = TweenInfo.new(0.4, Enum.EasingStyle.Cubic)

            task.delay(v9, function() -- line: 57
                -- upvalues: v6 (copy), v7 (copy), v10 (copy), UIUtil (copy), TweenService (copy)
                TweenService:Create(v7, v10, {
                    Size = UDim2.fromScale(1, 0)
                }):Play()
                UIUtil:setContainerTransparency(v6, 1, {
                    onSetTweenInfo = v10
                })
            end)
        end)
    end)

    local t2 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, DeviceUtil.isSmallScreen() and 0 or 80),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.05),
        BackgroundTransparency = 1,
        Visible = p1.Visible,
        [src.Ref] = v5
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement(MatchOutcome, {
            LayoutOrder = 0,
            WinningTeamId = p1.WinningTeamId,
            Size = UDim2.fromScale(0.5, 0.2)
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 0),
        BackgroundTransparency = 0.7,
        BackgroundColor3 = ColorUtil.BLACK,
        LayoutOrder = 1,
        [src.Ref] = v4
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 10)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        })
    }
    local _ = #t5
    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, DeviceUtil.isSmallScreen() and 0.3 or 0.2),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0),
        Visible = v2
    }
    local t7 = {}
    local _ = #t7
    local t8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v11 = #t9
    local v12 = p1.PlayerMatchExperienceEarned and src.createElement(PlayerLevelProgression, {
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.43, 1),
        MatchExperienceEarned = p1.PlayerMatchExperienceEarned,
        DisableAnimation = p1.DisableAnimation
    })

    if v12 then
        t9[v11 + 1] = v12
    end

    local v13 = #t9
    local v14 = p1.BattlePassMatchExperienceEarned and src.createElement(BattlePassProgression, {
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.43, 1),
        MatchExperienceEarned = p1.BattlePassMatchExperienceEarned,
        DisableAnimation = p1.DisableAnimation
    })

    if v14 then
        t9[v13 + 1] = v14
    end

    t7.MatchExperienceProgression = src.createElement("Frame", t8, t9)
    t5.PrimaryProgressionWrapper = src.createElement("Frame", t6, t7)

    local t10 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, v2 and 0.6 or 0.8)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v15 = #t11
    local t12 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.fromScale(0.2, 1),
        Visible = p1.RankChangeData ~= nil
    }
    local t13 = {}
    local v16 = #t13
    local v17 = p1.RankChangeData and src.createElement(RankedSummary, {
        RankChangeData = p1.RankChangeData
    })

    if v17 then
        t13[v16 + 1] = v17
    end

    t11.RankedWrapper = src.createElement("Frame", t12, t13)

    local t14 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.14, 1)
    }
    local t15 = {}
    local v18 = #t15
    local v19 = (p1.BedCoinsEarned ~= nil or p1.ClanContributionEarned ~= 0) and src.createElement(MatchEndCurrencyEarned, {
        BedCoinsEarned = p1.BedCoinsEarned,
        ClanContributionEarned = p1.ClanContributionEarned,
        FrameProps = {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
    })

    if v19 then
        t15[v18 + 1] = v19
    end

    t11.CurrencyEarnedWrapper = src.createElement("Frame", t14, t15)

    local t16 = {
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.2, 1),
        Visible = v3
    }
    local t17 = {}
    local _ = #t17
    local t18 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.9, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t19 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            Padding = UDim.new(0.05, 0),
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v20 = #t19
    local v21 = p1.ArmorTrimXpEarned and src.createElement(MatchEndArmorTrimXp, {
        ArmorTrimXpEarned = p1.ArmorTrimXpEarned,
        FrameProps = {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 1)
        }
    })

    if v21 then
        t19[v20 + 1] = v21
    end

    local v22 = #t19
    local v23 = p1.KitStatsDelta and src.createElement(KitContractProgress, {
        KitStatsDelta = p1.KitStatsDelta,
        EquippedKit = p1.EquippedKit,
        FrameProps = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1)
        }
    })

    if v23 then
        t19[v22 + 1] = v23
    end

    t17.MiscProgression = src.createElement("Frame", t18, t19)
    t11.MiscProgressionWrapper = src.createElement("Frame", t16, t17)
    t11[v15 + 1] = src.createElement(MatchEndMissionProgress, {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.95 - ((p1.RankChangeData and 0.2 or 0) + 0.14 + (v3 and 0.2 or 0)), 1),
        Missions = p1.MissionProgress or {}
    })
    t5.SecondaryProgressionWrapper = src.createElement("Frame", t10, t11)
    t3.MatchSummaryProgressionContainer = src.createElement("Frame", t4, t5)

    return src.createFragment({
        MatchSummaryProgressionWrapper = src.createElement("Frame", t2, t3)
    })
end

local v25

local function MatchEndProgressWrapper(p3) -- line: 271
    -- upvalues: DeviceUtil (copy), src (copy), v25 (ref)
    local t21 = {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 101
    }
    local t22 = {}
    local v26 = #t22
    local t23 = {
        Size = UDim2.fromScale(1, 1) - UDim2.fromOffset(0, 110),
        BackgroundTransparency = 1
    }

    t22[v26 + 1] = src.createElement("Frame", t23, {
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(DeviceUtil.isSmallScreen() and 0.98 or 0.8, 1),
            Position = UDim2.new(0.5, 0, 0.5, DeviceUtil.isSmallScreen() and 35 or 50),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement(v25, {
                RankChangeData = p3.RankChangeData,
                WinningTeamId = p3.WinningTeamId,
                PlayerMatchExperienceEarned = p3.PlayerMatchExperienceEarned,
                BattlePassMatchExperienceEarned = p3.BattlePassMatchExperienceEarned,
                BedCoinsEarned = p3.BedCoinsEarned,
                ClanContributionEarned = p3.ClanContributionEarned,
                MissionProgress = p3.MissionProgress,
                DisableAnimation = p3.DisableAnimation,
                ArmorTrimXpEarned = p3.ArmorTrimXpEarned,
                KitStatsDelta = p3.KitStatsDelta,
                EquippedKit = p3.EquippedKit
            })
        })
    })

    return src.createElement("ScreenGui", t21, t22)
end

v25 = src2.new(src)(v1)

return {
    MatchEndProgressWrapper = MatchEndProgressWrapper,
    MatchEndProgress = v25
}
