-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: DeviceUtil (copy), src (copy)
    local _ = p2.useState
    local v2 = DeviceUtil.isSmallScreen()
    local t1 = {}

    for v3, v4 in p1 do
        t1[v3] = v4
    end

    t1.Selected = nil
    t1.OnClick = nil

    local t2 = {}

    for v5, v6 in t1 do
        t2[v5] = v6
    end

    t2.TextXAlignment = Enum.TextXAlignment.Center
    t2.TextYAlignment = Enum.TextYAlignment.Center
    t2.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t2.BackgroundTransparency = p1.Selected and 0.5 or 0.7
    t2.FontSize = if v2 then Enum.FontSize.Size14 else Enum.FontSize.Size18
    t2.TextTransparency = 0

    t2[src.Event.MouseButton1Click] = function() -- line: 26
        -- upvalues: p1 (copy)
        if p1.OnClick then
            p1.OnClick()
        end
    end

    return src.createElement("TextButton", t2, {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 2)
        })
    })
end

return {
    CustomMatchTabButton = src2.new(src)(v1)
}
