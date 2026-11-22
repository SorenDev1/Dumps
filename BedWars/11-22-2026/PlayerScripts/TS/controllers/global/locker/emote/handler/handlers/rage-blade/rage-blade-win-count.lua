-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1) -- line: 5
    -- upvalues: src (copy)
    return src.createFragment({
        RageBladeEmoteGui = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(1.5, 0.4, 0),
            Size = UDim2.fromScale(6, 3),
            Adornee = p1.Adornee
        }, {
            WinCount = src.createElement("TextLabel", {
                TextXAlignment = "Center",
                TextYAlignment = "Center",
                TextStrokeTransparency = 0,
                RichText = true,
                TextScaled = true,
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Text = "🔥" .. tostring(p1.WinCount),
                Font = Enum.Font.Roboto,
                Size = UDim2.fromScale(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
                TextColor3 = Color3.fromRGB(237, 82, 26)
            })
        })
    })
end

return {
    RageBladeWinCount = src2.new(src)(v1)
}
