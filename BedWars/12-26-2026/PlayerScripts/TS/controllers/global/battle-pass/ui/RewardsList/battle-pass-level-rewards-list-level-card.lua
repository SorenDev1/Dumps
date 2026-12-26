-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, CornerFiller, ImageId = out.ColorUtil, out.CornerFiller, out.ImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local BPRewardDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-reward", "battle-pass-reward-display-meta").BPRewardDisplayMeta
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local RewardDisplayType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "reward", "reward-display-type").RewardDisplayType
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local BattlePassRewardsListReward = RuntimeLib.import(script, script.Parent, "battle-pass-rewards-list-reward").BattlePassRewardsListReward
local BattlePassLevelRewardsListLevelCard = src.Component:extend("BattlePassLevelRewardsListLevelCard")

function BattlePassLevelRewardsListLevelCard.init(_) -- line: 18
end

function BattlePassLevelRewardsListLevelCard.shouldUpdate(p2, p3, _) -- line: 20
    if p2.props.ShowPaidTrack ~= p3.ShowPaidTrack or p2.props.BattlePass.experience ~= p3.BattlePass.experience and p2.props.Level >= p2.props.BattlePass.level and p2.props.Level <= p3.BattlePass.level then
        return true
    end

    if p2.props.Active == p3.Active then
        return false
    end

    local LevelRewards = p2.props.LevelRewards
    local Active = p3.Active
    local v2 = table.find(LevelRewards, Active) ~= nil
    local LevelRewards2, Active2 = p2.props.LevelRewards, p2.props.Active
    local v3 = table.find(LevelRewards2, Active2) ~= nil

    return v2 or v3
end

