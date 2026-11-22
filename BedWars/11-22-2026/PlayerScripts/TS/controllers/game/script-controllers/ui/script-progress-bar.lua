-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 7
    -- upvalues: ProgressBar (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.data.current)
    local v4, v5 = useState(p1.data.text)
    local v6, v7 = useState(p1.data.max)
    local v8, v9 = useState(p1.data.color)

    useEffect(function() -- line: 14
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy)
        v3(p1.data.current)
        v7(p1.data.max)
        v9(p1.data.color)
        v5(p1.data.text)
    end, {})

    return src.createFragment({
        ScriptProgressBar = src.createElement(ProgressBar, {
            AcceptZero = true,
            Flip = false,
            AutoLocalize = false,
            AnchorPoint = if p1.centered then Vector2.new(0.5, 0) else Vector2.new(0, 0),
            Position = if p1.centered then UDim2.fromScale(0.5, p1.row * 0.25) elseif p1.alignment == "R" then UDim2.fromScale(0.5, (p1.row - 1) * 0.25) else UDim2.fromScale(0, (p1.row - 1) * 0.25),
            Size = UDim2.fromScale(0.5, 0.25),
            Progress = math.clamp(v2 / v6, 0, 1),
            BarColor = v8,
            BarBackgroundColor = Color3.fromRGB(0, 0, 0),
            Title = {
                text = v4 .. " " .. tostring((math.clamp(math.round(v2 / v6 * 100), 0, 100))) .. "%",
                color = Color3.fromRGB(255, 255, 255)
            }
        })
    })
end

return {
    ScriptProgressBar = src2.new(src)(v1)
}
