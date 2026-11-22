-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Padding, AudioManager = out.ColorUtil, out.DeviceUtil, out.Padding, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 12
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Padding (copy), AudioManager (copy), src (copy), GameSound (copy), Theme (copy)
    local _ = p2.useState
    local FrameProps = p1.FrameProps

    if FrameProps ~= nil then
        FrameProps = FrameProps.BackgroundColor3
    end

    if FrameProps == nil then
        FrameProps = Theme.backgroundPrimary
    end

    local v2 = (if DeviceUtil.isSmallScreen() then 70 else 80) * 0.8
    local t1 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromOffset(v2, v2),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local FrameProps2 = p1.FrameProps

    if FrameProps2 then
        for v3, v4 in FrameProps2 do
            t1[v3] = v4
        end
    end

    t1[src.Event.Activated] = function() -- line: 36
        -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_CLICK_2)
        p1.OnClick()
    end

    local t2 = {
        src.createElement(Padding, {
            Padding = UDim.new(0, 8)
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(1, 0)
        }),
        src.createElement("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new(FrameProps, Color3.fromRGB(76, 78, 132))
        }),
        src.createElement("ImageLabel", {
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = p1.Icon,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.7, 0.7),
            BackgroundColor3 = Color3.fromRGB(120, 123, 188)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    }
    local v5 = #t2
    local v6 = p1[src.Children]

    if v6 then
        for v7, v8 in v6 do
            if type(v7) == "number" then
                t2[v5 + v7] = v8
            else
                t2[v7] = v8
            end
        end
    end

    return src.createElement("ImageButton", t1, t2)
end

return {
    LobbyHudCircleButton = src2.new(src)(v1)
}