function BattlePassLevelRewardsListLevelCard.render(p5) -- line: 42
    -- upvalues: ColorUtil (copy), CornerFiller (copy), ImageId (copy), v1 (copy), src (copy), BPRewardDisplayMeta (copy), BattlePassUtils (copy), EmoteMeta (copy), RewardDisplayType (copy), Theme (copy), BattlePassRewardsListReward (copy)
    local v4 = p5.props.BattlePass.level == p5.props.Level
    local v5 = p5.props.BattlePass.level < p5.props.Level
    local LevelRewards = p5.props.LevelRewards

    local function v6(p6) -- line: 46
        return not p6.paid
    end

    local t1 = {}
    local n1 = 0

    for v7, v8 in LevelRewards do
        local _ = v7 - 1

        if not v8.paid == true then
            n1 += 1
            t1[n1] = v8
        end
    end

    local LevelRewards2 = p5.props.LevelRewards

    local function v9(p7) -- line: 61
        return p7.paid
    end

    local t2 = {}
    local n2 = 0

    for v10, v11 in LevelRewards2 do
        local _ = v10 - 1

        if v11.paid == true then
            n2 += 1
            t2[n2] = v11
        end
    end

    local v12 = not v5

    if v12 then
        local function v13(p8) -- line: 77
            return not p8.comingSoon and not p8.comingSoonReward
        end

        v12 = false

        for v14, v15 in t1 do
            local _ = v14 - 1

            if v13(v15) then
                v12 = true
                break
            end

            v12 = false
        end
    end

    local v16 = not v5 and p5.props.BattlePass.paid

    if v16 then
        local function v17(p9) -- line: 94
            return not p9.comingSoon and not p9.comingSoonReward
        end

        v16 = false

        for v18, v19 in t2 do
            local _ = v18 - 1

            if v17(v19) then
                v16 = true
                break
            end

            v16 = false
        end
    end

    local v20 = p5.props.Level > 50
    local v36 = (function() -- line: 110
        -- upvalues: p5 (copy), BPRewardDisplayMeta (copy), EmoteMeta (copy), RewardDisplayType (copy), Theme (copy)
        local v22 = false
        local v23 = false
        local v24 = false
        local v25 = false
        local v26 = false
        local v27 = false
        local LevelRewards = p5.props.LevelRewards

        local function v28(p10) -- line: 118
            -- upvalues: v22 (ref), v23 (ref), v24 (ref), v25 (ref), v26 (ref), v27 (ref), EmoteMeta (copy), RewardDisplayType (copy)
            local v29 = p10.kit ~= nil

            if not v29 then
                local comingSoon = p10.comingSoon

                if comingSoon ~= nil then
                    comingSoon = comingSoon.rewardDisplayType
                end

                v29 = comingSoon == RewardDisplayType.KIT
            end

            if v29 then
                v22 = true
            else
                local v30 = p10.kitSkin ~= nil

                if not v30 then
                    local comingSoon = p10.comingSoon

                    if comingSoon ~= nil then
                        comingSoon = comingSoon.rewardDisplayType
                    end

                    v30 = comingSoon == RewardDisplayType.KIT_SKIN
                end

                if v30 then
                    v23 = true
                else
                    local v31 = p10.killEffect ~= nil

                    if not v31 then
                        local comingSoon = p10.comingSoon

                        if comingSoon ~= nil then
                            comingSoon = comingSoon.rewardDisplayType
                        end

                        v31 = comingSoon == RewardDisplayType.KILL_EFFECT
                    end

                    if v31 then
                        v24 = true
                    else
                        local v32 = p10.lobbyGadget ~= nil

                        if not v32 then
                            local comingSoon = p10.comingSoon

                            if comingSoon ~= nil then
                                comingSoon = comingSoon.rewardDisplayType
                            end

                            v32 = comingSoon == RewardDisplayType.LOBBY_GADGET
                        end

                        if v32 then
                            v25 = true
                        else
                            local v33 = p10.emote ~= nil

                            if not v33 then
                                local comingSoon = p10.comingSoon

                                if comingSoon ~= nil then
                                    comingSoon = comingSoon.rewardDisplayType
                                end

                                v33 = comingSoon == RewardDisplayType.EMOTE
                            end

                            if v33 then
                                if p10.emote then
                                    if not EmoteMeta[p10.emote].animation then
                                        return nil
                                    end

                                    v26 = true
                                end
                            elseif p10.crate ~= nil then
                                v27 = true
                            end
                        end
                    end
                end
            end
        end

        for v34, v35 in LevelRewards do
            v28(v35, v34 - 1, LevelRewards)
        end

        if v22 then
            return BPRewardDisplayMeta.kit.backgroundColor
        end

        if v23 then
            return BPRewardDisplayMeta.kitSkin.backgroundColor
        end

        if v24 then
            return BPRewardDisplayMeta.killEffect.backgroundColor
        end

        if v25 then
            return BPRewardDisplayMeta.lobbyGadget.backgroundColor
        end

        if v26 then
            return BPRewardDisplayMeta.emote.backgroundColor
        end

        if v27 then
            return BPRewardDisplayMeta.crate.backgroundColor
        end

        return Theme.backgroundTertiary
    end)()

    local function v37() -- line: 207
        -- upvalues: p5 (copy)
        if p5.props.Level == 51 or p5.props.Level == 52 or p5.props.Level == 53 or p5.props.Level == 54 then
            return ColorSequence.new(Color3.fromRGB(255, 210, 0), Color3.fromRGB(247, 151, 30))
        end

        if p5.props.Level == 55 then
            return ColorSequence.new(Color3.fromRGB(0, 158, 189), Color3.fromRGB(255, 153, 255))
        end
    end

    local t3 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        Size = UDim2.new(p5.props.Size.X.Scale, p5.props.Size.X.Offset, p5.props.Size.Y.Scale, p5.props.Size.Y.Scale),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = Theme.backgroundSecondary,
        LayoutOrder = p5.props.LayoutOrder
    }
    local t4 = {}
    local v38 = #t4
    local v39 = v4 and src.createElement("UIStroke", {
        Thickness = 1,
        Color = ColorUtil.WHITE
    })

    if v39 then
        t4[v38 + 1] = v39
    end

    local v40 = #t4

    t4[v40 + 1] = src.createElement("UISizeConstraint", {
        MinSize = Vector2.new(90, 0)
    })
    t4[v40 + 2] = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Vertical,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 4)
    })

    local t5 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.1),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = v36
    }
    local t6 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement(CornerFiller, {
            BottomRight = true,
            BottomLeft = true
        })
    }
    local v41 = #t6
    local v42 = not v5

    v42 = v42 and src.createFragment({
        BottomBorderProgress = src.createFragment({
            BottomBorderProgress = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                LayoutOrder = 1,
                ZIndex = 100,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(if v4 then math.min(BattlePassUtils.getCurrExperienceProgression(p5.props.BattlePass.experience, p5.props.BattlePass.level) / BattlePassUtils.getExperienceForLevel(p5.props.BattlePass.level + 1), 1) else 1, 0, 0, 3),
                BackgroundColor3 = Theme.backgroundSuccess
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                })
            })
        }),
        BottomBorderBG = src.createFragment({
            BottomBorderBG = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.6,
                LayoutOrder = 1,
                ZIndex = 99,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
                Size = UDim2.new(1, 0, 0, 3),
                BackgroundColor3 = ColorUtil.WHITE
            }, {
                src.createElement("UIListLayout", {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center
                })
            })
        })
    })

    if v42 then
        t6[v41 + 1] = v42
    end

    local v45 = #t6
    local v46 = v20 and src.createFragment({
        BattlePassIcon = src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            Rotation = -25,
            Position = UDim2.fromOffset(-10, -12),
            Size = UDim2.fromOffset(28, 22.8),
            Image = BattlePassUtils.BATTLE_PASS_SEASON_ICON,
            ScaleType = Enum.ScaleType.Fit
        })
    })

    if v46 then
        t6[v45 + 1] = v46
    end

    local _ = #t6
    local createElement = src.createElement
    local t10 = {
        BackgroundTransparency = 1,
        TextSize = 16,
        Size = UDim2.fromScale(0, 1),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local v47

    if v20 then
        v47 = "EPILOGUE: "
        t10.TextTransparency = 0
    else
        t10.TextTransparency = if v5 then 0.3 else 0
        v47 = ""
    end

    t10.Text = v47 .. tostring(p5.props.Level)
    t10.TextXAlignment = Enum.TextXAlignment.Center
    t10.TextYAlignment = Enum.TextYAlignment.Center
    t10.TextColor3 = if v20 then Color3.fromRGB(43, 43, 0) else ColorUtil.WHITE
    t10.FontFace = Font.fromName(v20 and "RobotoMono" or "Roboto", Enum.FontWeight.Bold)
    t6.LevelText = createElement("TextLabel", t10)
    t4.LevelColumnHeader = src.createElement("Frame", t5, t6)

    local t11 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0,
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.4),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = if v20 then Color3.fromRGB(255, 255, 255) else ColorUtil.darken(Theme.backgroundPrimary, 0.9)
    }
    local t12 = {}
    local v48 = #t12
    local v49 = v20 and src.createElement("UIGradient", {
        Rotation = 245,
        Color = v37()
    })

    if v49 then
        t12[v48 + 1] = v49
    end

    local v50 = #t12

    t12[v50 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 5)
    })
    t12[v50 + 2] = src.createElement("UIPadding", {
        PaddingLeft = UDim.new(0, 16),
        PaddingRight = UDim.new(0, 16)
    })
    t12[v50 + 3] = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        ScaleType = "Fit",
        ZIndex = 200,
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(1, 0, 0, 8),
        Size = UDim2.fromOffset(16, 16),
        Image = if v5 then ImageId.LOCK_SOLID elseif v12 then ImageId.CHECK_CIRCLE_SOLID else nil,
        ImageTransparency = v12 and 0 or 0.4
    })

    local function v52(p11, p12) -- line: 371
        -- upvalues: p5 (copy), v5 (copy), v1 (copy), src (copy), RewardDisplayType (copy), BattlePassRewardsListReward (copy)
        local v53

        for v54, v55 in (v1.values(RewardDisplayType)) do
            local _ = v54 - 1

            if p11[v55] ~= nil == true then
                v53 = v55
                break
            end

            v53 = nil
        end

        return src.createElement(BattlePassRewardsListReward, {
            Reward = p11,
            SetReward = p5.props.SetReward,
            RewardDisplayType = v53,
            SetActive = p5.props.SetActive,
            Active = p5.props.Active,
            LayoutOrder = p12,
            Locked = v5,
            GamepadShouldAutoSelect = p5.props.Level == p11.level
        })
    end

    local v57 = table.create(#t1)

    for v58, v59 in t1 do
        v57[v58] = v52(v59, v58 - 1, t1)
    end

    local t14 = {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t15 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        })
    }
    local v60 = #t15

    for v61, v62 in v57 do
        t15[v60 + v61] = v62
    end

    t12[v50 + 4] = src.createElement("Frame", t14, t15)
    t4.FreePassRewards = src.createElement("Frame", t11, t12)

    local ShowPaidTrack = p5.props.ShowPaidTrack

    if ShowPaidTrack then
        local t16 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0.5, -8),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundColor3 = if v20 then Color3.fromRGB(255, 255, 255) else Theme.backgroundPrimary
        }
        local t17 = {}
        local v63 = #t17
        local v64 = v20 and src.createElement("UIGradient", {
            Rotation = 245,
            Color = v37()
        })

        if v64 then
            t17[v63 + 1] = v64
        end

        local v65 = #t17

        t17[v65 + 1] = src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        })
        t17[v65 + 2] = src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0, 16),
            PaddingRight = UDim.new(0, 16)
        })

        local v66 = v65 + 3
        local createElement = src.createElement
        local t18 = {
            BackgroundTransparency = 1,
            ScaleType = "Fit",
            ZIndex = 200,
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(1, 0, 0, 8),
            Size = UDim2.fromOffset(16, 16)
        }
        local paid = if not v5 then p5.props.BattlePass.paid else nil

        t18.Image = if v5 or not paid then ImageId.LOCK_SOLID elseif v16 then ImageId.CHECK_CIRCLE_SOLID else nil
        t18.ImageTransparency = v16 and 0 or 0.4
        t17[v66] = createElement("ImageLabel", t18)

        local function v67(p13, p14) -- line: 459
            -- upvalues: p5 (copy), v5 (copy), v1 (copy), src (copy), RewardDisplayType (copy), BattlePassRewardsListReward (copy)
            local v68

            for v69, v70 in (v1.values(RewardDisplayType)) do
                local _ = v69 - 1

                if p13[v70] ~= nil == true then
                    v68 = v70
                    break
                end

                v68 = nil
            end

            return src.createElement(BattlePassRewardsListReward, {
                Reward = p13,
                SetReward = p5.props.SetReward,
                RewardDisplayType = v68,
                SetActive = p5.props.SetActive,
                Active = p5.props.Active,
                LayoutOrder = p14,
                Locked = v5 or not p5.props.BattlePass.paid,
                GamepadShouldAutoSelect = p5.props.Level == p13.level
            })
        end

        local v72 = table.create(#t2)

        for v73, v74 in t2 do
            v72[v73] = v67(v74, v73 - 1, t2)
        end

        local t20 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        }
        local t21 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 8)
            })
        }
        local v75 = #t21

        for v76, v77 in v72 do
            t21[v75 + v76] = v77
        end

        t17[v65 + 4] = src.createElement("Frame", t20, t21)
        ShowPaidTrack = src.createFragment({
            BattlePassRewards = src.createElement("Frame", t16, t17)
        })
    end

    if ShowPaidTrack then
        t4[v40 + 3] = ShowPaidTrack
    end

    return src.createFragment({
        LevelRewardsCardContainer = src.createElement("Frame", t3, t4)
    })
end

return {
    BattlePassLevelRewardsListLevelCard = BattlePassLevelRewardsListLevelCard
}
