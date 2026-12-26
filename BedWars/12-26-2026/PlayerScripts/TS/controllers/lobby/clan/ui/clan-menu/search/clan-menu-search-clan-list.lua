-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, UIUtil = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local ClanSearchListingCard = RuntimeLib.import(script, script.Parent, "clan-search-listing-card").ClanSearchListingCard

local function v1(p1, p2) -- line: 10
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), UIUtil (copy), src (copy), ClanSearchListingCard (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 14
        -- upvalues: v2 (copy), DeviceUtil (copy), UIUtil (copy)
        if DeviceUtil.isGamepadControls() then
            UIUtil:selectGui((v2:getValue()))
        end
    end, {})

    local t1 = {
        AdditionalSpace = 80
    }
    local t2 = {
        Size = p1.Size or UDim2.new(1, 0, 1, 0)
    }
    local LayoutOrder = p1.LayoutOrder

    t2.LayoutOrder = if LayoutOrder == nil then 2 else LayoutOrder
    t1.ScrollingFrameProps = t2
    t1.ScrollingFrameRef = v2

    local Clans = p1.Clans

    local function v4(p3, p4) -- line: 35
        -- upvalues: p1 (copy), src (copy), ClanSearchListingCard (copy)
        return src.createElement(ClanSearchListingCard, {
            Clan = p3,
            OnClick = function() -- OnClick | line: 38
                -- upvalues: p3 (copy), p1 (copy)
                p1.SetSelectedClan(p3)
            end,
            FrameProps = {
                LayoutOrder = p4
            },
            Selected = p1.SelectedClanId == p3.clanId
        })
    end

    local v6 = table.create(#Clans)

    for v7, v8 in Clans do
        v6[v7] = v4(v8, v7 - 1, Clans)
    end

    local t4 = {
        src.createElement("UIPadding", {
            PaddingTop = UDim.new(0, 2),
            PaddingLeft = UDim.new(0, 2)
        }),
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0, 6)
        })
    }
    local v9 = #t4

    for v10, v11 in v6 do
        t4[v9 + v10] = v11
    end

    return src.createElement(AutoCanvasScrollingFrame, t1, t4)
end

return {
    ClanMenuSearchClanList = src2.new(src)(v1)
}
