-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local v1 = RuntimeLib.import(script, script.Parent.Parent, "halloween-ability-selection-constants")
local ClassSelectionAnimation, ClassSelectionColors = v1.ClassSelectionAnimation, v1.ClassSelectionColors

local function v2(p1, p2) -- line: 14
    -- upvalues: src (copy), TweenService (copy), ClassSelectionAnimation (copy), ClassSelectionColors (copy)
    local useEffect, useMemo = p2.useEffect, p2.useMemo
    local v3 = useMemo(function() -- line: 17
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local v4 = useMemo(function() -- line: 20
        -- upvalues: src (copy)
        return src.createRef()
    end, {})
    local SECTION_SLIDE_OFFSET = ClassSelectionAnimation.SECTION_SLIDE_OFFSET

    useEffect(function() -- line: 24
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), TweenService (copy), ClassSelectionAnimation (copy)
        local v5 = v3:getValue()
        local v6 = v4:getValue()

        if not v5 or not v6 then
            return nil
        end

        local v7 = TweenInfo.new(ClassSelectionAnimation.SECTION_ENTER, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, p1.Tier * ClassSelectionAnimation.SECTION_STAGGER)
        local v8 = TweenService:Create(v5, v7, {
            GroupTransparency = 0
        })
        local v9 = TweenService:Create(v6, v7, {
            PaddingTop = UDim.new(),
            PaddingBottom = UDim.new()
        })

        v8:Play()
        v9:Play()

        return function() -- line: 40
            -- upvalues: v8 (copy), v9 (copy)
            v8:Cancel()
            v9:Cancel()
        end
    end, {})

    local t1 = {
        [src.Ref] = v3,
        LayoutOrder = p1.LayoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        GroupTransparency = 1
    }
    local t2 = {
        src.createElement("UIPadding", {
            [src.Ref] = v4,
            PaddingTop = UDim.new(0, SECTION_SLIDE_OFFSET),
            PaddingBottom = UDim.new(0, -SECTION_SLIDE_OFFSET)
        }),
        src.createElement("UIListLayout", {
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 10)
        }),
        Title = src.createElement("TextLabel", {
            LayoutOrder = 0,
            BackgroundTransparency = 1,
            TextSize = 20,
            Size = UDim2.new(1, 0, 0, 28),
            Text = p1.Title,
            Font = Enum.Font.GothamBlack,
            TextColor3 = ClassSelectionColors.HIGHLIGHT,
            TextXAlignment = Enum.TextXAlignment.Left
        })
    }
    local v10 = #t2
    local v11 = p1[src.Children]

    if v11 then
        for v12, v13 in v11 do
            if type(v12) == "number" then
                t2[v10 + v12] = v13
            else
                t2[v12] = v13
            end
        end
    end

    return src.createElement("CanvasGroup", t1, t2)
end

return {
    HalloweenClassInfoSection = src2.new(src)(v2)
}
