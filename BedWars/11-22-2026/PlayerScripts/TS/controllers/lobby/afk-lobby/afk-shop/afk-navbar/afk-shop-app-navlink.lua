-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding = out.ColorUtil, out.Empty, out.Padding
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), src (copy), TweenService (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(false)
    local v4 = string.lower(p1.ActivePage) == string.lower(p1.Page)
    local v5 = src.createRef()

    useEffect(function() -- line: 17
        -- upvalues: v2 (copy), v5 (copy), v4 (copy), TweenService (copy)
        local v6 = v5:getValue()

        if not v6 or v4 then
            return nil
        end

        if v2 then
            TweenService:Create(v6, TweenInfo.new(0.25), {
                BackgroundTransparency = 0.75
            }):Play()
        else
            TweenService:Create(v6, TweenInfo.new(0.25), {
                BackgroundTransparency = v4 and 0.5 or 1
            }):Play()
        end
    end, { v2 })

    return src.createElement("ImageButton", {
        Size = UDim2.new(0, 70, 1, 0),
        Selectable = true,
        AutoButtonColor = false,
        BackgroundColor3 = ColorUtil.BLACK,
        BackgroundTransparency = v4 and 0.5 or 1,
        BorderSizePixel = 0,
        [src.Event.Activated] = function() -- line: 42
            -- upvalues: p1 (copy)
            p1.OnClick()
        end,
        [src.Event.MouseEnter] = function() -- line: 45
            -- upvalues: v3 (copy)
            v3(true)
        end,
        [src.Event.MouseLeave] = function() -- line: 48
            -- upvalues: v3 (copy)
            v3(false)
        end,
        [src.Ref] = v5
    }, {
        ButtonContent = src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement(Padding, {
                Padding = {
                    Top = 8,
                    Bottom = 6,
                    Left = 4,
                    Right = 4
                }
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                VerticalAlignment = "Center",
                HorizontalAlignment = "Center",
                Padding = UDim.new(0, 0.1)
            }),
            src.createElement("ImageLabel", {
                ScaleType = "Fit",
                SizeConstraint = "RelativeYY",
                ImageTransparency = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 0.4),
                Image = p1.Icon,
                ImageColor3 = p1.ThemeColor or Theme.textPrimary
            }),
            src.createElement("TextLabel", {
                TextScaled = true,
                RichText = true,
                Font = "Roboto",
                TextTransparency = 0,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(0.9, 0.5),
                Text = "<b>" .. p1.Text .. "</b>",
                TextColor3 = p1.ThemeColor or Theme.textPrimary
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 18
                })
            })
        }),
        BottomBorder = src.createElement("Frame", {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 2),
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            BackgroundColor3 = p1.ThemeColor or Theme.textPrimary,
            Transparency = v4 and 0 or 1
        })
    })
end

return {
    AfkShopAppNavlink = src2.new(src)(v1)
}
