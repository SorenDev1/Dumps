-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DividerComponent, Empty = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DividerComponent, out.Empty
local ScaleComponent, WidgetComponent = out.ScaleComponent, out.WidgetComponent
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-chat-tag-color")
local ChatTagColorDefinition, ClanChatTagColorOptions = v1.ChatTagColorDefinition, v1.ClanChatTagColorOptions
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, p2) -- line: 18
    -- upvalues: Flamework (copy), AutoCanvasScrollingFrame (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), ScaleComponent (copy), WidgetComponent (copy), KnitClient (copy), src (copy), ChatTagColorDefinition (copy), ClanChatTagColorOptions (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local myClan = p1.store.Clans.myClan

    if myClan ~= nil then
        myClan = myClan.tag
    end

    if myClan == nil then
        myClan = "CLAN"
    end

    local v3, v4 = useState(myClan)

    local function v5() -- line: 30
        -- upvalues: p1 (copy), v4 (copy)
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.tag
        end

        if myClan == nil then
            myClan = "CLAN"
        end

        v4(myClan)
    end

    local myClan2 = p1.store.Clans.myClan

    if myClan2 ~= nil then
        myClan2 = myClan2.tag
    end

    useEffect(v5, { myClan2 })

    local myClan3 = p1.store.Clans.myClan

    if myClan3 ~= nil then
        myClan3 = myClan3.chatTagColors
    end

    if myClan3 == nil then
        myClan3 = {}
    end

    local t1 = {}

    for _, v6 in myClan3 do
        local v7 = t1[v6.chatTagColorOption]

        if v7 == nil or v7 < v6.expiresAt then
            t1[v6.chatTagColorOption] = v6.expiresAt
        end
    end

    local t2 = {
        ClanChatTagColorOptions.Default
    }

    for _, v8 in myClan3 do
        local v9 = v8.chatTagColorOption ~= ClanChatTagColorOptions.Default

        if v9 then
            local chatTagColorOption = v8.chatTagColorOption

            v9 = table.find(t2, chatTagColorOption) == nil
        end

        if v9 then
            table.insert(t2, v8.chatTagColorOption)
        end
    end

    local function v10(p3) -- line: 77
        -- upvalues: t1 (copy), ChatTagColorDefinition (copy), ClanChatTagColorOptions (copy)
        local name = ChatTagColorDefinition[p3].name

        if p3 == ClanChatTagColorOptions.Default then
            return name
        end

        local v11 = t1[p3]

        if v11 == nil then
            return name
        end

        local v12 = v11 - os.time()

        if v12 <= 0 then
            return name .. " (expired)"
        end

        local function v13(p4) -- line: 92
            return tostring((math.round(p4 / 86400))) .. "d"
        end

        return name .. "\n(" .. (tostring((math.round(v12 / 86400))) .. "d") .. " left)"
    end

    local t3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = Theme.widgetSize
    }
    local t4 = {
        src.createElement(ScaleComponent, {
            MaximumSize = Vector2.new(Theme.widgetSize.X.Offset * 1.3, Theme.widgetSize.Y.Offset * 1.3),
            ScreenPadding = Vector2.new(24, 24)
        })
    }
    local v18 = #t4
    local t5 = {
        ClipsDescendents = false,
        Title = "Clan Profile",
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        OnClose = function() -- OnClose | line: 130
            -- upvalues: p1 (copy), Flamework (copy)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp(p1.AppId)
        end,
        ContentUIPadding = src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 0),
            PaddingBottom = UDim.new(0, 0),
            PaddingLeft = UDim.new(0, 0),
            PaddingRight = UDim.new(0, 0)
        })
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("TextLabel", {
            Text = "Select Clan Tag Color",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 0),
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        }),
        src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.new(0.85, 0, 0, 6)
        }, {
            src.createElement(DividerComponent, {
                Position = UDim2.fromOffset(0, -10)
            })
        })
    }
    local v19 = #t6

    local function v20(p5) -- line: 172
        -- upvalues: p1 (copy), v3 (copy), v10 (copy), Flamework (copy), ColorUtil (copy), KnitClient (copy), src (copy), ChatTagColorDefinition (copy), ClanChatTagColorOptions (copy)
        local v21 = ChatTagColorDefinition[p5]
        local t7 = {
            AutoButtonColor = false,
            BorderSizePixel = 0
        }
        local myClan = p1.store.Clans.myClan

        if myClan ~= nil then
            myClan = myClan.selectedChatTagColor
        end

        local v22 = os.time()

        t7.BackgroundColor3 = if (if not (myClan and v22 < myClan.expiresAt) then ClanChatTagColorOptions.Default else myClan.chatTagColorOption) == p5 then ColorUtil.brighten(Color3.fromRGB(35, 35, 40), 0.1) else Color3.fromRGB(35, 35, 40)

        t7[src.Event.MouseButton1Click] = function() -- line: 178
            -- upvalues: p5 (copy), p1 (copy), Flamework (copy), KnitClient (copy)
            if p1.store.Clans.myClanId == nil then
                return nil
            end

            KnitClient.Controllers.ClanController:selectClanChatTagColor(p1.store.Clans.myClanId, p5):andThen(function(p6) -- line: 183
                -- upvalues: Flamework (copy)
                if if p6 == nil then p6 else p6.success then
                    return
                end

                local v23 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController")
                local v24 = if p6 == nil then p6 else p6.errorMessage

                if v24 == nil then
                    v24 = "An unknown error occurred"
                end

                v23:sendErrorNotification({
                    message = v24
                })
            end)
        end

        t7.ClipsDescendants = true

        local t9 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 5)
            })
        }
        local v25 = #t9
        local myClan2 = p1.store.Clans.myClan

        if myClan2 ~= nil then
            myClan2 = myClan2.selectedChatTagColor
        end

        local v26 = os.time()
        local v27 = (if not (myClan2 and v26 < myClan2.expiresAt) then ClanChatTagColorOptions.Default else myClan2.chatTagColorOption) == p5 and src.createElement("UIStroke", {
            Thickness = 3,
            Color = ColorUtil.WHITE
        })

        if v27 then
            t9[v25 + 1] = v27
        end

        local v28 = #t9
        local t10 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        }
        local t11 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            })
        }
        local v29 = #t11
        local t12 = {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0.5, 0)
        }
        local t13 = {}
        local v30 = #t13
        local t14 = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 0.64),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5)
        }
        local t15 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 4)
            })
        }
        local v31 = #t15
        local v32 = v21.kind == "Gradient"

        if v32 then
            local t16 = {
                Color = v21.gradient
            }
            local rotation = v21.rotation

            t16.Rotation = if rotation == nil then 0 else rotation
            v32 = src.createElement("UIGradient", t16)
        end

        local t17 = {
            BackgroundTransparency = 1,
            TextSize = 20,
            LayoutOrder = 1,
            AutomaticSize = Enum.AutomaticSize.X,
            Size = UDim2.new(0, 0, 1, 0),
            Text = "[" .. v3 .. "]",
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextColor3 = if v21.kind == "Color" then v21.color else Color3.fromRGB(255, 255, 255),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center
        }
        local t18 = {}
        local v33 = #t18

        if v32 then
            t18[v33 + 1] = v32
        end

        t15[v31 + 1] = src.createElement("TextLabel", t17, t18)
        t13[v30 + 1] = src.createElement("Frame", t14, t15)
        t11[v29 + 1] = src.createElement("Frame", t12, t13)
        t11[v29 + 2] = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            TextScaled = true,
            RichText = true,
            LayoutOrder = 2,
            Size = UDim2.new(1, -8, 0.35, 0),
            Text = v10(p5),
            TextYAlignment = Enum.TextYAlignment.Top,
            FontFace = Font.new(Font.fromEnum(Enum.Font.Roboto).Family),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MinTextSize = 8,
                MaxTextSize = 14
            })
        })
        t9[v28 + 1] = src.createElement("Frame", t10, t11)

        return src.createElement("ImageButton", t7, t9)
    end

    local v35 = table.create(#t2)

    for v36, v37 in t2 do
        v35[v36] = v20(v37, v36 - 1, t2)
    end

    local t19 = {
        ScrollingFrameProps = {
            LayoutOrder = 3,
            Size = UDim2.fromScale(0.9, 0.75)
        }
    }
    local t20 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 4)
        }),
        src.createElement("UIGridLayout", {
            FillDirection = "Horizontal",
            FillDirectionMaxCells = 10,
            HorizontalAlignment = "Center",
            CellSize = UDim2.new(0.2, 0, 0, 80),
            CellPadding = UDim2.new(0, 10, 0, 10)
        })
    }
    local v38 = #t20

    for v39, v40 in v35 do
        t20[v38 + v39] = v40
    end

    t6[v19 + 1] = src.createElement(AutoCanvasScrollingFrame, t19, t20)
    t4[v18 + 1] = src.createElement(WidgetComponent, t5, t6)

    return src.createElement("Frame", t3, t4)
end

return {
    ClanTagSelectorWidget = src2.new(src)(v2)
}
