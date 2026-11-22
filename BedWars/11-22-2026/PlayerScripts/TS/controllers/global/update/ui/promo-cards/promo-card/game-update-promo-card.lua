-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local GameUpdateKitCardBottom = RuntimeLib.import(script, script.Parent, "promo-card-bottom-section").GameUpdateKitCardBottom
local GameUpdateKitCardTop = RuntimeLib.import(script, script.Parent, "promo-card-top-section").GameUpdateKitCardTop

local function v1(p1, p2) -- line: 8
    -- upvalues: src (copy), Theme (copy), GameUpdateKitCardBottom (copy), GameUpdateKitCardTop (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = UDim.new(0.06787330316742081, 0)
    local v3 = UDim.new(0.1188118811881188, 0)
    local t1 = {
        AutomaticSize = "Y",
        BorderSizePixel = 0,
        Size = p1.Size or UDim2.fromScale(0.95, 0),
        BackgroundColor3 = Theme.backgroundTertiary,
        LayoutOrder = p1.LayoutOrder
    }
    local t2 = {
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        }),
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 0)
        })
    }
    local v4 = #t2
    local v5 = p1.PromoCard.Description ~= nil and src.createElement("UIAspectRatioConstraint", {
        AspectRatio = 0.9866071428571429,
        AspectType = "ScaleWithParentSize"
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    local v6 = #t2

    t2[v6 + 1] = src.createElement(GameUpdateKitCardTop, {
        store = p1.store,
        PromoCard = p1.PromoCard,
        PaddingHorizontal = v2,
        PaddingVertical = v3
    })

    local v7 = p1.PromoCard.Description ~= nil and src.createElement(GameUpdateKitCardBottom, {
        Description = p1.PromoCard.Description,
        PaddingHorizontal = v2,
        PaddingVertical = v3
    })

    if v7 then
        t2[v6 + 2] = v7
    end

    return src.createFragment({
        ActionButtonKitPurchase = src.createElement("ImageLabel", t1, t2)
    })
end

return {
    GameUpdatePromoCard = src2.new(src)(v1)
}
