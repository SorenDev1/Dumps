-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, Padding, AudioManager = out.ColorUtil, out.Empty, out.Padding, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), Padding (copy), AudioManager (copy), src (copy), GameSound (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = p1.ActiveBackgroundColor or ColorUtil.WHITE
    local t1 = {
        AutomaticSize = "XY",
        Size = UDim2.fromScale(0, 0),
        Position = UDim2.fromScale(0, 0.5),
        AnchorPoint = Vector2.new(0, 0.5)
    }
    local FrameProps = p1.FrameProps

    if FrameProps then
        for v3, v4 in FrameProps do
            t1[v3] = v4
        end
    end

    local t2 = {}
    local _ = #t2
    local NavButtons = p1.NavButtons

    local function v5(p3) -- line: 30
        -- upvalues: p1 (copy), v2 (copy), AudioManager (copy), src (copy), GameSound (copy)
        local v6 = p1.ActiveAppId == p3.Id

        return src.createElement("ImageButton", {
            Size = UDim2.new(0, 40, 0, 40),
            BackgroundColor3 = if v6 then v2 else Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.5,
            BorderSizePixel = 0,
            [src.Event.Activated] = function() -- line: 37
                -- upvalues: p3 (copy), p1 (copy), AudioManager (copy), GameSound (copy)
                if p1.ActiveAppId == p3.Id then
                    return nil
                end

                p1.SetActiveAppId(p3.Id)
                AudioManager:playAudio(GameSound.UI_CLICK_2)
                AudioManager:playAudio(GameSound.UI_OPEN_2)
            end,
            ZIndex = 2
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            }),
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            src.createElement("UIStroke", {
                Thickness = 2,
                Transparency = 0.5,
                Color = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UIGradient", {
                    Rotation = -90,
                    Transparency = NumberSequence.new({
                        NumberSequenceKeypoint.new(0, 0),
                        NumberSequenceKeypoint.new(0.5, 1),
                        NumberSequenceKeypoint.new(1, 1)
                    })
                })
            }),
            Icon = src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                ZIndex = 2,
                Size = UDim2.fromScale(0.8, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = p3.Icon
            }),
            Title = src.createElement("TextLabel", {
                TextScaled = true,
                TextXAlignment = "Center",
                BackgroundTransparency = 1,
                ZIndex = 2,
                Text = p3.Title,
                Size = UDim2.fromScale(1.25, 0.45),
                Position = UDim2.fromScale(0.5, 1.45),
                AnchorPoint = Vector2.new(0.5, 1),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.ExtraBold)
            })
        })
    end

    local v8 = table.create(#NavButtons)

    for v9, v10 in NavButtons do
        v8[v9] = v5(v10, v9 - 1, NavButtons)
    end

    local t5 = {
        AutomaticSize = "XY",
        Size = UDim2.fromScale(1, 0)
    }
    local t6 = {
        src.createElement(Padding, {
            Padding = {
                Top = 20,
                Bottom = 32,
                Horizontal = 16
            }
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            VerticalAlignment = "Center",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0, 32)
        })
    }
    local v11 = #t6

    for v12, v13 in v8 do
        t6[v11 + v12] = v13
    end

    t2.NavButtons = src.createElement(Empty, t5, t6)
    t2.Background = src.createElement("Frame", {
        BackgroundTransparency = 0.7,
        BorderSizePixel = 0,
        ZIndex = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.fromScale(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 3)
        })
    })

    return src.createFragment({
        Navbar = src.createElement(Empty, t1, t2)
    })
end

return {
    AppNavbarVertical = src2.new(src)(v1)
}
