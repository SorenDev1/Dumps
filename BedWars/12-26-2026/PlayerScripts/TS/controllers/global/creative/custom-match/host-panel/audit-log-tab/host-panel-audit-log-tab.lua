-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, Checkbox, ColorUtil, DividerComponent = out.AutoCanvasScrollingFrame, out.Checkbox, out.ColorUtil, out.DividerComponent
local Empty = out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "components", "bw-player-render")
local BWPlayerRender, PlayerRenderFallbackMode = v2.BWPlayerRender, v2.PlayerRenderFallbackMode
local AuditTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "host-panel", "host-panel-settings.dto").AuditTag
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v3() -- line: 18
    -- upvalues: v1 (copy), AuditTag (copy)
    local v4 = v1.values(AuditTag)

    local function v5(p1, p2) -- line: 20
        p1[p2] = true

        return p1
    end

    local t1 = {}

    for i = 1, #v4 do
        local v6 = v4[i]
        local _ = i - 1

        t1[v6] = true
    end

    return t1
end

local function v7(p3, p4) -- line: 33
    -- upvalues: AutoCanvasScrollingFrame (copy), Checkbox (copy), ColorUtil (copy), DividerComponent (copy), Empty (copy), v1 (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy), AuditTag (copy), Theme (copy), v3 (copy)
    local v8, v9 = p4.useState((v3()))

    local function v10(p5) -- line: 36
        -- upvalues: AuditTag (copy)
        if p5 == AuditTag.COMMAND then
            return Color3.fromRGB(61, 145, 255)
        end

        if p5 == AuditTag.HOST_PANEL then
            return Color3.fromRGB(255, 125, 69)
        end

        return Color3.fromRGB(0, 0, 0)
    end

    local t2 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v11 = #t3
    local t4 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.075)
    }
    local t5 = {
        TabTitle = src.createElement("TextLabel", {
            AutomaticSize = "X",
            Text = "<b>AUDIT LOG</b>",
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.2, 1),
            TextColor3 = Theme.textPrimary
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 20
            })
        })
    }
    local _ = #t5
    local v12 = v1.values(AuditTag)

    local function v13(p6, p7) -- line: 86
        -- upvalues: v8 (copy), v9 (copy), Checkbox (copy), src (copy)
        return src.createElement(Checkbox, {
            AspectRatio = 3,
            Size = UDim2.fromScale(0.15, 0.75),
            Value = v8[p6],
            SetValue = function(p8) -- SetValue | line: 90
                -- upvalues: p6 (copy), v8 (copy), v9 (copy)
                local t7 = {}

                for v14, v15 in v8 do
                    t7[v14] = v15
                end

                t7[p6] = p8
                v9(t7)
            end,
            Text = "<b>" .. string.gsub(string.upper(p6), "_", " ") .. "</b>",
            LayoutOrder = p7 + 2
        })
    end

    local v17 = table.create(#v12)

    for v18, v19 in v12 do
        v17[v18] = v13(v19, v18 - 1, v12)
    end

    local t8 = {
        Position = UDim2.fromScale(0.2, 0),
        Size = UDim2.fromScale(0.8, 1)
    }
    local t9 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Right",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v20 = #t9

    for v21, v22 in v17 do
        t9[v20 + v21] = v22
    end

    t5.TagFilters = src.createElement(Empty, t8, t9)
    t3.Header = src.createElement(Empty, t4, t5)
    t3[v11 + 1] = src.createElement(DividerComponent, {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 1),
        BarColor = {
            Transparency = 0.9
        }
    })

    local t10 = {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0.925, -12)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Left",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 2)
        }),
        Columns = src.createElement(Empty, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.065)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.025, 0),
                PaddingRight = UDim.new(0.025, 0)
            }),
            src.createElement("TextLabel", {
                Text = "Time",
                TextXAlignment = "Left",
                TextTransparency = 0.3,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(0.075, 0, 0.5, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                Text = "Operation",
                TextXAlignment = "Left",
                TextTransparency = 0.3,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0.525, 0, 0.5, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                Text = "Tag",
                TextXAlignment = "Left",
                TextTransparency = 0.3,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(0.075, 0, 0.5, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement("TextLabel", {
                Text = "Executor",
                TextXAlignment = "Left",
                TextTransparency = 0.3,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 3,
                Size = UDim2.new(0.225, 0, 0.5, 0),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = ColorUtil.WHITE
            })
        })
    }
    local v23 = #t11
    local AuditLog = p3.AuditLog
    local t12 = {}
    local n1 = 0

    for v24, v25 in AuditLog do
        local _ = v24 - 1

        if v8[v25.tag] == true then
            n1 += 1
            t12[n1] = v25
        end
    end

    local function v26(p9, p10) -- line: 222
        -- upvalues: v10 (copy), ColorUtil (copy), Empty (copy), src (copy), BWPlayerRender (copy), PlayerRenderFallbackMode (copy)
        local executor = p9.executor

        if executor then
            local t13 = {
                LayoutOrder = 4,
                Size = UDim2.fromScale(0.225, 1)
            }
            local t14 = {
                src.createElement("UIListLayout", {
                    FillDirection = "Horizontal",
                    HorizontalAlignment = "Left",
                    VerticalAlignment = "Center",
                    SortOrder = "LayoutOrder",
                    Padding = UDim.new(0, 4)
                }),
                src.createElement(BWPlayerRender, {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    LayoutOrder = 2,
                    ZIndex = 20,
                    FallbackMode = PlayerRenderFallbackMode.KIT,
                    Size = UDim2.new(1, 0, 0.6, 0),
                    PlayerUserId = p9.executor.userId
                }, {
                    src.createElement("UICorner", {
                        CornerRadius = UDim.new(1, 0)
                    }),
                    src.createElement("UIAspectRatioConstraint", {
                        AspectRatio = 1
                    })
                })
            }
            local _ = #t14
            local t15 = {
                Size = UDim2.new(0.7, 0, 0.5, 0)
            }
            local executor2 = p9.executor

            t15.Text = if executor2 ~= nil then executor2.displayName else executor2
            t15.TextXAlignment = "Left"
            t15.FontFace = Font.fromName("Roboto", Enum.FontWeight.Medium)
            t15.TextColor3 = ColorUtil.WHITE
            t15.TextScaled = true
            t15.BackgroundTransparency = 1
            t15.LayoutOrder = 3
            t14.Executor = src.createElement("TextLabel", t15)
            executor = src.createFragment({
                Executor = src.createElement(Empty, t13, t14)
            })
        end

        local t16 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 25),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = p10 % 2 == 0 and 1 or 0.9,
            LayoutOrder = p9.time
        }
        local t17 = {
            src.createElement("UIPadding", {
                PaddingLeft = UDim.new(0.025, 0),
                PaddingRight = UDim.new(0.025, 0)
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                HorizontalAlignment = "Left",
                VerticalAlignment = "Center",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 6)
            }),
            Time = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                TextTransparency = 0.3,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = UDim2.new(0.075, 0, 0.5, 0),
                Text = DateTime.fromUnixTimestamp(p9.time):FormatLocalTime("LTS", "en-us"),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                TextColor3 = ColorUtil.WHITE
            }),
            Change = src.createElement("TextLabel", {
                TextXAlignment = "Left",
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0.525, 0, 0.5, 0),
                Text = p9.message,
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Regular),
                TextColor3 = ColorUtil.WHITE
            }),
            Tag = src.createElement("Frame", {
                BackgroundTransparency = 0.3,
                BorderSizePixel = 1,
                LayoutOrder = 3,
                Size = UDim2.new(0.075, 0, 0.5, 0),
                BackgroundColor3 = v10(p9.tag)
            }, {
                Tag = src.createElement("TextLabel", {
                    TextXAlignment = "Center",
                    TextYAlignment = "Center",
                    TextScaled = true,
                    BackgroundTransparency = 1,
                    Size = UDim2.new(0.8, 0, 0.7, 0),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = string.gsub(string.upper(p9.tag), "_", " "),
                    FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                    TextColor3 = ColorUtil.WHITE
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                })
            })
        }
        local v27 = #t17

        if executor then
            t17[v27 + 1] = executor
        end

        return src.createFragment({
            ["AuditEntry_" .. tostring(p9.time)] = src.createElement("Frame", t16, t17)
        })
    end

    local v29 = table.create(#t12)

    for v30, v31 in t12 do
        v29[v30] = v26(v31, v30 - 1, t12)
    end

    local t19 = {
        ScrollingFrameProps = {
            LayoutOrder = 3,
            BackgroundTransparency = 0.9,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0.92, -4),
            BackgroundColor3 = ColorUtil.BLACK
        }
    }
    local t20 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            HorizontalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 0)
        })
    }
    local v32 = #t20

    for v33, v34 in v29 do
        t20[v32 + v33] = v34
    end

    t11[v23 + 1] = src.createElement(AutoCanvasScrollingFrame, t19, t20)
    t3.Content = src.createElement(Empty, t10, t11)

    return src.createElement(Empty, t2, t3)
end

local v35 = src2.new(src)(v7)

return {
    HostPanelAuditLogTab = src3.connect(function(p11, p12) -- line: 380
        local t21 = {}

        for v36, v37 in p12 do
            t21[v36] = v37
        end

        t21.AuditLog = p11.CustomMatch.hostPanelAuditLog

        return t21
    end)(v35)
}
