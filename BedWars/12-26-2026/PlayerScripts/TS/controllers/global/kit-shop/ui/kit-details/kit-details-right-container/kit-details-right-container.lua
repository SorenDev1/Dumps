-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, Empty = out.ColorUtil, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local KitDetailsBundleActionButtons = RuntimeLib.import(script, script.Parent, "kit-details-bundle-action-buttons").KitDetailsBundleActionButtons
local KitDetailsKitActionButtons = RuntimeLib.import(script, script.Parent, "kit-details-kit-action-buttons").KitDetailsKitActionButtons
local KitDetailsKitLoadoutInfoCard = RuntimeLib.import(script, script.Parent, "kit-details-kit-loadout-info-card").KitDetailsKitLoadoutInfoCard

local function v1(p1, p2) -- line: 11
    -- upvalues: ColorUtil (copy), Empty (copy), src (copy), KitDetailsBundleActionButtons (copy), KitDetailsKitActionButtons (copy), KitDetailsKitLoadoutInfoCard (copy)
    local _, _, _ = p2.useState, p2.useEffect, p2.useMemo
    local t1 = {}

    for v2, v3 in p1 do
        t1[v2] = v3
    end

    t1.SelectedKit = nil
    t1.SelectedKitSkin = nil
    t1.SelectedKitBundle = nil
    t1.store = nil

    local t2 = {}

    for v4, v5 in t1 do
        t2[v4] = v5
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v6 = #t3
    local v7 = p1.SelectedKit and src.createFragment({
        src.createElement(KitDetailsKitLoadoutInfoCard, {
            BackgroundTransparency = 0.5,
            BackgroundColor3 = ColorUtil.BLACK,
            Size = UDim2.fromScale(1, 0.725),
            SelectedKit = p1.SelectedKit
        }),
        src.createElement(Empty, {
            Size = UDim2.fromScale(1, 0.025)
        })
    })

    if v7 then
        t3[v6 + 1] = v7
    end

    local v8 = #t3
    local v9 = if p1.SelectedKit then src.createElement(KitDetailsKitActionButtons, {
        SelectedKit = p1.SelectedKit,
        SelectedKitSkin = p1.SelectedKitSkin,
        store = p1.store,
        Size = UDim2.new(1, 0, 0.25, -10)
    })
        elseif p1.SelectedKitBundle then src.createElement(KitDetailsBundleActionButtons, {
            SelectedKitBundle = p1.SelectedKitBundle,
            store = p1.store,
            Size = UDim2.new(1, 0, 0.25, -10)
        })
        else nil

    if v9 then
        t3[v8 + 1] = v9
    end

    return src.createElement(Empty, t2, t3)
end

return {
    KitDetailsRightContainer = src2.new(src)(v1)
}
