-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ImageId, AudioManager = out.ImageId, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound

local function v1(p1, p2) -- line: 9
    -- upvalues: ImageId (copy), AudioManager (copy), src (copy), GameSound (copy)
    local _ = p2.useState
    local t1 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        [src.Event.Activated] = function() -- line: 14
            -- upvalues: p1 (copy), AudioManager (copy), GameSound (copy)
            p1.OnClick()
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    }
    local ButtonProps = p1.ButtonProps

    if ButtonProps then
        for v2, v3 in ButtonProps do
            t1[v2] = v3
        end
    end

    local t2 = {}
    local v4 = #t2
    local v5 = not p1.DisableAspectRatio and src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 1.853658536585366
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    local v6 = #t2

    t2[v6 + 1] = src.createElement("UICorner", {
        CornerRadius = UDim.new(0, 4)
    })
    t2[v6 + 2] = src.createElement("UIGradient", {
        Rotation = 90,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 123, 123)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 86, 86))
        })
    })
    t2[v6 + 3] = src.createElement("ImageLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 0.75),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Image = ImageId.X,
        ImageColor3 = Color3.fromRGB(52, 52, 52)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    })

    return src.createElement("ImageButton", t1, t2)
end

return {
    CloseButton = src2.new(src)(v1)
}
