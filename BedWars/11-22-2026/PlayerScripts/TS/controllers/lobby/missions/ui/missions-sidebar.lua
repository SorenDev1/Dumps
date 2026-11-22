-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ButtonComponent, ColorUtil, DeviceUtil, Empty = out.ButtonComponent, out.ColorUtil, out.DeviceUtil, out.Empty
local ImageId = out.ImageId
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsAppIds = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "types", "app-config").BedwarsAppIds
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local ConsumableType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "consumable", "consumable-types").ConsumableType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 21
    -- upvalues: Flamework (copy), ButtonComponent (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), ImageId (copy), KnitClient (copy), v1 (copy), src (copy), BedwarsAppIds (copy), BattlePassUtils (copy), ConsumableType (copy), BedwarsImageId (copy), default (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local _, v3 = useState(nil)
    local v4 = v1.entries(p1.ConsumablesReducer.inventory)

    local function v5(p3) -- line: 26
        -- upvalues: ConsumableType (copy)
        local _ = p3[1]

        return p3[2].consumable == ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET
    end

    local t1 = {}
    local n1 = 0

    for v6, v7 in v4 do
        local _ = v6 - 1
        local _ = v7[1]

        if v7[2].consumable == ConsumableType.AUTO_COMPLETE_DAILY_MISSION_TICKET == true then
            n1 += 1
            t1[n1] = v7
        end
    end

    local v8 = #t1
    local v9 = v1.entries(p1.ConsumablesReducer.inventory)

    local function v10(p4) -- line: 43
        -- upvalues: ConsumableType (copy)
        local _ = p4[1]

        return p4[2].consumable == ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET
    end

    local t2 = {}
    local n2 = 0

    for v11, v12 in v9 do
        local _ = v11 - 1
        local _ = v12[1]

        if v12[2].consumable == ConsumableType.AUTO_COMPLETE_WEEKLY_MISSION_TICKET == true then
            n2 += 1
            t2[n2] = v12
        end
    end

    local v13 = #t2

    useEffect(function() -- line: 59
        -- upvalues: v3 (copy), DeviceUtil (copy), KnitClient (copy), default (copy)
        if DeviceUtil.isHoarceKat() then
            return
        end

        KnitClient.Controllers.MissionsController:getMissionData():andThen(function(p5) -- line: 62
            -- upvalues: v3 (copy)
            v3(p5)
        end)

        local connection = default.Client:WaitFor("SetAllMissionData"):expect():Connect(function(p6) -- line: 67
            -- upvalues: v3 (copy)
            v3(p6.missionData)
        end)

        return function() -- line: 70
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        LayoutOrder = -1,
        Size = p1.Size,
        BackgroundColor3 = Theme.backgroundPrimary
    }
    local t5 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 5),
            PaddingLeft = UDim.new(0, DeviceUtil.isSmallScreen() and 0 or 5),
            PaddingRight = UDim.new(0, DeviceUtil.isSmallScreen() and 0 or 5)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.15, 0)
        })
    }
    local v15 = #t5
    local t6 = {
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0.5, 0)
    }
    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.1, 0)
        })
    }
    local v16 = #t7
    local t8 = {
        Size = UDim2.fromScale(1.05, 0.15)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        })
    }
    local v17 = #t9
    local t10 = {
        Size = UDim2.fromScale(0.2, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.1, 0)
        })
    }
    local v18 = #t11
    local t12 = {
        Size = UDim2.fromScale(1, 0.5)
    }
    local t13 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.2, 0)
        }),
        src.createElement("ImageLabel", {
            ScaleType = "Fit",
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.5, 1),
            Image = BedwarsImageId.MISSION_TICKET_DAILY
        })
    }
    local v19 = #t13
    local t14 = {
        Size = UDim2.fromScale(0.5, 1)
    }

    if v8 == nil then
        v8 = 0
    end

    t14.Text = "<b>" .. tostring(v8) .. "</b>"
    t14.TextColor3 = ColorUtil.WHITE
    t14.TextSize = 14
    t14.RichText = true
    t14.Font = Enum.Font.Roboto
    t14.BackgroundTransparency = 1
    t14.LayoutOrder = 2
    t14.TextXAlignment = Enum.TextXAlignment.Left
    t13[v19 + 1] = src.createElement("TextLabel", t14)
    t11[v18 + 1] = src.createElement(Empty, t12, t13)

    local t15 = {
        Size = UDim2.fromScale(1, 0.5)
    }
    local t16 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.2, 0)
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(0.5, 1)
        }, {
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                ZIndex = 11,
                Size = UDim2.fromScale(1, 1),
                Image = BedwarsImageId.MISSION_TICKET_WEEKLY
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                ZIndex = 10,
                Size = UDim2.fromScale(1.5, 1.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Image = BedwarsImageId.MISSION_TICKET_GLOW
            })
        })
    }
    local v20 = #t16
    local t17 = {
        Size = UDim2.fromScale(0.5, 1)
    }

    if v13 == nil then
        v13 = 0
    end

    t17.Text = "<b>" .. tostring(v13) .. "</b>"
    t17.TextColor3 = ColorUtil.WHITE
    t17.TextSize = 14
    t17.RichText = true
    t17.Font = Enum.Font.Roboto
    t17.BackgroundTransparency = 1
    t17.LayoutOrder = 2
    t17.TextXAlignment = Enum.TextXAlignment.Left
    t16[v20 + 1] = src.createElement("TextLabel", t17)
    t11[v18 + 2] = src.createElement(Empty, t15, t16)
    t9[v17 + 1] = src.createElement(Empty, t10, t11)
    t9[v17 + 2] = src.createElement(ButtonComponent, {
        Text = "USE MISSION TICKETS",
        TextScaled = true,
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.7, 1),
        BackgroundColor3 = if p1.TicketView then Theme.backgroundTertiary else Theme.backgroundPrimary,
        TextColor3 = ColorUtil.WHITE,
        OnClick = function() -- OnClick | line: 235
            -- upvalues: p1 (copy)
            p1.ChangeTicketView(not p1.TicketView)
        end
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.1, 0),
            PaddingRight = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0)
        })
    })
    t7[v16 + 1] = src.createElement(Empty, t8, t9)
    t7[v16 + 2] = src.createElement("ImageLabel", {
        ScaleType = "Fit",
        LayoutOrder = 1,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.5, 0.25),
        Image = BedwarsImageId.MISSION
    })
    t7[v16 + 3] = src.createElement("TextLabel", {
        Text = "Complete <b>daily</b> and <b>weekly</b> missions for Rewards",
        RichText = true,
        TextSize = 16,
        TextWrapped = true,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        Size = UDim2.new(DeviceUtil.isSmallScreen() and 0.9 or 0.85, 0, 0.15, 0),
        AutomaticSize = if DeviceUtil.isSmallScreen() then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto,
        TextScaled = not not DeviceUtil.isSmallScreen()
    })
    t7[v16 + 4] = src.createElement("Frame", {
        BackgroundTransparency = 0.6,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Size = UDim2.new(DeviceUtil.isSmallScreen() and 0.9 or 0.85, 0, 0.15, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = ColorUtil.BLACK
    }, {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 8),
            PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 2),
            PaddingRight = UDim.new(0, 2)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 5)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            Text = "<b>Daily Refresh:</b> 3pm PST\n<b>Weekly Refresh:</b> Fri 3pm PST",
            RichText = true,
            TextSize = 14,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        })
    })
    t5.MissionsInfo = src.createElement("Frame", t6, t7)

    local v24 = BattlePassUtils.isActiveBattlePass()

    if v24 then
        local t21 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0,
            LayoutOrder = 2,
            AnchorPoint = Vector2.new(0, 1),
            Position = UDim2.fromScale(0, 1),
            Size = UDim2.new(1, 0, 0.35, 0),
            BackgroundColor3 = Theme.backgroundPrimary
        }
        local t22 = {}
        local t24 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            }),
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Bottom,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Size = UDim2.new(0, 60, 0, 60),
                BackgroundColor3 = Theme.backgroundTertiary
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement("ImageLabel", {
                    ScaleType = "Fit",
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.fromScale(0.7, 0.7),
                    Image = ImageId.TICKET
                })
            }),
            src.createElement("TextLabel", {
                RichText = true,
                TextSize = 16,
                TextWrapped = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, DeviceUtil.isSmallScreen() and 32 or 16),
                AutomaticSize = if DeviceUtil.isSmallScreen() then Enum.AutomaticSize.None else Enum.AutomaticSize.Y,
                Text = if p1.BattlePassPaid then "<b>20% mission XP bonus <font color=\"" .. ColorUtil.richTextColor(ColorUtil.hexColor(2600544)) .. "\">ACTIVATED</font></b>" else "<b>Earn 20% more XP from missions & matches with the Battle Pass</b>",
                TextColor3 = Theme.textPrimary,
                TextYAlignment = Enum.TextYAlignment.Bottom,
                Font = Enum.Font.Roboto,
                TextScaled = not not DeviceUtil.isSmallScreen()
            })
        }

        for v29, v30 in t24 do
            t22[v29] = v30
        end

        local v31 = #t22
        local v32 = not p1.BattlePassPaid and BattlePassUtils.isActiveBattlePassPaid() and src.createElement(ButtonComponent, {
            TextSize = 14,
            Text = "BUY BATTLE PASS",
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = function() -- OnClick | line: 365
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.BattlePassController:promptBattlePassPurchase()
            end
        })

        if v32 then
            t22[v31 + 1] = v32
        end

        t22[#t22 + 1] = src.createElement(ButtonComponent, {
            TextSize = 14,
            Text = "VIEW REWARDS",
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.backgroundSecondary,
            OnClick = function() -- OnClick | line: 379
                -- upvalues: Flamework (copy), BedwarsAppIds (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp(BedwarsAppIds.BATTLEPASS, {})
            end
        })
        v24 = src.createFragment({
            BattlePassPerkInfo = src.createElement("Frame", t21, t22)
        })
    end

    if v24 then
        t5[v15 + 1] = v24
    end

    return src.createFragment({
        LeftWrapper = src.createElement("Frame", t3, t5)
    })
end

local v33 = src2.new(src)(v2)

return {
    MissionsSidebar = src3.connect(function(p7, p8) -- line: 395
        local t25 = {}

        for v34, v35 in p8 do
            t25[v34] = v35
        end

        t25.ConsumablesReducer = p7.Consumable

        return t25
    end)(v33)
}
