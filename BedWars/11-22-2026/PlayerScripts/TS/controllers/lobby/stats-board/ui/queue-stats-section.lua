-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent, Empty = out.ColorUtil, out.DropdownComponent, out.Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-meta").GameMeta
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-meta")
local getQueueMeta, QueueMeta = v2.getQueueMeta, v2.QueueMeta
local QueueStatsDisplay = RuntimeLib.import(script, script.Parent, "queue-stats").QueueStatsDisplay
local SectionTitle = RuntimeLib.import(script, script.Parent, "section-title").SectionTitle
local t1 = {}
local v3 = v1.values(GameType)

local function v4(p1) -- line: 19
    -- upvalues: v1 (copy), QueueMeta (copy), t1 (copy)
    local t2 = {}

    for v5, v6 in (v1.entries(QueueMeta)) do
        local _ = v5 - 1
        local v7 = v6[1]
        local v8 = v6[2]

        if not v8.disableMatchStatsProgression and p1 == v8.game then
            table.insert(t2, v7)
        end
    end

    t1[p1] = t2
end

for v9, v10 in v3 do
    v4(v10, v9 - 1, v3)
end

local function v11(p2, p3) -- line: 41
    -- upvalues: ColorUtil (copy), DropdownComponent (copy), Empty (copy), v1 (copy), src (copy), GameMeta (copy), GameType (copy), getQueueMeta (copy), QueueStatsDisplay (copy), SectionTitle (copy), t1 (copy)
    local v12, v13 = p3.useState(GameType.BEDWARS)
    local t3 = {
        Size = UDim2.fromScale(1, 0),
        AutomaticSize = Enum.AutomaticSize.Y
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 20)
        }),
        src.createElement(SectionTitle, {
            title = "Queue Stats",
            SectionDivider = true
        })
    }
    local v14 = #t4
    local t5 = {
        ZIndex = 10,
        Size = UDim2.new(1, 0, 0, 30)
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        }),
        src.createElement("TextLabel", {
            Text = "Choose Game Type",
            TextSize = 16,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(0.5, 1),
            TextColor3 = ColorUtil.WHITE,
            TextXAlignment = Enum.TextXAlignment.Left,
            FontFace = Font.fromName("Roboto", Enum.FontWeight.Bold)
        })
    }
    local v15 = #t6
    local t7 = {
        OnSurfaceGui = true,
        Size = UDim2.new(0.5, 0, 1, 0),
        DefaultItem = {
            text = GameMeta[v12].title,
            value = v12
        }
    }
    local v16 = v1.keys(t1)

    local function v17(p4) -- line: 95
        -- upvalues: t1 (copy)
        local v18 = t1[p4]

        if v18 ~= nil then
            v18 = #v18 == 0
        end

        return not v18
    end

    local t8 = {}
    local n1 = 0

    for v19, v20 in v16 do
        local _ = v19 - 1
        local v21 = t1[v20]

        if v21 ~= nil then
            v21 = #v21 == 0
        end

        if not v21 == true then
            n1 += 1
            t8[n1] = v20
        end
    end

    table.sort(t8)

    local function v22(p5, p6) -- line: 114
        -- upvalues: GameMeta (copy)
        local t9 = {
            text = GameMeta[p6].title,
            value = p6
        }
        local t10 = {}
        local v23 = #t10
        local v24 = #p5

        table.move(p5, 1, v24, v23 + 1, t10)
        t10[v23 + v24 + 1] = t9

        return t10
    end

    local v25 = {}

    for i = 1, #t8 do
        v25 = v22(v25, t8[i], i - 1, t8)
    end

    t7.Items = v25

    t7.OnItemSelected = function(p7) -- line: 135
        -- upvalues: v13 (copy)
        v13(p7)
    end

    t6[v15 + 1] = src.createElement(DropdownComponent, t7)
    t4[v14 + 1] = src.createElement(Empty, t5, t6)

    local v26 = t1[v12]

    if v26 ~= nil then
        local t11 = {}
        local n2 = 0

        for v27, v28 in v26 do
            local _ = v27 - 1

            if getQueueMeta(v28).game == v12 == true then
                n2 += 1
                t11[n2] = v28
            end
        end

        local function v29(p8, p9) -- line: 155
            -- upvalues: getQueueMeta (copy)
            return getQueueMeta(p8).title < getQueueMeta(p9).title
        end

        table.sort(t11, v29)
        v26 = {}

        local n3 = 0

        for v30, v31 in t11 do
            local _ = v30 - 1
            local v32 = if getQueueMeta(v31).disableMatchStatsProgression then nil else src.createElement(QueueStatsDisplay, {
                store = p2.store,
                QueueType = v31,
                Queues = p2.Queues
            })

            if v32 ~= nil then
                n3 += 1
                v26[n3] = v32
            end
        end
    end

    if v26 then
        for v33, v34 in v26 do
            t4[v14 + 1 + v33] = v34
        end
    end

    return src.createElement(Empty, t3, t4)
end

return {
    QueueStatsSection = src2.new(src)(v11)
}
