-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, DeviceUtil = out.AutoSizedText, out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, UserInputService = services.Players, services.UserInputService
local SettingRow = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "components", "settings", "setting-row").SettingRow
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = nil
local v2

local function v3(p1, p2) -- line: 17
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), DeviceUtil (copy), src (copy), Players (copy), UserInputService (copy), SettingRow (copy), BedwarsImageId (copy), Theme (copy), v1 (ref), v2 (ref)
    local useEffect, useState = p2.useEffect, p2.useState
    local v4 = DeviceUtil.isSmallScreen()
    local v5, v6 = useState(false)
    local v7, v8 = useState(false)
    local v9 = useState({})
    local v10 = useState(src.createRef())
    local v11 = useState(src.createRef())
    local ControlWidth = p1.ControlWidth

    if not ControlWidth then
        ControlWidth = UDim.new(if v4 then 0.45 else 0, if v4 then 0 else 220)
    end

    local v12 = UDim2.new(1 - ControlWidth.Scale, -ControlWidth.Offset, 1, 0)
    local v13 = UDim2.new(ControlWidth.Scale, ControlWidth.Offset, 1, 0)
    local v14 = if v4 then 18 else 14
    local v15 = p1.Hint ~= nil or p1.DefaultValue ~= nil

    local function v16() -- line: 31
        -- upvalues: v6 (copy), v9 (copy), v1 (ref), v2 (ref)
        v6(false)

        if v1 == v9 then
            v1 = nil
            v2 = nil
        end
    end

    local function v17() -- line: 38
        -- upvalues: v5 (copy), v6 (copy), v9 (copy), v1 (ref), v2 (ref)
        if v5 then
            v6(false)

            if v1 == v9 then
                v1 = nil
                v2 = nil
            end

            return nil
        end

        local v18 = v2

        if v18 ~= nil then
            v18()
        end

        v1 = v9

        v2 = function() -- line: 48
            -- upvalues: v6 (copy)
            return v6(false)
        end

        v6(true)
    end

    local function v19() -- line: 53
        -- upvalues: v8 (copy), v9 (copy), v1 (ref), v2 (ref)
        if v1 ~= nil and v1 ~= v9 then
            local v20 = v2

            if v20 ~= nil then
                v20()
            end

            v1 = nil
            v2 = nil
        end

        v8(true)
    end

    local v21 = v11:getValue()
    local v22 = if v21 then v21.AbsolutePosition + Vector2.new(v21.AbsoluteSize.X + 12, v21.AbsoluteSize.Y / 2) else Vector2.zero
    local v23 = v5 or v7

    useEffect(function() -- line: 75
        -- upvalues: v4 (copy), v5 (copy), v6 (copy), v9 (copy), v10 (copy), UserInputService (copy), v1 (ref), v2 (ref)
        if v4 or not v5 then
            return nil
        end

        local connection = UserInputService.InputBegan:Connect(function(p3) -- line: 79
            -- upvalues: v6 (copy), v9 (copy), v10 (copy), v1 (ref), v2 (ref)
            if p3.UserInputType ~= Enum.UserInputType.MouseButton1 and p3.UserInputType ~= Enum.UserInputType.Touch then
                return nil
            end

            local v24 = v10:getValue()

            if v24 ~= nil then
                local v25 = Vector2.new(p3.Position.X, p3.Position.Y)
                local AbsolutePosition = v24.AbsolutePosition
                local v26 = AbsolutePosition + v24.AbsoluteSize

                if v25.X >= AbsolutePosition.X and v25.X <= v26.X and v25.Y >= AbsolutePosition.Y and v25.Y <= v26.Y then
                    return nil
                end
            end

            v6(false)

            if v1 == v9 then
                v1 = nil
                v2 = nil
            end
        end)

        return function() -- line: 95
            -- upvalues: connection (copy)
            return connection:Disconnect()
        end
    end, { v4, v5 })
    useEffect(function() -- line: 99
        -- upvalues: v9 (copy), v1 (ref), v2 (ref)
        return function() -- line: 100
            -- upvalues: v9 (copy), v1 (ref), v2 (ref)
            if v1 == v9 then
                v1 = nil
                v2 = nil
            end
        end
    end, {})

    local t1 = {
        BackgroundTransparency = 0.42,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = UDim2.new(1, 0, 0, v4 and 44 or 36),
        BackgroundColor3 = ColorUtil.BLACK
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v27, v28 in FrameProps do
            t1[v27] = v28
        end
    end

    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    }
    local v29 = #t2
    local t3 = {
        Name = p1.Name,
        LeftSize = v12,
        RightSize = v13,
        FrameProps = {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(1, 1)
        },
        ListLayoutPadding = p1.ListLayoutPadding,
        TextLabelProps = {
            TextScaled = false,
            TextWrapped = false,
            Size = UDim2.new(1, if v15 then -(v14 + 12) else 0, 1, 0),
            TextSize = v4 and 13 or 14,
            TextTruncate = Enum.TextTruncate.AtEnd
        }
    }
    local t5 = {}
    local v30 = #t5
    local v31 = p1[src.Children]

    if v31 then
        for v32, v33 in v31 do
            if type(v32) == "number" then
                t5[v30 + v32] = v33
            else
                t5[v32] = v33
            end
        end
    end

    t2[v29 + 1] = src.createElement(SettingRow, t3, t5)

    local v34 = v15 and src.createElement("TextButton", {
        [src.Ref] = v10,
        Size = v12,
        Text = "",
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        ZIndex = 2,
        [src.Event.Activated] = v17
    })

    if v34 then
        t2[v29 + 2] = v34
    end

    local v35 = #t2
    local v36 = v15 and src.createElement("ImageButton", {
        [src.Ref] = v11,
        Size = UDim2.fromOffset(v14, v14),
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(v12.X.Scale, v12.X.Offset - 8, 0.5, 0),
        BackgroundTransparency = 1,
        Image = BedwarsImageId.INFO_ICON,
        ImageColor3 = ColorUtil.WHITE,
        ImageTransparency = 0.35,
        AutoButtonColor = false,
        ZIndex = 3,
        [src.Event.Activated] = v17,
        [src.Event.MouseEnter] = v19,
        [src.Event.MouseLeave] = function() -- line: 182
            -- upvalues: v8 (copy)
            return v8(false)
        end
    })

    if v36 then
        t2[v35 + 1] = v36
    end

    local v37 = #t2
    local v38 = v5 and v15 and v4

    if v38 then
        local t7 = {
            target = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }
        local t8 = {}
        local v39 = #t8
        local t9 = {
            IgnoreGuiInset = true,
            ResetOnSpawn = false,
            DisplayOrder = 100002,
            ZIndexBehavior = "Sibling"
        }
        local t10 = {
            src.createElement("TextButton", {
                Size = UDim2.fromScale(1, 1),
                Text = "",
                BackgroundColor3 = ColorUtil.BLACK,
                BackgroundTransparency = 0.35,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                Modal = true,
                ZIndex = 1,
                [src.Event.Activated] = v16
            })
        }
        local v40 = #t10
        local t11 = {
            BackgroundTransparency = 0.08,
            BorderSizePixel = 0,
            Active = true,
            ZIndex = 2,
            Size = UDim2.new(0.75, 0, 0, 180),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundColor3 = Theme.backgroundTertiaryCard
        }
        local t12 = {
            src.createElement("UISizeConstraint", {
                MinSize = Vector2.new(280, 180),
                MaxSize = Vector2.new(440, 180)
            }),
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 6)
            }),
            src.createElement("UIStroke", {
                Transparency = 0.75,
                Thickness = 1,
                Color = Theme.textPrimary
            }),
            src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromOffset(18, 18),
                Position = UDim2.fromScale(0.07, 0.11),
                Image = BedwarsImageId.INFO_ICON,
                ImageColor3 = Theme.textPrimary
            }),
            src.createElement("TextLabel", {
                TextSize = 18,
                TextXAlignment = "Left",
                BackgroundTransparency = 1,
                ZIndex = 3,
                Size = UDim2.fromScale(0.72, 0.18),
                Position = UDim2.fromScale(0.15, 0.07),
                Text = p1.Name,
                Font = Enum.Font.SourceSansBold,
                TextColor3 = ColorUtil.WHITE
            })
        }
        local v41 = #t12
        local v42 = p1.Hint ~= nil and src.createElement("TextLabel", {
            TextSize = 15,
            TextTransparency = 0.15,
            TextWrapped = true,
            TextXAlignment = "Left",
            TextYAlignment = "Top",
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.86, 0.34),
            Position = UDim2.fromScale(0.07, 0.31),
            Text = p1.Hint,
            Font = Enum.Font.Roboto,
            TextColor3 = ColorUtil.WHITE
        })

        if v42 then
            t12[v41 + 1] = v42
        end

        local v43 = #t12
        local v44 = p1.DefaultValue ~= nil and src.createElement("TextLabel", {
            TextSize = 15,
            RichText = true,
            TextXAlignment = "Left",
            BackgroundTransparency = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(0.86, 0.12),
            Position = UDim2.fromScale(0.07, p1.Hint == nil and 0.31 or 0.66),
            Text = "Default: <b>" .. p1.DefaultValue .. "</b>",
            Font = Enum.Font.Roboto,
            TextColor3 = Theme.textPrimary
        })

        if v44 then
            t12[v43 + 1] = v44
        end

        t12[#t12 + 1] = src.createElement("TextButton", {
            Size = UDim2.fromScale(0.5, 0.2),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 0.92),
            Text = "CLOSE",
            Font = Enum.Font.SourceSansBold,
            TextSize = 15,
            TextColor3 = ColorUtil.WHITE,
            BackgroundColor3 = Theme.buttonPrimary,
            BorderSizePixel = 0,
            ZIndex = 3,
            [src.Event.Activated] = v16
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            })
        })
        t10[v40 + 1] = src.createElement("Frame", t11, t12)
        t8[v39 + 1] = src.createElement("ScreenGui", t9, t10)
        v38 = src.createElement(src.Portal, t7, t8)
    end

    if v38 then
        t2[v37 + 1] = v38
    end

    local v45 = #t2
    local v46 = v23 and v15 and not v4

    if v46 then
        local t14 = {
            target = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        }
        local t15 = {}
        local v47 = #t15
        local t16 = {
            ResetOnSpawn = false,
            DisplayOrder = 100002,
            ZIndexBehavior = "Sibling"
        }
        local t17 = {}
        local v48 = #t17
        local t18 = {
            BackgroundTransparency = 0.2,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromOffset(0, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromOffset(v22.X, v22.Y),
            BackgroundColor3 = ColorUtil.BLACK
        }
        local t19 = {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, 4)
            }),
            src.createElement("UIPadding", {
                PaddingTop = UDim.new(0, 10),
                PaddingBottom = UDim.new(0, 10),
                PaddingLeft = UDim.new(0, 10),
                PaddingRight = UDim.new(0, 10)
            }),
            src.createElement("UIListLayout", {
                Padding = UDim.new(0, 4)
            }),
            src.createElement(AutoSizedText, {
                TextSize = 15,
                LayoutOrder = 1,
                Text = p1.Name,
                Font = Enum.Font.SourceSansBold,
                Limits = Vector2.new(340, 40)
            })
        }
        local v49 = #t19
        local v50 = p1.Hint ~= nil and src.createElement(AutoSizedText, {
            TextSize = 14,
            LayoutOrder = 2,
            Text = p1.Hint,
            Font = Enum.Font.Roboto,
            Limits = Vector2.new(340, 72)
        })

        if v50 then
            t19[v49 + 1] = v50
        end

        local v51 = #t19
        local v52 = p1.DefaultValue ~= nil and src.createElement(AutoSizedText, {
            TextSize = 14,
            RichText = true,
            LayoutOrder = 3,
            Text = "Default: <b>" .. p1.DefaultValue .. "</b>",
            Font = Enum.Font.Roboto,
            Limits = Vector2.new(340, 40)
        })

        if v52 then
            t19[v51 + 1] = v52
        end

        t17[v48 + 1] = src.createElement("Frame", t18, t19)
        t15[v47 + 1] = src.createElement("ScreenGui", t16, t17)
        v46 = src.createElement(src.Portal, t14, t15)
    end

    if v46 then
        t2[v45 + 1] = v46
    end

    return src.createElement("Frame", t1, t2)
end

return {
    CompactSettingsRow = src2.new(src)(v3)
}
