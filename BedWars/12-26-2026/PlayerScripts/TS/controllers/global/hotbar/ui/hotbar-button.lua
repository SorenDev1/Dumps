-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, AudioManager = out.ColorUtil, out.Empty, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), AudioManager (copy), src (copy), TweenService (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local v2 = src.createRef()
    local t1 = {
        LayoutOrder = p1.LayoutOrder,
        Size = UDim2.fromScale(0.3, 0.5),
        BackgroundColor3 = p1.BackgroundColor or Theme.backgroundSecondary,
        BorderSizePixel = 0,
        [src.Event.MouseEnter] = function(_) -- line: 20
            -- upvalues: v2 (copy), TweenService (copy)
            local v3 = TweenService:Create(v2:getValue(), TweenInfo.new(0.12), {
                BackgroundTransparency = 0.9
            })

            v3:Play()
            v3:Cancel()
        end,
        [src.Event.MouseLeave] = function(_) -- line: 27
            -- upvalues: v2 (copy), TweenService (copy)
            local v4 = TweenService:Create(v2:getValue(), TweenInfo.new(0.12), {
                BackgroundTransparency = 1
            })

            v4:Play()
            v4:Cancel()
        end,
        [src.Event.MouseButton1Click] = function() -- line: 34
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_OPEN)
            p1.OnClick()
        end,
        AutoButtonColor = false
    }
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = p1.AspectRatio
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0.1, 0)
        }),
        src.createElement("Frame", {
            [src.Ref] = v2,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.WHITE,
            BackgroundTransparency = 1,
            BorderSizePixel = 0
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0.05, 0)
            })
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 1)
        }, {
            src.createElement("UIListLayout", {
                FillDirection = "Horizontal",
                VerticalAlignment = "Center"
            }),
            src.createElement(Empty, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.5, 0)
            }),
            src.createElement("ImageLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = p1.IconSize or UDim2.fromScale(0.6, 0.6),
                Image = p1.Icon
            }),
            src.createElement("TextLabel", {
                SizeConstraint = "RelativeYY",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                Text = p1.Text,
                Size = UDim2.fromScale(p1.AspectRatio - 0.5 - 0.6 - 0.2, 0.55),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextColor3 = p1.TextColor or ColorUtil.WHITE
            }),
            src.createElement(Empty, {
                SizeConstraint = "RelativeYY",
                Size = UDim2.fromScale(0.2, 0)
            })
        })
    }
    local v11 = #t5
    local v12 = p1[src.Children]

    if v12 then
        for v13, v14 in v12 do
            if type(v13) == "number" then
                t5[v11 + v13] = v14
            else
                t5[v13] = v14
            end
        end
    end

    return src.createElement("ImageButton", t1, t5)
end

return {
    HotbarButton = src2.new(src)(v1)
}
