-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v1 = RuntimeLib.import(script, script.Parent, "script-editor-ui-scale")
local scaleScriptEditorText, scaleScriptEditorUi = v1.scaleScriptEditorText, v1.scaleScriptEditorUi
local t1 = {
    Keyword = "K",
    Global = "G",
    Method = "M",
    Field = "F",
    Variable = "V",
    Value = "\""
}

local function v2(p1, p2) -- line: 25
    -- upvalues: src (copy), scaleScriptEditorText (copy), scaleScriptEditorUi (copy), t1 (copy)
    local useEffect, useValue = p2.useEffect, p2.useValue
    local v3 = scaleScriptEditorUi(24, p1.fontSizeScale)
    local v4 = scaleScriptEditorUi(360, p1.fontSizeScale)
    local v5 = scaleScriptEditorUi(2, p1.fontSizeScale)
    local v6 = scaleScriptEditorUi(8, p1.fontSizeScale)
    local v7 = scaleScriptEditorUi(3, p1.fontSizeScale)
    local v8 = v3 - scaleScriptEditorUi(6, p1.fontSizeScale)
    local v9 = scaleScriptEditorUi(6, p1.fontSizeScale)
    local v10 = scaleScriptEditorUi(82, p1.fontSizeScale)
    local v11 = v10 + scaleScriptEditorUi(14, p1.fontSizeScale)
    local v13 = math.clamp(p1.selectedIndex, 0, #p1.items - 1)
    local _math = math
    local _math2 = math
    local maxVisibleItems = p1.maxVisibleItems

    if maxVisibleItems == nil then
        maxVisibleItems = 8
    end

    local v14 = _math2.floor(maxVisibleItems)
    local v15 = _math.max(1, v14)
    local v17 = math.min(#p1.items, v15) * v3
    local v18 = useValue(src.createRef())

    useEffect(function() -- line: 48
        -- upvalues: p1 (copy), v3 (copy), v13 (copy), v17 (copy), v18 (copy)
        local v19 = v18.value:getValue()

        if not v19 then
            return nil
        end

        local v20 = v13 * v3
        local v21 = v20 + v3
        local Y = v19.CanvasPosition.Y
        local v22 = Y + v17

        if not (v20 < Y) then
            v20 = if v22 < v21 then v21 - v17 else Y
        end

        local v24 = math.max(0, #p1.items * v3 - v17)

        v19.CanvasPosition = Vector2.new(0, (math.clamp(v20, 0, v24)))
    end, {
        v13,
        v3,
        v17,
        #p1.items
    })

    local t2 = {}
    local v25 = false
    local n1 = 0

    while true do
        local v26 = n1

        if v25 then
            n1 += 1
            v26 = n1
        else
            v25 = true
        end

        if not (n1 < #p1.items) then
            break
        end

        local v27 = p1.items[n1 + 1]
        local v28 = n1 == v13
        local v29 = v27.deprecated ~= nil
        local t3 = {
            LayoutOrder = n1,
            Size = UDim2.new(1, 0, 0, v3),
            BackgroundColor3 = if v28 then Color3.fromRGB(4, 57, 94) else Color3.fromRGB(37, 37, 38),
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            ZIndex = 32,
            [src.Event.MouseEnter] = function() -- line: 86
                -- upvalues: p1 (copy), v26 (ref)
                return p1.onSelected(v26)
            end,
            [src.Event.MouseButton1Down] = function() -- line: 89
                -- upvalues: p1 (copy), v26 (ref)
                return p1.onAccepted(v26)
            end
        }
        local t4 = {}
        local v30 = #t4
        local v31 = v28 and src.createElement("Frame", {
            BorderSizePixel = 0,
            ZIndex = 34,
            Size = UDim2.new(0, v5, 1, 0),
            BackgroundColor3 = Color3.fromRGB(0, 122, 204)
        })

        if v31 then
            t4[v30 + 1] = v31
        end

        local v32 = #t4

        t4[v32 + 1] = src.createElement("TextLabel", {
            BorderSizePixel = 0,
            ZIndex = 33,
            Position = UDim2.fromOffset(v6, v7),
            Size = UDim2.fromOffset(v8, v8),
            BackgroundColor3 = Color3.fromRGB(0, 122, 204),
            Text = t1[v27.kind],
            TextColor3 = Color3.fromRGB(245, 245, 245),
            TextSize = scaleScriptEditorText(10, p1.fontSizeScale),
            Font = Enum.Font.ArialBold
        }, {
            src.createElement("UICorner", {
                CornerRadius = UDim.new(0, scaleScriptEditorUi(3, p1.fontSizeScale))
            })
        })
        t4[v32 + 2] = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            ZIndex = 33,
            Position = UDim2.fromOffset(v3 + v9, 0),
            Size = UDim2.new(1, -(v3 + v11), 1, 0),
            Text = v27.label,
            TextColor3 = if v29 then Color3.fromRGB(145, 145, 145) elseif v28 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(156, 220, 254),
            TextSize = scaleScriptEditorText(13, p1.fontSizeScale),
            Font = Enum.Font.RobotoMono,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd
        })

        local v34 = v32 + 3
        local createElement2 = src.createElement
        local t6 = {
            BackgroundTransparency = 1,
            ZIndex = 33,
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromOffset(v10, v3)
        }

        if v29 then
            t6.Text = "Deprecated"
            t6.TextColor3 = Color3.fromRGB(206, 145, 120)
        else
            t6.Text = v27.kind
            t6.TextColor3 = Color3.fromRGB(155, 155, 155)
        end

        t6.TextSize = scaleScriptEditorText(11, p1.fontSizeScale)
        t6.Font = Enum.Font.Arial
        t6.TextXAlignment = Enum.TextXAlignment.Left
        t4[v34] = createElement2("TextLabel", t6)
        table.insert(t2, (src.createFragment({
            [v27.kind .. "-" .. v27.label] = src.createElement("TextButton", t3, t4)
        })))
        n1 = v26
    end

    local t7 = {
        BorderSizePixel = 0,
        ZIndex = 31,
        Position = p1.position,
        Size = UDim2.fromOffset(v4, v17),
        BackgroundColor3 = Color3.fromRGB(37, 37, 38)
    }
    local t8 = {
        src.createElement("UIStroke", {
            Color = Color3.fromRGB(69, 69, 69),
            Thickness = scaleScriptEditorUi(1, p1.fontSizeScale)
        })
    }
    local v36 = #t8
    local t9 = {
        [src.Ref] = v18.value,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
        ScrollingEnabled = v15 < #p1.items,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        AutomaticCanvasSize = Enum.AutomaticSize.None,
        CanvasSize = UDim2.fromOffset(0, #p1.items * v3),
        ElasticBehavior = Enum.ElasticBehavior.Never,
        VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar,
        ScrollBarThickness = if v15 < #p1.items then scaleScriptEditorUi(6, p1.fontSizeScale) else 0,
        ScrollBarImageColor3 = Color3.fromRGB(121, 121, 121),
        ScrollBarImageTransparency = 0.2,
        ZIndex = 32
    }
    local t10 = {
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v37 = #t10

    for v38, v39 in t2 do
        t10[v37 + v38] = v39
    end

    t8[v36 + 1] = src.createElement("ScrollingFrame", t9, t10)

    return src.createElement("Frame", t7, t8)
end

return {
    SCRIPT_EDITOR_AUTOCOMPLETE_WIDTH = 360,
    SCRIPT_EDITOR_AUTOCOMPLETE_MAX_ITEMS = 8,
    SCRIPT_EDITOR_AUTOCOMPLETE_ROW_HEIGHT = 24,
    getScriptEditorAutocompleteWidth = function(p3) -- line: 11
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(360, p3)
    end,
    getScriptEditorAutocompleteRowHeight = function(p4) -- line: 14
        -- upvalues: scaleScriptEditorUi (copy)
        return scaleScriptEditorUi(24, p4)
    end,
    ScriptEditorAutocomplete = src2.new(src)(v2)
}
