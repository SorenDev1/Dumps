-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local v1 = RuntimeLib.import(script, script.Parent, "audit-log-visualizer")
local getAuditActionDisplay, getUserDisplayName, renderAuditLogDescription = v1.getAuditActionDisplay, v1.getUserDisplayName, v1.renderAuditLogDescription

local function v2(p1, p2) -- line: 13
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), Theme (copy), getAuditActionDisplay (copy), getUserDisplayName (copy), renderAuditLogDescription (copy)
    local _ = p2.useState
    local t1 = {}

    for v3, v4 in p1.ColumnData[1] do
        t1[v3] = v4
    end

    t1.rowText = getUserDisplayName(p1.store, p1.AuditLog.performedByUserId)

    local t2 = {}

    for v5, v6 in p1.ColumnData[2] do
        t2[v5] = v6
    end

    t2.rowText = getAuditActionDisplay(p1.AuditLog.actionId)

    local t3 = {}

    for v7, v8 in p1.ColumnData[3] do
        t3[v7] = v8
    end

    local v9 = DateTime.fromIsoDate(p1.AuditLog.timestamp)

    if v9 ~= nil then
        v9 = v9:FormatLocalTime("lll", "en-us")
    end

    t3.rowText = if v9 == nil then p1.AuditLog.timestamp else v9

    local t4 = {}

    for v10, v11 in p1.ColumnData[4] do
        t4[v10] = v11
    end

    t4.rowText = renderAuditLogDescription(p1.store, p1.AuditLog)

    local t5 = {
        t1,
        t2,
        t3,
        t4
    }
    local v12 = (#t5 - 1) * 0.05 / #t5
    local t6 = {
        BorderSizePixel = 0,
        Size = UDim2.new(0.95, 0, 0, 60),
        BackgroundColor3 = Theme.backgroundPrimary,
        LayoutOrder = p1.Index
    }
    local t7 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local _ = #t7
    local t8 = {
        BackgroundTransparency = 1,
        Text = "",
        TextTransparency = 1,
        AnchorPoint = Vector2.new(0, 0),
        Size = UDim2.fromScale(1, 1)
    }
    local t9 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0.15, 0),
            PaddingBottom = UDim.new(0.15, 0),
            PaddingLeft = UDim.new(0.03, 0),
            PaddingRight = UDim.new(0.03, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 12)
        })
    }
    local v13 = #t9

    local function v14(p3) -- line: 81
        -- upvalues: v12 (copy), ColorUtil (copy), src (copy)
        return src.createElement("TextLabel", {
            TextScaled = true,
            RichText = true,
            Font = "Roboto",
            TextXAlignment = "Left",
            TextYAlignment = "Center",
            TextTransparency = 0.3,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(p3.width - v12, 0, 1, 0),
            Text = p3.rowText,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    end

    local v15 = table.create(#t5)

    for v16, v17 in t5 do
        v15[v16] = v14(v17, v16 - 1, t5)
    end

    local t10 = {
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t11 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            VerticalAlignment = "Center",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v18 = #t11

    for v19, v20 in v15 do
        t11[v18 + v19] = v20
    end

    t9[v13 + 1] = src.createElement(Empty, t10, t11)
    t7["ToggleAuditLog_" .. tostring(p1.Index)] = src.createElement("TextButton", t8, t9)

    return src.createElement("Frame", t6, t7)
end

return {
    ClanAuditLogRow = src2.new(src)(v2)
}
