-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), images (copy)
    local _ = p2.useState
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.WinStreak = nil

    local t2 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = true,
        LayoutOrder = 3
    }

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    return src.createFragment({
        WinStreakCounter = src.createElement("Frame", t2, {
            WinStreakFire = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                LayoutOrder = 1,
                Image = images.ui.hud.streaks.winstreak,
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                ScaleType = Enum.ScaleType.Fit
            }),
            WinStreakValue = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                TextScaled = true,
                LayoutOrder = 2,
                TextStrokeTransparency = 0.5,
                AutoLocalize = false,
                Text = tostring(p1.WinStreak),
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.fromScale(0.5, 0.375),
                Size = UDim2.fromScale(0.8, 0.9),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
                TextXAlignment = Enum.TextXAlignment.Center
            })
        })
    })
end

return {
    NameTagWinStreak = src2.new(src)(v1)
}
