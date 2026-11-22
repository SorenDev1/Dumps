-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking")
local CATEGORY_TO_ICON, STAT_TO_CATEGORY, STAT_TO_DESCRIPTION, TYPE_PRIORITY = v1.CATEGORY_TO_ICON, v1.STAT_TO_CATEGORY, v1.STAT_TO_DESCRIPTION, v1.TYPE_PRIORITY
local TrackType = v1.TrackType
local StatTrackingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stat-tracking", "stat-tracking-util").StatTrackingUtil
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v2(p1, _) -- line: 18
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), GameType (copy), BedwarsImageId (copy), CATEGORY_TO_ICON (copy), STAT_TO_CATEGORY (copy), STAT_TO_DESCRIPTION (copy), TYPE_PRIORITY (copy), TrackType (copy), StatTrackingUtil (copy), Theme (copy)
    local n1 = 0

    local function v3(p3) -- line: 20
        -- upvalues: n1 (ref), ColorUtil (copy), src (copy), BedwarsImageId (copy), Theme (copy)
        local layoutOrder, icon, title, value = p3.layoutOrder, p3.icon, p3.title, p3.value

        n1 += 1

        local t1 = {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 24),
            BackgroundTransparency = n1 % 2 == 0 and 0.5 or 1,
            BackgroundColor3 = Theme.backgroundTertiary,
            LayoutOrder = layoutOrder
        }
        local t2 = {}
        local v4 = #t2
        local t3 = {
            Size = UDim2.fromScale(0.1, 0.8),
            Position = UDim2.fromScale(0.01, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            Image = if icon == nil then BedwarsImageId.STAR_SOLID else icon
        }

        t3.BackgroundTransparency = 1
        t3.BorderSizePixel = 0
        t3.ScaleType = Enum.ScaleType.Fit
        t2[v4 + 1] = src.createElement("ImageLabel", t3, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
        t2.StatTitle = src.createElement("TextLabel", {
            TextSize = 14,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.9, 1),
            Position = UDim2.fromScale(0.1, 0),
            Text = title,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
        t2.StatValue = src.createElement("TextLabel", {
            TextSize = 14,
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(0.97, 1),
            Text = value,
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Right,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })

        return src.createElement("Frame", t1, t2)
    end

    local t4 = {
        Size = UDim2.new(1, 0, 0, 0),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.Y
    }

    for v5, v6 in p1.FrameProps do
        t4[v5] = v6
    end

    local function v7(p4, p5) -- line: 83
        -- upvalues: p1 (copy), v3 (copy), CATEGORY_TO_ICON (copy), STAT_TO_CATEGORY (copy), STAT_TO_DESCRIPTION (copy), TrackType (copy), StatTrackingUtil (copy)
        if not p1.QueueStats then
            return nil
        end

        local PROFILE_EXCLUDE = StatTrackingUtil.PROFILE_EXCLUDE

        if table.find(PROFILE_EXCLUDE, p4) ~= nil then
            return nil
        end

        local Exclude = p1.Exclude

        if Exclude ~= nil then
            Exclude = table.find(Exclude, p4) ~= nil
        end

        if Exclude then
            return nil
        end

        local v8 = CATEGORY_TO_ICON[STAT_TO_CATEGORY[p4]]
        local v9 = STAT_TO_DESCRIPTION[p4]
        local v10, v11

        if p4 == TrackType.PLAYTIME then
            local v13 = math.floor(p1.QueueStats.totalPlayTime / 3600)
            local v15 = math.floor(p1.QueueStats.totalPlayTime / 60 - v13 * 60)
            local v17 = math.floor(p1.QueueStats.totalPlayTime - v15 * 60 - v13 * 3600)

            v11 = 0
            v10 = tostring(v13) .. "h " .. tostring(v15) .. "m " .. tostring(v17) .. "s"
        else
            local v18 = p1.QueueStats[p4]

            if v18 == nil then
                v18 = 0
            end

            v11 = math.ceil(v18)
            v10 = ""
        end

        return v3({
            layoutOrder = p5,
            title = v9,
            value = if p4 ~= TrackType.PLAYTIME then tostring(v11) else v10,
            icon = v8
        })
    end

    local t6 = {}
    local n2 = 0

    for v19, v20 in TYPE_PRIORITY do
        local v21 = v7(v20, v19 - 1, TYPE_PRIORITY)

        if v21 ~= nil then
            n2 += 1
            t6[n2] = v21
        end
    end

    local t7 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v22 = #t7

    for v23, v24 in t6 do
        t7[v22 + v23] = v24
    end

    local v25 = #t7
    local v26 = p1.GameType == GameType.SKYWARS or p1.Global

    if v26 then
        local t8 = {
            layoutOrder = 100,
            title = "Chests Opened" .. (p1.Global and " (Skywars)" or "")
        }
        local extra = p1.QueueStats.extra

        if extra ~= nil then
            extra = extra.skywars

            if extra ~= nil then
                extra = extra.chestsOpened
            end
        end

        if extra == nil then
            extra = 0
        end

        t8.value = tostring(extra)
        v26 = v3(t8)
    end

    if v26 then
        t7[v25 + 1] = v26
    end

    local v27 = #t7
    local v28 = p1.GameType == GameType.PVP_ARENA or p1.Global

    if v28 then
        local t9 = {
            layoutOrder = 100,
            title = "Gold Earned" .. (p1.Global and " (Arena Duels)" or "")
        }
        local extra = p1.QueueStats.extra

        if extra ~= nil then
            extra = extra.pvpArena

            if extra ~= nil then
                extra = extra.goldEarned
            end
        end

        if extra == nil then
            extra = 0
        end

        t9.value = tostring(extra)
        v28 = v3(t9)
    end

    if v28 then
        t7[v27 + 1] = v28
    end

    return src.createFragment({
        AdvancedStats = src.createElement(Empty, t4, t7)
    })
end

return {
    AdvancedStats = src2.new(src)(v2)
}
