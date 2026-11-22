-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager = out.ColorUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local SquareCheckBoxButton = RuntimeLib.import(script, script.Parent, "square-check-box-button").SquareCheckBoxButton

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), AudioManager (copy), src (copy), GameSound (copy), SquareCheckBoxButton (copy)
    local useState, _ = p2.useState, p2.useEffect
    local _, v2 = useState(false)
    local Checked = p1.Checked

    if Checked == nil then
        Checked = false
    end

    local v3, v4 = useState(Checked)
    local t1 = {}

    for v5, v6 in p1 do
        t1[v5] = v6
    end

    t1.Text = nil
    t1.Checked = nil
    t1.OnChecked = nil
    t1.UIListLayoutProps = nil
    t1[src.Children] = nil

    local t2 = {}

    for v7, v8 in t1 do
        t2[v7] = v8
    end

    t2.BackgroundTransparency = 1

    t2[src.Event.Activated] = function() -- line: 35
        -- upvalues: p1 (copy), v3 (copy), v4 (copy)
        v4(not v3)

        if p1.OnChecked then
            p1.OnChecked(not v3)
        end
    end

    t2[src.Event.MouseEnter] = function() -- line: 41
        -- upvalues: v2 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_HOVER)
        v2(true)
    end

    t2[src.Event.MouseLeave] = function() -- line: 45
        -- upvalues: v2 (copy)
        v2(false)
    end

    local t3 = {}
    local v9 = #t3
    local v10 = p1[src.Children]

    if v10 then
        for v11, v12 in v10 do
            if type(v11) == "number" then
                t3[v9 + v11] = v12
            else
                t3[v11] = v12
            end
        end
    end

    local v13 = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t5 = {}
    local v14 = #t5
    local t6 = {
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 2)
    }
    local UIListLayoutProps = p1.UIListLayoutProps

    if UIListLayoutProps then
        for v15, v16 in UIListLayoutProps do
            t6[v15] = v16
        end
    end

    t5[v14 + 1] = src.createElement("UIListLayout", t6)
    t5[v14 + 2] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.4, 1),
        LayoutOrder = p1.Text.TextMode == "LEFT" and 1 or 0
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        }),
        src.createElement(SquareCheckBoxButton, {
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            OnChecked = function(p3) -- OnChecked | line: 93
                -- upvalues: p1 (copy), v4 (copy)
                v4(not p3)

                if p1.OnChecked then
                    p1.OnChecked(not p3)
                end
            end,
            Checked = v3
        }, {
            src.createElement("UIStroke", {
                Transparency = 0.5,
                Thickness = 1,
                Color = ColorUtil.WHITE
            })
        })
    })
    t5[v14 + 3] = src.createElement(Empty, {
        Size = UDim2.fromScale(0.6, 1)
    }, {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            TextScaled = true,
            BackgroundTransparency = 1,
            TextTransparency = 0,
            Size = UDim2.fromScale(1, 1),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Text = p1.Text.Text,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = p1.Text.TextXAlignment or Enum.TextXAlignment.Center,
            TextYAlignment = Enum.TextYAlignment.Center,
            FontFace = Font.fromName("Roboto", if p1.Text.Bold then Enum.FontWeight.Bold else Enum.FontWeight.Regular),
            LayoutOrder = p1.Text.TextMode == "LEFT" and 0 or 1
        })
    })
    t3[v13 + 1] = src.createElement(Empty, t4, t5)

    return src.createElement("ImageButton", t2, t3)
end

return {
    SquareCheckBoxTextButton = src2.new(src)(v1)
}
