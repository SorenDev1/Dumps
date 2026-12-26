-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, DropdownComponent, Empty = out.ColorUtil, out.DropdownComponent, out.Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local t1 = {
    obtainable = 0,
    unknown = 1,
    unobtainable = 2
}
local t2 = {
    {
        text = "All",
        value = "all"
    },
    {
        text = "Owned",
        value = "owned"
    },
    {
        text = "Unowned",
        value = "unowned"
    },
    {
        text = "Unobtainable",
        value = "unobtainable"
    },
    {
        text = "Obtainable",
        value = "obtainable"
    }
}

return {
    matchesLockerCatalogFilter = function(p1, p2, p3) -- matchesLockerCatalogFilter | line: 29
        if p3 == "owned" then
            return p1
        end

        if p3 == "unowned" then
            return not p1
        end

        if p3 == "unobtainable" then
            return not p1 and p2 == "unobtainable"
        end

        if p3 ~= "obtainable" then
            return true
        end

        return not p1 and p2 == "obtainable"
    end,
    getLockerCatalogAvailabilityOrder = function(p4) -- getLockerCatalogAvailabilityOrder | line: 44
        -- upvalues: t1 (copy)
        return t1[p4 or "unknown"]
    end,
    LockerCatalogFilterDropdown = function(p5) -- LockerCatalogFilterDropdown | line: 47
        -- upvalues: ColorUtil (copy), DropdownComponent (copy), Empty (copy), src (copy), t2 (copy)
        local t3 = {}

        for v1, v2 in p5 do
            t3[v1] = v2
        end

        t3.Filter = nil
        t3.SetFilter = nil
        t3[src.Children] = nil

        local t4 = {}

        for v3, v4 in t3 do
            t4[v3] = v4
        end

        local t5 = {}
        local v5 = #t5
        local t6 = {
            ButtonTransparency = 0.5,
            Size = UDim2.new(1, -2, 1, 0),
            Position = UDim2.fromScale(0.5, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            ButtonColor = ColorUtil.BLACK
        }
        local v6

        for v7, v8 in t2 do
            local _ = v7 - 1

            if v8.value == p5.Filter == true then
                v6 = v8
                break
            end

            v6 = nil
        end

        t6.DefaultItem = if v6 == nil then t2[1] else v6
        t6.Items = t2

        t6.OnItemSelected = function(p6) -- line: 87
            -- upvalues: p5 (copy)
            return p5.SetFilter(p6)
        end

        t6.MaxItemsPerDisplay = 5
        t6.ZIndex = 20
        t5[v5 + 1] = src.createElement(DropdownComponent, t6, {
            src.createElement("UIStroke", {
                Transparency = 0.5,
                Thickness = 1,
                Color = ColorUtil.WHITE
            })
        })

        return src.createElement(Empty, t4, t5)
    end
}
