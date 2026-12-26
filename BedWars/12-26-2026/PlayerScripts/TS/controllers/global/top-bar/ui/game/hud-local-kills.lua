-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local TopBarCard = RuntimeLib.import(script, script.Parent.Parent, "top-bar-card").TopBarCard
local TopBarTheme = RuntimeLib.import(script, script.Parent.Parent, "top-bar-theme").TopBarTheme

local function v1(p1, p2) -- line: 10
    -- upvalues: ColorUtil (copy), src (copy), BedwarsImageId (copy), TopBarCard (copy), TopBarTheme (copy)
    local _ = p2.useState

    return src.createElement(TopBarCard, {
        LayoutOrder = p1.LayoutOrder,
        Inline = p1.Inline
    }, {
        src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = BedwarsImageId.HUD_KILLS_ICON,
            Size = UDim2.fromOffset(20, 20),
            ImageColor3 = Color3.fromRGB(255, 11, 70)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 16,
            Text = tostring(p1.LocalKills),
            AutomaticSize = Enum.AutomaticSize.X,
            FontFace = TopBarTheme.fontFace,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextColor3 = ColorUtil.WHITE
        })
    })
end

local v3 = src2.new(src)(v1)

return {
    HudLocalKills = src3.connect(function(p3, p4) -- line: 36
        local t3 = {}

        for v4, v5 in p4 do
            t3[v4] = v5
        end

        local v6 = p3.Bedwars.kills[p4.LocalPlayerId]

        t3.LocalKills = if v6 == nil then 0 else v6

        return t3
    end)(v3)
}
