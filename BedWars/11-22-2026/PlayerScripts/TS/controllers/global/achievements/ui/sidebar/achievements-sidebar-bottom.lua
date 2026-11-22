-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, ColorUtil, Empty = out.Button, out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RewardTile = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "reward-tile").RewardTile
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AchievementUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "achievement", "achievement-util").AchievementUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 15
    -- upvalues: Button (copy), ColorUtil (copy), Empty (copy), src (copy), RewardTile (copy), ClientStore (copy), AchievementUtil (copy), BedwarsImageId (copy), default (copy), Theme (copy)
    local _ = p2.useState
    local AchievementId, AchievementMeta, AchievementData = p1.AchievementId, p1.AchievementMeta, p1.AchievementData

    if AchievementMeta ~= nil then
        AchievementMeta = AchievementMeta.rewards
    end

    local v2 = not not (AchievementId and AchievementData) and AchievementUtil.hasUnclaimedRewards(AchievementId, AchievementData)
    local v3 = if AchievementData == nil then AchievementData else AchievementData.rewardsClaimed

    if v3 == nil then
        v3 = false
    end

    local t1 = {
        Size = UDim2.fromScale(1, 0.02)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v4, v5 in FrameProps do
            t1[v4] = v5
        end
    end

    t1.Visible = true

    if AchievementMeta then
        local t2 = {
            LayoutOrder = 10,
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.8),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t3 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 10)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center
            })
        }
        local v6 = #t3
        local v7 = not v2 and not v3 and src.createElement(Empty, {
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0.2)
        }, {
            src.createElement("TextLabel", {
                Text = "REWARDS",
                TextScaled = true,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = Theme.textPrimary,
                TextXAlignment = Enum.TextXAlignment.Center,
                TextYAlignment = Enum.TextYAlignment.Center
            })
        })

        if v7 then
            t3[v6 + 1] = v7
        end

        local v8 = #t3

        local function v9(p3) -- line: 90
            -- upvalues: AchievementData (copy), ColorUtil (copy), Empty (copy), src (copy), RewardTile (copy), BedwarsImageId (copy), Theme (copy)
            local t4 = {
                Size = UDim2.fromScale(1, 1)
            }
            local t5 = {}
            local v10 = #t5
            local t6 = {
                BackgroundTransparency = 0.5,
                ZIndex = 2,
                Size = UDim2.new(1, 4, 1, 4),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                BackgroundColor3 = Theme.backgroundSecondary
            }
            local v11 = AchievementData

            if AchievementData ~= nil then
                v11 = AchievementData.rewardsClaimed
            end

            t6.Visible = v11 ~= nil
            t5[v10 + 1] = src.createElement("Frame", t6, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 5)
                }),
                src.createElement("ImageLabel", {
                    BackgroundTransparency = 1,
                    ZIndex = 3,
                    Size = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    ScaleType = Enum.ScaleType.Fit,
                    Image = BedwarsImageId.CHECK_SOLID,
                    ImageColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
            t5[v10 + 2] = src.createElement(RewardTile, {
                ZIndex = 0,
                Reward = p3
            })
            t5[v10 + 3] = src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })

            return src.createElement(Empty, t4, t5)
        end

        local v12 = table.create(#AchievementMeta)

        for v13, v14 in AchievementMeta do
            v12[v13] = v9(v14, v13 - 1, AchievementMeta)
        end

        local t7 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.7)
        }
        local t8 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 8),
                PaddingBottom = UDim.new(0, 8),
                PaddingLeft = UDim.new(0, 5),
                PaddingRight = UDim.new(0, 5)
            }),
            src.createElement("UIGridLayout", {
                FillDirectionMaxCells = 5,
                CellSize = UDim2.new(0.2, 0, 1, 0),
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center
            })
        }
        local v15 = #t8

        for v16, v17 in v12 do
            t8[v15 + v16] = v17
        end

        t3[v8 + 1] = src.createElement(Empty, t7, t8)

        local createFragment, t9, createElement, Button2, t10, v18, v19, v20

        if v2 then
            if AchievementId then
                createFragment = src.createFragment
                t9 = {}
                createElement = src.createElement
                Button2 = Button
                t10 = {
                    LayoutOrder = 99
                }
                t10.Size = UDim2.fromScale(1, 0.3)

                local v21 = v3

                function t10.OnClick() -- line: 172
                    -- upvalues: AchievementId (copy), v21 (copy), ClientStore (copy), default (copy)
                    if v21 then
                        return nil
                    end

                    default.Client:Get("ClaimAchievementRewards"):SendToServer({
                        id = AchievementId
                    })
                    ClientStore:dispatch({
                        type = "LobbyClaimAchievementRewards",
                        id = AchievementId
                    })
                end

                v18 = if v3 then "CLAIMED" else "CLAIM REWARDS"
                v20 = false
            else
                v19 = AchievementId
                v20 = true
            end
        elseif v3 then
            if AchievementId then
                createFragment = src.createFragment
                t9 = {}
                createElement = src.createElement
                Button2 = Button
                t10 = {
                    LayoutOrder = 99
                }
                t10.Size = UDim2.fromScale(1, 0.3)

                local v22 = v3

                v18 = "CLAIMED"
                v20 = false

                function t10.OnClick() -- line: 172
                    -- upvalues: AchievementId (copy), ClientStore (copy), default (copy), v22 (copy)
                    if v22 then
                        return nil
                    end

                    default.Client:Get("ClaimAchievementRewards"):SendToServer({
                        id = AchievementId
                    })
                    ClientStore:dispatch({
                        type = "LobbyClaimAchievementRewards",
                        id = AchievementId
                    })
                end
            else
                v19 = AchievementId
                v20 = true
            end
        else
            v19 = v3
            v20 = true
        end

        if not v20 then
            t10.Text = v18

            if v3 then
                t10.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            else
                t10.BackgroundColor3 = Theme.backgroundSuccess
            end

            t10.BackgroundTransparency = v3 and 0.5 or 0
            t10.CornerRadius = UDim.new(0, 10)
            t10.TextLabel = {
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
            }
            t9.ClaimRewardsButton = createElement(Button2, t10)
            v19 = createFragment(t9)
        end

        if v19 then
            t3[v8 + 2] = v19
        end

        AchievementMeta = src.createFragment({
            AchievementRewards = src.createElement("Frame", t2, t3)
        })
    end

    local t11 = {
        src.createElement("UISizeConstraint", {
            MinSize = Vector2.new(0, 100)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v23 = #t11

    if AchievementMeta then
        t11[v23 + 1] = AchievementMeta
    end

    return src.createFragment({
        SidebarBottom = src.createElement(Empty, t1, t11)
    })
end

return {
    AchievementsSidebarBottom = src2.new(src)(v1)
}
