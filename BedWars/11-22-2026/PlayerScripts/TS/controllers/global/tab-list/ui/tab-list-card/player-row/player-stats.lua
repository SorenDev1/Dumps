-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil = out.ColorUtil, out.DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout

local function v1(p1, p2) -- line: 9
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), src (copy), tabListLayout (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(nil)

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v3 (copy)
        if p1.Eliminated == true then
            v3(true)
        end
    end, { p1.Eliminated })

    local t1 = {
        BorderSizePixel = 0,
        Size = UDim2.new(tabListLayout.columns.right.totalWidth, 0, 1, 0),
        BackgroundTransparency = tabListLayout.bgTransparency.playerRow,
        BackgroundColor3 = ColorUtil.hexColor(3750752)
    }
    local t2 = {}
    local _ = #t2
    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        TextXAlignment = Enum.TextXAlignment.Center
    }
    local Kills = p1.Kills

    if Kills == nil then
        Kills = 0
    end

    t3.Text = tostring(Kills)
    t3.TextTransparency = v2 and 0.5 or 0
    t3.FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
    t3.TextSize = DeviceUtil.isSmallScreen() and 13 or 16
    t3.TextColor3 = ColorUtil.WHITE
    t3.LayoutOrder = 1
    t2.KillsStat = src.createElement("TextLabel", t3)

    return src.createElement("Frame", t1, t2)
end

return {
    PlayerStats = src2.new(src)(v1)
}
