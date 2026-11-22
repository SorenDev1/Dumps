-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local milestonesLayout = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "milestones", "ui", "milestones-config").milestonesLayout
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), v1 (copy), src (copy), milestonesLayout (copy), BedwarsImageId (copy), Theme (copy)
    local _ = p2.useState
    local v3 = v1.values(p1.Milestones)

    local function v4(p3, p4) -- line: 16
        return p3.numRequired < p4.numRequired
    end

    table.sort(v3, v4)

    local function v5(p5, p6) -- line: 20
        -- upvalues: p1 (copy), ColorUtil (copy), Empty (copy), src (copy), milestonesLayout (copy), BedwarsImageId (copy), Theme (copy)
        local v6 = p1.Progress >= p5.numRequired

        if p5.claimable == nil then
        end

        local claimable = p5.claimable

        if claimable ~= nil then
            claimable = claimable.isClaimed
        end

        local v7 = #p5.rewards

        UDim2.fromScale(0.4, 0.4)
        UDim2.fromScale(0.05, 0.05)

        if v7 == 1 then
            UDim2.fromScale(1, 1)
            UDim2.fromScale(0, 0)
        elseif v7 == 2 then
            UDim2.fromScale(0.45, 1)
            UDim2.fromScale(0.05, 0)
        elseif v7 > 2 then
            UDim2.fromScale(0.45, 0.45)
            UDim2.fromScale(0.05, 0.05)
        end

        local t1 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            Size = UDim2.new(0, v7 * milestonesLayout.distanceX, 1, 0),
            LayoutOrder = p6
        }
        local t2 = {
            src.createElement("UIListLayout", {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder
            })
        }
        local v8 = #t2
        local t3 = {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.95),
            BackgroundTransparency = v6 and 0 or 0.5,
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local t4 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 10)
            })
        }
        local _ = #t4
        local t5 = {
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.2),
            BackgroundColor3 = p5.milestoneColor or Color3.fromRGB(181, 255, 161)
        }
        local t6 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            })
        }
        local v9 = #t6
        local t7 = {
            Size = UDim2.fromScale(1, 1)
        }
        local requiredText = p5.requiredText

        if requiredText ~= nil then
            requiredText = requiredText.preText
        end

        if requiredText == nil then
            requiredText = ""
        end

        local numRequired, requiredText2 = p5.numRequired, p5.requiredText

        if requiredText2 ~= nil then
            requiredText2 = requiredText2.postText
        end

        if requiredText2 == nil then
            requiredText2 = ""
        end

        t7.Text = "<b>" .. requiredText .. tostring(numRequired) .. requiredText2 .. "</b>"
        t7.TextColor3 = ColorUtil.WHITE
        t7.TextSize = 25
        t7.RichText = true
        t7.Font = Enum.Font.Roboto
        t7.BackgroundTransparency = 1
        t7.TextTransparency = 0
        t7.TextXAlignment = Enum.TextXAlignment.Center
        t7.LayoutOrder = 0
        t6[v9 + 1] = src.createElement("TextLabel", t7)
        t4.MilestoneRequirementHeader = src.createElement("Frame", t5, t6)

        local t8 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.9, 0.7)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.05, 0)
            })
        }
        local _ = #t9
        local rewards = p5.rewards

        local function v10(p7) -- line: 135
            -- upvalues: v7 (copy), p1 (copy), ColorUtil (copy), Empty (copy), src (copy)
            local v11 = p1.Rewards[p7]
            local display

            if v11 ~= nil then
                display = v11.display

                if display ~= nil then
                    display = display.image
                end
            else
                display = v11
            end

            local display2, v12

            if display == "" then
                display2 = v11.display

                if display2 ~= nil then
                    display2 = display2.text
                end

                v12 = false
            elseif display then
                v12 = true
            else
                display2 = v11.display

                if display2 ~= nil then
                    display2 = display2.text
                end

                v12 = false
            end

            local v13

            if v12 then
                v13 = src.createFragment({
                    RewardImage = src.createElement(Empty, {
                        LayoutOrder = 2,
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(1 / v7, 0.9)
                    }, {
                        src.createElement("ImageLabel", {
                            ImageTransparency = 0,
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.fromScale(1, 0.9),
                            Position = UDim2.fromScale(0.5, 0.5),
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Image = v11.display.image,
                            ScaleType = Enum.ScaleType.Fit
                        })
                    })
                })
            else
                local t10, t11, v14, t12, display, v15

                if display2 == "" then
                    v15 = true
                elseif display2 then
                    t10 = {
                        LayoutOrder = 2,
                        Position = UDim2.fromScale(0.5, 0.35),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(1 / v7, 1)
                    }
                    t11 = {}
                    v14 = #t11
                    t12 = {
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Size = UDim2.fromScale(0.9, 0.5)
                    }
                    display = v11.display

                    if display ~= nil then
                        display = display.text
                    end

                    v15 = false
                else
                    v15 = true
                end

                if v15 then
                    v13 = src.createFragment()
                else
                    t12.Text = display
                    t12.Font = Enum.Font.LuckiestGuy
                    t12.TextScaled = true
                    t12.RichText = true
                    t12.TextColor3 = ColorUtil.WHITE
                    t12.TextXAlignment = "Center"
                    t12.TextYAlignment = "Center"
                    t12.BackgroundTransparency = 1
                    t11[v14 + 1] = src.createElement("TextLabel", t12)
                    v13 = src.createFragment({
                        RewardTextDisplay = src.createElement(Empty, t10, t11)
                    })
                end
            end

            local t13 = {}

            t13[#t13 + 1] = v13

            return src.createFragment(t13)
        end

        local v16 = table.create(#rewards)

        for v17, v18 in rewards do
            v16[v17] = v10(v18, v17 - 1, rewards)
        end

        local t14 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.75)
        }
        local t15 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16)
            })
        }
        local v19 = #t15

        for v20, v21 in v16 do
            t15[v19 + v20] = v21
        end

        t9.ImageList = src.createElement(Empty, t14, t15)

        local v22 = not (claimable and v6)

        if v22 then
            local rewards = p5.rewards

            local function v23(p8) -- line: 238
                -- upvalues: v7 (copy), v6 (copy), p1 (copy), ColorUtil (copy), src (copy), Theme (copy)
                local v24 = p1.Rewards[p8]
                local display = v24.display

                if display ~= nil then
                    display = display.rewardTypeText
                end

                local v25 = display ~= nil

                if v25 then
                    local t16 = {
                        AutomaticSize = "Y",
                        Size = UDim2.fromScale(1, 0)
                    }
                    local display = v24.display

                    if display ~= nil then
                        display = string.upper(display.rewardTypeText)
                    end

                    t16.Text = "<b>" .. display .. "</b>"
                    t16.TextColor3 = Theme.textPrimary
                    t16.TextSize = 15
                    t16.RichText = true
                    t16.Font = Enum.Font.Roboto
                    t16.BackgroundTransparency = 1
                    t16.TextTransparency = v6 and 0 or 0.5
                    t16.TextXAlignment = Enum.TextXAlignment.Center
                    t16.TextYAlignment = Enum.TextYAlignment.Center
                    t16.LayoutOrder = 0
                    v25 = src.createElement("TextLabel", t16)
                end

                local t17 = {
                    BorderSizePixel = 0,
                    LayoutOrder = 3,
                    Size = UDim2.fromScale(1 / v7, 1),
                    BackgroundTransparency = v6 and 0.55 or 0.75,
                    BackgroundColor3 = ColorUtil.BLACK
                }
                local t18 = {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(0, 6)
                    }),
                    src.createElement("UIListLayout", {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        Padding = UDim.new(0.1, 0),
                        SortOrder = Enum.SortOrder.LayoutOrder
                    })
                }
                local v26 = #t18

                if v25 then
                    t18[v26 + 1] = v25
                end

                t18[#t18 + 1] = src.createElement("TextLabel", {
                    TextSize = 24,
                    RichText = true,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.fromScale(1, 0.35),
                    Text = "<b>" .. v24.name .. "</b>",
                    TextColor3 = ColorUtil.WHITE,
                    Font = Enum.Font.Roboto,
                    TextTransparency = v6 and 0 or 0.5,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center
                })

                return src.createFragment({
                    RewardInfoCard = src.createElement("Frame", t17, t18)
                })
            end

            v22 = table.create(#rewards)

            for v28, v29 in rewards do
                v22[v28] = v23(v29, v28 - 1, rewards)
            end
        end

        local t20 = {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.25)
        }
        local t21 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16)
            })
        }
        local v30 = #t21

        if v22 then
            for v31, v32 in v22 do
                t21[v30 + v31] = v32
            end
        end

        t9.RewardLabel = src.createElement(Empty, t20, t21)
        t4.RewardContet = src.createElement(Empty, t8, t9)
        t2[v8 + 1] = src.createElement("Frame", t3, t4)
        t2[v8 + 2] = src.createElement("ImageLabel", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.125, 0.025),
            AutomaticSize = Enum.AutomaticSize.Y,
            Image = BedwarsImageId.TRIANGLE_DOWN,
            ImageColor3 = Theme.backgroundPrimary,
            ImageTransparency = v6 and 0 or 0.5,
            ScaleType = Enum.ScaleType.Stretch
        })

        return src.createFragment({
            MilestonesReward = src.createElement("Frame", t1, t2)
        })
    end

    local v34 = table.create(#v3)

    for v35, v36 in v3 do
        v34[v35] = v5(v36, v35 - 1, v3)
    end

    local t23 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = p1.Size or UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t24 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 30)
        })
    }
    local v37 = #t24

    for v38, v39 in v34 do
        t24[v37 + v38] = v39
    end

    return src.createFragment({
        MilestonesRewardsContainer = src.createElement("Frame", t23, t24)
    })
end

local v40 = src2.new(src)(v2)

return {
    EggHuntMilestoneRewardsList = src3.connect(function(_, p10) -- line: 384
        local t25 = {}

        for v41, v42 in p10 do
            t25[v41] = v42
        end

        return t25
    end)(v40)
}
