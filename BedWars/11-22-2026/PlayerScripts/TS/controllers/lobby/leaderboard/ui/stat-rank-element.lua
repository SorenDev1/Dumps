-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 6
    -- upvalues: Empty (copy), src (copy)
    local _ = p2.useState
    local t1 = {
        Size = UDim2.fromScale(0, 1),
        AutomaticSize = Enum.AutomaticSize.X,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6)
        })
    }
    local v2 = #t2
    local v3 = p1.StatRank.image ~= nil and src.createElement("ImageLabel", {
        ScaleType = "Fit",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, 24, 0, 24),
        Image = p1.StatRank.image
    })

    if v3 then
        t2[v2 + 1] = v3
    end

    t2[#t2 + 1] = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextSize = 14,
        LayoutOrder = 1,
        Text = p1.StatRank.rankName,
        AutomaticSize = Enum.AutomaticSize.XY,
        FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
        TextXAlignment = Enum.TextXAlignment.Right,
        TextColor3 = Color3.fromRGB(255, 255, 255)
    })

    return src.createElement(Empty, t1, t2)
end

return {
    StatRankElement = src2.new(src)(v1)
}
