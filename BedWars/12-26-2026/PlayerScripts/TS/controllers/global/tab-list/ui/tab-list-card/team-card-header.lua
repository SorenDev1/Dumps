-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DeviceUtil, Empty = out.ColorUtil, out.DeviceUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local getQueueMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta").getQueueMeta
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local tabListLayout = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "tab-list", "tab-list-config").tabListLayout
local TeamUpgradeDisplay = RuntimeLib.import(script, script.Parent, "team-upgrade-display").TeamUpgradeDisplay

local function v1(p1, p2) -- line: 16
    -- upvalues: ColorUtil (copy), DeviceUtil (copy), Empty (copy), src (copy), BedPlatingUtil (copy), BedwarsImageId (copy), tabListLayout (copy), TeamUpgradeDisplay (copy)
    local _ = p2.useState
    local v2 = if DeviceUtil.isSmallScreen() then 13 else 16
    local v3 = p1.Team.name .. " Team"
    local createElement = src.createElement
    local t1 = {
        AutomaticSize = "Y",
        Size = UDim2.new(1, 0, 0, 0)
    }
    local v4 = src.createElement("UISizeConstraint", {
        MaxSize = tabListLayout.maxRowSize,
        MinSize = Vector2.new(0, 0)
    })
    local createElement2 = src.createElement
    local t2 = {
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = p1.Team.color,
        BackgroundTransparency = tabListLayout.bgTransparency.cardHeader
    }
    local v5 = src.createElement("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8)
    })
    local v6 = src.createElement("UIPadding", {
        PaddingTop = UDim.new(0, 0),
        PaddingBottom = UDim.new(0, 0),
        PaddingLeft = UDim.new(0, 10),
        PaddingRight = UDim.new(0, 10)
    })
    local v7 = src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        TextXAlignment = "Left",
        RichText = true,
        LayoutOrder = 1,
        Size = UDim2.fromScale(0.42, 1),
        Text = "<b>" .. v3 .. "</b>",
        Font = Enum.Font.Roboto,
        TextSize = v2,
        TextColor3 = ColorUtil.WHITE
    })
    local createElement3 = src.createElement
    local t3 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ZIndex = 61,
        LayoutOrder = 2,
        Size = UDim2.fromScale(0.07, 0.9),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }
    local v8 = if p1.TeamBedStatus == BedPlatingUtil.BedStatus.BED_PLATING_ACTIVE then BedwarsImageId.BED_PLATING_ACTIVE_ICON elseif p1.TeamBedStatus == BedPlatingUtil.BedStatus.BED_ALIVE then BedwarsImageId.BED_ALIVE_ICON else BedwarsImageId.BED_BROKEN_ICON
    local t4 = {
        v5,
        v6
    }

    t4.TeamName = v7
    t3.Image = v8
    t3.ImageColor3 = ColorUtil.WHITE

    local v9 = createElement3("ImageLabel", t3)

    t4.BedStatusIcon = v9

    local createElement4 = src.createElement
    local t5 = {
        LayoutOrder = 3,
        Size = UDim2.fromScale(0.48, 1)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder
        }),
        src.createElement(TeamUpgradeDisplay, {
            Team = p1.Team,
            FrameProps = {
                LayoutOrder = 3,
                Size = UDim2.fromScale(0.8, 0.95)
            }
        }),
        src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Text = "<b>Kills</b>",
            RichText = true,
            LayoutOrder = 4,
            Size = UDim2.fromScale(0.2, 0.95),
            TextXAlignment = Enum.TextXAlignment.Center,
            Font = Enum.Font.Roboto,
            TextSize = v2,
            TextColor3 = ColorUtil.WHITE
        })
    }

    return createElement(Empty, t1, {
        v4,
        createElement2("Frame", t2, {
            TeamName = v7,
            BedStatusIcon = v9,
            t4[1],
            t4[2],
            createElement4(Empty, t5, t6)
        })
    })
end

local v10 = src2.new(src)(v1)

return {
    TabListTeamHeader = src3.connect(function(p3, p4) -- line: 104
        -- upvalues: GameType (copy), getQueueMeta (copy)
        local t7 = {}
        local v11 = #t7

        for v12, v13 in p4.Team.members do
            v11 += 1
            t7[v11] = { v12, v13 }
        end

        local n1 = 0

        for i = 1, #t7 do
            local v15 = t7[i]
            local _ = i - 1
            local _ = v15[1]
            local v16 = v15[2]

            if not p3.Bedwars.finalDeaths[v16.userId] then
                n1 += 1
            end
        end

        local BEDWARS = GameType.BEDWARS
        local queueType = p3.Game.queueType

        if queueType then
            if not getQueueMeta(queueType).disableTablistStats then
                local n2 = 0

                for i = 1, #t7 do
                    local v18 = t7[i]
                    local _ = i - 1
                    local _ = v18[1]
                    local v19 = v18[2]
                    local v20 = p3.Bedwars.kills[v19.userId]

                    if v20 ~= 0 and v20 == v20 and v20 then
                        n2 += v20
                    end
                end
            end

            BEDWARS = getQueueMeta(queueType).game
        end

        local t8 = {}

        for v21, v22 in p4 do
            t8[v21] = v22
        end

        t8.NumActiveMembers = n1
        t8.NumTeamKills = 0
        t8.TeamLevel = 0
        t8.TeamBedStatus = p3.Bedwars.teamBedStatus[p4.Team.id]
        t8.GameType = BEDWARS

        return t8
    end)(v10)
}
