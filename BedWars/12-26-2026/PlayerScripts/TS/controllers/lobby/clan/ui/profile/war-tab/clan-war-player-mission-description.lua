-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local getClanWarMissionDescription = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission-definition").getClanWarMissionDescription
local ClanWarMissionDefinitionConverter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "clan", "clan-war", "missions", "clan-war-mission-definition-converter").ClanWarMissionDefinitionConverter
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, _) -- line: 9
    -- upvalues: ColorUtil (copy), src (copy), getClanWarMissionDescription (copy), ClanWarMissionDefinitionConverter (copy), Theme (copy)
    local v2 = ClanWarMissionDefinitionConverter.fromMissionDto(p1.mission)
    local v3 = if v2 then getClanWarMissionDescription(v2) else p1.mission.metricType

    return src.createElement("Frame", {
        BorderSizePixel = 2,
        BackgroundTransparency = 0.8,
        Size = UDim2.new(0.95, 0, 0, 40),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.backgroundPrimary,
        LayoutOrder = p1.missionIndex
    }, {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            Padding = UDim.new(0, 6),
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 6),
            PaddingLeft = UDim.new(0, 12),
            PaddingBottom = UDim.new(0, 6)
        }),
        MissionDescription = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 20,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>" .. v3 .. "</b>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        }),
        MissionRequirements = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "Requires <b>" .. tostring(p1.mission.clanMembersRequired) .. "</b> or more clan members on your team.",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        }),
        MissionProgress = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "<b>" .. tostring((math.round((math.min(p1.mission.progressValue, p1.mission.completionValue))))) .. "</b> out of <b>" .. tostring(p1.mission.completionValue) .. "</b>",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        }),
        MissionWorth = src.createElement("Frame", {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(1, 0, 0, 20),
            AutomaticSize = Enum.AutomaticSize.Y
        }, {
            MissionWorth = src.createElement("TextLabel", {
                BackgroundTransparency = 1,
                RichText = true,
                TextSize = 14,
                Size = UDim2.new(1, 0, 0, 20),
                AutomaticSize = Enum.AutomaticSize.XY,
                Text = "Gives <b>+" .. tostring(p1.mission.completionScoreWorth) .. "</b> points towards this Clan War!",
                TextXAlignment = Enum.TextXAlignment.Left,
                TextColor3 = ColorUtil.WHITE,
                Font = Enum.Font.Roboto
            })
        })
    })
end

return {
    ClanWarPlayerMissionDescription = src2.new(src)(v1)
}
