-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DividerComponent, Empty = out.ButtonComponent, out.ColorUtil, out.DividerComponent, out.Empty
local StringUtil = out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "upgrade", "clan-upgrade-meta")
local ClanUpgradeMeta, ClanUpgradeTypeMeta = v1.ClanUpgradeMeta, v1.ClanUpgradeTypeMeta
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 15
    -- upvalues: ButtonComponent (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), StringUtil (copy), src (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), Theme (copy)
    local _ = p2.useState
    local v3 = if p1.SelectedUpgrade then ClanUpgradeMeta[p1.SelectedUpgrade] else nil
    local v4 = if v3 then ClanUpgradeTypeMeta[if v3 == nil then v3 else v3.type] else nil
    local v6 = (if v4 == nil then v4 else v4.disabled) or (if v4 == nil then v4 else v4.tempDisabled)
    local NoUpgradePermission = p1.NoUpgradePermission
    local v7 = false
    local v8 = false

    if v3 then
        local v9 = p1.Clan.upgrades[if v3 == nil then v3 else v3.type]

        if v9 then
            v8 = ClanUpgradeMeta[v9].level >= v3.level
        end
    end

    local v10 = if v3 == nil then v3 else v3.currency
    local clanWarCoins

    if v10 == "ClanWarCoin" then
        clanWarCoins = p1.Clan.clanWarCoins

        if clanWarCoins == nil then
            clanWarCoins = 0
        end
    else
        clanWarCoins = p1.Clan.coins
    end

    local v11

    if v3 then
        if clanWarCoins < v3.cost then
            v7 = true
            v11 = true
        else
            v11 = false
        end

        local prerequisites = v3.prerequisites

        if prerequisites ~= nil then
            local v12 = true

            for v13, v14 in prerequisites do
                local _ = v13 - 1
                local v15 = ClanUpgradeMeta[v14]
                local v16 = p1.Clan.upgrades[v15.type]

                if not (v16 and ClanUpgradeMeta[v16].level >= v15.level) then
                    v12 = false
                    break
                end
            end

            prerequisites = v12
        end

        if v3.prerequisites and not prerequisites then
            v7 = true
            v11 = true
        end
    else
        v11 = false
    end

    local function v17(p3) -- line: 106
        -- upvalues: v3 (copy), v4 (copy), ColorUtil (copy), DividerComponent (copy), src (copy), Theme (copy)
        if not (v4 and v3) then
            return src.createFragment()
        end

        local createFragment = src.createFragment
        local t1 = {}
        local createElement = src.createElement
        local t2 = {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = p3.Size,
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local t3 = {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.06, 0),
                PaddingRight = UDim.new(0.06, 0)
            }),
            (src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }))
        }
        local v19 = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 24),
            Text = "<b>" .. v4.name .. " <font color=\"" .. ColorUtil.richTextColor(Theme.mcYellow) .. "\">Lv." .. tostring(v3.level) .. "</font></b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 24
            })
        })

        t3.UpgradeName = v19

        local v20 = src.createElement(DividerComponent, {
            LayoutOrder = 2,
            LengthScale = 0.85,
            Margin = 0
        })

        t3 = {
            UpgradeName = v19,
            t3[1],
            t3[2],
            v20
        }
        t3.UpgradeDescription = src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 32),
            Text = "<b>" .. v3.description .. "</b>",
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })
        t1.Header = createElement("Frame", t2, t3)

        return createFragment(t1)
    end

    local function v21(p4) -- line: 164
        -- upvalues: v3 (copy), v4 (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), src (copy)
        if not (v4 and v3) then
            return src.createFragment()
        end

        local t5 = {
            LayoutOrder = 2,
            Size = p4.Size
        }
        local t6 = {
            (src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder"
            }))
        }
        local v22 = src.createElement("TextLabel", {
            AutomaticSize = "XY",
            SizeConstraint = "RelativeXY",
            Text = "<b>Rewards</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })

        t6.RewardTitle = v22

        local createElement = src.createElement
        local t7 = {
            LayoutOrder = 2,
            Margin = 0
        }

        t6 = {
            RewardTitle = v22,
            t6[1],
            createElement(DividerComponent, t7)
        }

        local v23 = #t6
        local rewards = v3.rewards

        local function v24(p5) -- line: 203
            -- upvalues: ColorUtil (copy), src (copy)
            return src.createFragment({
                Reward = src.createElement("TextLabel", {
                    TextScaled = true,
                    RichText = true,
                    Font = "Roboto",
                    TextXAlignment = "Left",
                    TextTransparency = 0.2,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 16),
                    Text = "<b>• " .. p5 .. "</b>",
                    TextColor3 = ColorUtil.WHITE
                }, {
                    src.createElement("UITextSizeConstraint", {
                        MaxTextSize = 16
                    })
                })
            })
        end

        local v25 = table.create(#rewards)

        for v26, v27 in rewards do
            v25[v26] = v24(v27, v26 - 1, rewards)
        end

        local t8 = {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0.7, 0)
        }
        local t9 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                Padding = UDim.new(0.05, 0)
            })
        }
        local v28 = #t9

        for v29, v30 in v25 do
            t9[v28 + v29] = v30
        end

        t6[v23 + 1] = src.createElement(Empty, t8, t9)

        return src.createFragment({
            Rewards = src.createElement(Empty, t5, t6)
        })
    end

    local function v31(p6) -- line: 249
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), src (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), Theme (copy)
        if not (v4 and v3) then
            return src.createFragment()
        end

        local t10 = {
            LayoutOrder = 3,
            Size = p6.Size
        }
        local t11 = {
            (src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                HorizontalAlignment = "Left",
                SortOrder = "LayoutOrder"
            }))
        }
        local v32 = src.createElement("TextLabel", {
            AutomaticSize = "XY",
            SizeConstraint = "RelativeXY",
            Text = "<b>Prerequisites</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0, 0),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 16
            })
        })

        t11.PreReqTitle = v32

        local createElement = src.createElement
        local t12 = {
            LayoutOrder = 2,
            Margin = 0
        }

        t11 = {
            PreReqTitle = v32,
            t11[1],
            createElement(DividerComponent, t12)
        }

        local v33 = #t11
        local prerequisites = v3.prerequisites

        if prerequisites ~= nil then
            local function v34(p7) -- line: 289
                -- upvalues: p1 (copy), ColorUtil (copy), src (copy), ClanUpgradeMeta (copy), ClanUpgradeTypeMeta (copy), Theme (copy)
                local v35 = ClanUpgradeMeta[p7]
                local v36 = ClanUpgradeTypeMeta[v35.type]
                local v37 = p1.Clan.upgrades[v35.type]
                local v38 = not not (v37 and ClanUpgradeMeta[v37].level >= v35.level)

                return src.createFragment({
                    PreReqEntry = src.createElement("TextLabel", {
                        TextScaled = true,
                        RichText = true,
                        Font = "Roboto",
                        TextXAlignment = "Left",
                        BackgroundTransparency = 1,
                        Size = UDim2.new(1, 0, 0, 16),
                        Text = "<b>• " .. v36.name .. " Lv." .. tostring(v35.level) .. "</b>" .. (if v38 then "<font color=\"" .. ColorUtil.richTextColor(Theme.mcGreen) .. "\">  (Completed)</font>" else "<font color=\"" .. ColorUtil.richTextColor(Theme.mcRed) .. "\">  (Not Completed)</font>"),
                        TextColor3 = ColorUtil.WHITE,
                        TextTransparency = v38 and 0 or 0.2
                    }, {
                        src.createElement("UITextSizeConstraint", {
                            MaxTextSize = 16
                        })
                    })
                })
            end

            local v39 = table.create(#prerequisites)

            for v40, v41 in prerequisites do
                v39[v40] = v34(v41, v40 - 1, prerequisites)
            end

            prerequisites = v39
        end

        local t15 = {
            LayoutOrder = 3,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0.7, 0)
        }
        local t16 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                Padding = UDim.new(0.05, 0)
            })
        }
        local v42 = #t16

        if prerequisites then
            for v43, v44 in prerequisites do
                t16[v42 + v43] = v44
            end
        end

        t11[v33 + 1] = src.createElement(Empty, t15, t16)

        return src.createFragment({
            PreReqs = src.createElement(Empty, t10, t11)
        })
    end

    local v45

    if v3 and v4 then
        local t17 = {
            src.createElement(v17, {
                Size = UDim2.fromScale(1, 0.3)
            })
        }
        local _ = #t17
        local t18 = {
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0, 0.3),
            Size = UDim2.fromScale(1, 0.7)
        }
        local t19 = {
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0.05, 0),
                PaddingBottom = UDim.new(0.05, 0),
                PaddingLeft = UDim.new(0.06, 0),
                PaddingRight = UDim.new(0.06, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            })
        }
        local v46 = #t19
        local t20 = {
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.8)
        }
        local t21 = {
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Top",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0.05, 0)
            }),
            v3.rewards and src.createElement(v21, {
                Size = UDim2.fromScale(1, 0.45)
            })
        }
        local v49 = #t21
        local v50 = v3.prerequisites and src.createElement(v31, {
            Size = UDim2.fromScale(1, 0.45)
        })

        if v50 then
            t21[v49 + 1] = v50
        end

        t19.Body = src.createElement(Empty, t20, t21)

        local v51 = v46 + 1

        if v8 then
            t19[v51] = src.createElement(ButtonComponent, {
                Disabled = true,
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.fromScale(1, 0.15),
                BackgroundColor3 = Theme.backgroundPrimary,
                Text = "Purchased" .. (v3.nextUpgrade and "" or " - Max Level Reached"),
                OnClick = function() -- OnClick | line: 424
                end
            })
        else
            t19[v51] = src.createElement(ButtonComponent, {
                LayoutOrder = 2,
                AnchorPoint = Vector2.new(0.5, 1),
                Position = UDim2.fromScale(0.5, 1),
                Size = UDim2.fromScale(1, 0.15),
                Text = (if v6 then "(Temporarily Disabled)" elseif NoUpgradePermission then "(Insufficient Permission)" else "") .. " " .. StringUtil.formatNumberWithCommas(v3.cost) .. " " .. (v3.currency == "ClanCoin" and "coins" or "war crystals"),
                BackgroundColor3 = if v11 then Theme.backgroundError else Theme.backgroundSuccess,
                OnClick = function() -- OnClick | line: 408
                    -- upvalues: p1 (copy), v7 (ref)
                    if v7 or p1.Loading then
                        return nil
                    end

                    p1.OnUpgrade()
                end,
                Disabled = v6 or NoUpgradePermission,
                Loading = p1.Loading
            })
        end

        t17.Content = src.createFragment({
            Content = src.createElement(Empty, t18, t19)
        })
        v45 = src.createFragment(t17)
    else
        v45 = src.createElement("TextLabel", {
            Text = "<b><font transparency=\"0.3\" size=\"16\">Select an upgrade from the list on the left</font></b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Center",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 1),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    end

    local t24 = {
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(0.6, 0, 1, 0),
        BackgroundColor3 = Theme.backgroundTertiary
    }
    local t25 = {}

    t25[#t25 + 1] = v45

    return src.createFragment({
        UpgradeDetails = src.createElement("Frame", t24, t25)
    })
end

return {
    ClanProfileUpgradeDetails = src2.new(src)(v2)
}
