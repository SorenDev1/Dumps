-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty, StringUtil = out.ColorUtil, out.Empty, out.StringUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local PlayerLevelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player-level", "player-level-util").PlayerLevelUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, _) -- line: 12
    -- upvalues: ColorUtil (copy), Empty (copy), StringUtil (copy), src (copy), PlayerLevelUtil (copy), Theme (copy)
    local v2 = PlayerLevelUtil.levelSystem:getCurrExperienceProgression(p1.playerLevelTotalExperience, p1.playerLevel)
    local v3 = PlayerLevelUtil.levelSystem:getTotalExperienceForLevel(p1.playerLevel + 1) - PlayerLevelUtil.levelSystem:getTotalExperienceForLevel(p1.playerLevel)

    return src.createElement(Empty, {
        Size = UDim2.new(1, 0, 0, 50)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 8)
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 18,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextColor3 = PlayerLevelUtil.getLevelColor(p1.playerLevel),
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold),
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = "Player Level " .. tostring(p1.playerLevel)
        }),
        ProgressBar = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.7,
            LayoutOrder = 2,
            Size = UDim2.fromScale(1, 0.2),
            BackgroundColor3 = ColorUtil.BLACK
        }, {
            CurrProgress = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                ZIndex = 2,
                Size = UDim2.fromScale(v2 / v3, 1),
                BackgroundColor3 = Theme.mcGold
            }),
            TotalProgress = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.7,
                ZIndex = 1,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.BLACK
            })
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            TextSize = 15,
            LayoutOrder = 3,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto,
            TextXAlignment = Enum.TextXAlignment.Right,
            Text = StringUtil.roundNumber(v2, 0) .. " / " .. tostring(v3)
        })
    })
end

local v6 = src2.new(src)(v1)

return {
    LevelStats = src3.connect(function(p3, p4) -- line: 74
        local t5 = {}

        for v7, v8 in p4 do
            t5[v7] = v8
        end

        t5.playerLevel = p3.Bedwars.playerLevel
        t5.playerLevelTotalExperience = p3.Bedwars.playerLevelTotalExperience

        return t5
    end)(v6)
}
