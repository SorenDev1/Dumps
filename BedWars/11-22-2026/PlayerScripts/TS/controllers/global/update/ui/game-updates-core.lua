-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, ColorUtil, DeviceUtil, DividerComponent = out.AutoCanvasScrollingFrame, out.ColorUtil, out.DeviceUtil, out.DividerComponent
local Empty, AudioManager, WidgetComponent = out.Empty, out.AudioManager, out.WidgetComponent
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GameUpdateCard = RuntimeLib.import(script, script.Parent, "game-update-card").GameUpdateCard
local GameUpdatePromoCardsList = RuntimeLib.import(script, script.Parent, "promo-cards", "game-update-promo-cards-list").GameUpdatePromoCardsList

local function v1(p1, p2) -- line: 17
    -- upvalues: AutoCanvasScrollingFrame (copy), ColorUtil (copy), DeviceUtil (copy), DividerComponent (copy), Empty (copy), AudioManager (copy), WidgetComponent (copy), src (copy), GameSound (copy), Theme (copy), GameUpdateCard (copy), GameUpdatePromoCardsList (copy)
    local useEffect, _ = p2.useEffect, p2.useState
    local n1 = 0
    local updates = p1.store.GameUpdates.updates
    local t1 = {
        newUpdates = {},
        oldUpdates = {}
    }

    for i = 1, #updates do
        local v2 = updates[i]
        local _ = i - 1

        if v2.new then
            table.insert(t1.newUpdates, v2)
            n1 += 1
        else
            table.insert(t1.oldUpdates, v2)
        end
    end

    useEffect(function() -- line: 53
        -- upvalues: AudioManager (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.UI_OPEN_2)

        return function() -- line: 55
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.UI_CLOSE_2)
        end
    end, {})

    local t2 = {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5)
    }

    if DeviceUtil.isSmallScreen() then
    end

    t2.Size = UDim2.fromScale(0.95, 0.95)

    local t4 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectType = "FitWithinMaxSize",
            AspectRatio = DeviceUtil.isSmallScreen() and 1.5454545454545454 or 1.5454545454545454
        }),
        src.createElement("UISizeConstraint", {
            MaxSize = Vector2.new(1062.5, 687.5)
        })
    }
    local v3 = #t4
    local t5 = {
        ClipsDescendents = false,
        AppId = p1.AppId,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        Title = "Patch Notes   " .. (if n1 ~= 0 and n1 == n1 and n1 then "<font size=\"16\" color=\"" .. ColorUtil.richTextColor(Theme.backgroundSuccess) .. "\">" .. tostring(n1) .. " new update" .. (if n1 > 1 then "s" else "") .. "</font>" else "")
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 14)
        })
    }
    local v7 = #t6
    local t7 = {
        LayoutOrder = 1,
        Size = UDim2.new(0.7, -14, 1, 0)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        })
    }
    local v8 = #t8
    local newUpdates = t1.newUpdates

    local function v9(p3, p4) -- line: 107
        -- upvalues: p1 (copy), Empty (copy), src (copy), GameUpdateCard (copy)
        return src.createElement(Empty, {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = p4
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement(GameUpdateCard, {
                LayoutOrder = 2,
                store = p1.store,
                GameUpdate = p3,
                Size = UDim2.fromScale(0.97, 0)
            })
        })
    end

    local v10 = table.create(#newUpdates)

    for v11, v12 in newUpdates do
        v10[v11] = v9(v12, v11 - 1, newUpdates)
    end

    local t9 = {
        ScrollingFrameProps = {
            LayoutOrder = 2
        }
    }
    local t10 = {
        GameUpdateCardsListLayout = src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        })
    }
    local v13 = #t10

    for v14, v15 in v10 do
        t10[v13 + v14] = v15
    end

    local v16 = #t10

    t10[v16 + 1] = src.createElement(DividerComponent, {
        LengthScale = 0.97,
        Text = "YOU'RE ALL CAUGHT UP!",
        BarColor = {
            Transparency = 0,
            Color = Color3.fromRGB(255, 59, 59)
        },
        TextLabel = {
            Transparency = 0,
            Color = Color3.fromRGB(255, 255, 255)
        },
        LayoutOrder = n1 + 1
    })

    local oldUpdates = t1.oldUpdates

    local function v17(p5, p6) -- line: 167
        -- upvalues: p1 (copy), n1 (ref), Empty (copy), src (copy), GameUpdateCard (copy)
        return src.createElement(Empty, {
            AutomaticSize = "Y",
            Size = UDim2.fromScale(1, 0),
            LayoutOrder = n1 + 1 + p6
        }, {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 6)
            }),
            src.createElement(GameUpdateCard, {
                LayoutOrder = 2,
                store = p1.store,
                GameUpdate = p5,
                Size = UDim2.fromScale(0.97, 0)
            })
        })
    end

    local v18 = table.create(#oldUpdates)

    for v19, v20 in oldUpdates do
        v18[v19] = v17(v20, v19 - 1, oldUpdates)
    end

    for v21, v22 in v18 do
        t10[v16 + 1 + v21] = v22
    end

    t8[v8 + 1] = src.createElement(AutoCanvasScrollingFrame, t9, t10)
    t6.UpdateContents = src.createElement(Empty, t7, t8)
    t6[v7 + 1] = src.createElement(GameUpdatePromoCardsList, {
        LayoutOrder = 2,
        store = p1.store,
        Size = UDim2.new(0.3, 0, 1, 0)
    })
    t4[v3 + 1] = src.createElement(WidgetComponent, t5, t6)

    return src.createElement(Empty, t2, t4)
end

return {
    GameUpdatesCore = src2.new(src)(v1)
}
