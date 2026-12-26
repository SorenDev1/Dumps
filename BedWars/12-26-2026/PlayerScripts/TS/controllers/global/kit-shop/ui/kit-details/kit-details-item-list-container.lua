-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CalcTotalUIScale, GetUIScaleAncestors = out.CalcTotalUIScale, out.GetUIScaleAncestors
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: CalcTotalUIScale (copy), GetUIScaleAncestors (copy), src (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState({})
    local v4, v5 = useState(Vector2.new(0, 0))
    local v6 = src.createRef()
    local ScrollBarThickness = p1.ScrollBarThickness

    if ScrollBarThickness == nil then
        ScrollBarThickness = 3
    end

    local v7 = p1.CalculateCellSize(v4, ScrollBarThickness)
    local CellPadding = p1.CellPadding

    if CellPadding == nil then
        CellPadding = 10
    end

    local v8 = if p1.CanvasOffset then p1.CanvasOffset(v4, ScrollBarThickness) else nil

    useEffect(function() -- line: 26
        -- upvalues: p1 (copy), v3 (copy), v7 (copy)
        v3(p1.SetItems(v7))
    end, {
        p1.SetItems,
        v7
    })

    local t1 = {}

    for v9, v10 in p1 do
        t1[v9] = v10
    end

    t1.CalculateCellSize = nil
    t1.CellPadding = nil
    t1.CanvasOffset = nil
    t1.SetItems = nil
    t1.ScrollBarThickness = nil

    local t2 = {}

    for v11, v12 in t1 do
        t2[v11] = v12
    end

    t2[src.Ref] = v6

    local _UDim2 = UDim2
    local v13 = v7.X.Offset * #v2 + CellPadding * (#v2 - 1)
    local v14 = if v8 == nil then v8 else v8.X

    if v14 == nil then
        v14 = 0
    end

    local v15 = v13 + v14

    if v8 ~= nil then
        v8 = v8.Y
    end

    if v8 == nil then
        v8 = 0
    end

    t2.CanvasSize = _UDim2.fromOffset(v15, 1 + v8)
    t2.ScrollBarThickness = ScrollBarThickness
    t2.BorderSizePixel = 0
    t2.BackgroundTransparency = 1

    t2[src.Change.AbsoluteSize] = function(p3) -- line: 67
        -- upvalues: v5 (copy), v6 (copy), CalcTotalUIScale (copy), GetUIScaleAncestors (copy)
        local v16 = v6:getValue()

        if not v16 then
            v5(p3.AbsoluteSize)

            return
        end

        local v18 = CalcTotalUIScale((GetUIScaleAncestors(v16)))

        v5(p3.AbsoluteSize * (1 / v18))
    end

    local t3 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            Padding = UDim.new(0, CellPadding)
        })
    }
    local v20 = #t3

    for v21, v22 in v2 do
        t3[v20 + v21] = v22
    end

    return src.createElement("ScrollingFrame", t2, t3)
end

return {
    KitDetailsItemListContainer = src2.new(src)(v1)
}
