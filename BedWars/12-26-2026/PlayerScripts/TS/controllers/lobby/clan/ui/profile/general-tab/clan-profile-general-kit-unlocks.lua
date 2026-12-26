-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoSizedText, ColorUtil, Empty, TooltipContainer = out.AutoSizedText, out.ColorUtil, out.Empty, out.TooltipContainer
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitViewport = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "global", "kit-shop", "ui", "misc", "kit-viewport").KitViewport
local getBedwarsKitMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit-meta").getBedwarsKitMeta
local CountdownComponent = RuntimeLib.import(script, script.Parent.Parent, "shop-tab", "countdown-component").CountdownComponent

local function v2(p1, p2) -- line: 14
    -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), v1 (copy), src (copy), KitViewport (copy), getBedwarsKitMeta (copy), CountdownComponent (copy)
    local _ = p2.useState
    local t1 = {}

    for v3, v4 in p1 do
        t1[v3] = v4
    end

    t1.KitShopUnlocks = nil
    t1[src.Children] = nil

    local t2 = {}

    for v5, v6 in t1 do
        t2[v5] = v6
    end

    local t3 = {
        src.createElement("UIPadding", {
            PaddingLeft = UDim.new(0.05, 0),
            PaddingRight = UDim.new(0.05, 0),
            PaddingBottom = UDim.new(0.1, 0),
            PaddingTop = UDim.new(0.1, 0)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Font = "Roboto",
            Text = "<b>Kit Shop Unlocks</b>",
            TextXAlignment = "Left",
            TextYAlignment = "Top",
            TextScaled = true,
            RichText = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Size = UDim2.fromScale(1, 0),
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = 18
            })
        })
    }
    local v7 = #t3
    local v8 = v1.entries(p1.KitShopUnlocks)

    local function v9(p3) -- line: 60
        -- upvalues: AutoSizedText (copy), ColorUtil (copy), Empty (copy), TooltipContainer (copy), src (copy), KitViewport (copy), getBedwarsKitMeta (copy), CountdownComponent (copy)
        local v10 = p3[1]
        local v11 = p3[2]
        local v12 = getBedwarsKitMeta(v10)

        return src.createElement(Empty, {
            Size = UDim2.fromScale(0.21, 0.8)
        }, {
            src.createElement(KitViewport, {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Kit = v10
            }),
            src.createElement(CountdownComponent, {
                BackgroundTransparency = 1,
                TextXAlignment = "Center",
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                EndTime = v11.endTime
            }, {
                src.createElement("UIStroke", {
                    Thickness = 1,
                    Color = ColorUtil.BLACK
                })
            }),
            src.createElement(TooltipContainer, {}, {
                src.createElement(AutoSizedText, {
                    TextSize = 16,
                    Text = v12.name,
                    Font = Enum.Font.SourceSansBold,
                    Limits = Vector2.new(300, 60)
                })
            })
        })
    end

    local v14 = table.create(#v8)

    for v15, v16 in v8 do
        v14[v15] = v9(v16, v15 - 1, v8)
    end

    local t4 = {
        LayoutOrder = 2,
        Size = UDim2.fromScale(1, 0.8)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v17 = #t5

    for v18, v19 in v14 do
        t5[v17 + v18] = v19
    end

    t3[v7 + 1] = src.createElement(Empty, t4, t5)

    return src.createElement("Frame", t2, t3)
end

return {
    ClanProfileGeneralKitUnlocks = src2.new(src)(v2)
}
