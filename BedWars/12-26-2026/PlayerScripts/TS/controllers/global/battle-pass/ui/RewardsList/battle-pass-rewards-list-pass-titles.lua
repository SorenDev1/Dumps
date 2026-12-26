-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local ColorUtil, GetUIScaleAncestors = out.ColorUtil, out.GetUIScaleAncestors
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), GetUIScaleAncestors (copy), src (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()

    useEffect(function() -- line: 13
        -- upvalues: p1 (copy), v2 (copy), GetUIScaleAncestors (copy)
        local function v3() -- line: 14
            -- upvalues: p1 (copy), v2 (copy), GetUIScaleAncestors (copy)
            local v4 = v2:getValue()
            local v5 = GetUIScaleAncestors(v4)

            local function v6(p3) -- line: 19
                return p3.Scale
            end

            local v8 = table.create(#v5)

            for v9, v10 in v5 do
                local _ = v9 - 1

                v8[v9] = v10.Scale
            end

            local function v11(p4, p5) -- line: 28
                return p4 * p5
            end

            local n1 = 1

            for i = 1, #v8 do
                local v13 = v8[i]
                local _ = i - 1

                n1 *= v13
            end

            if not v4 then
                return
            end

            local v14 = v4.Parent.AbsoluteSize.Y * p1.Size.Y.Scale / n1

            v4.Position = UDim2.new(0, (-v4.AbsoluteSize.X + 8) / 2 / n1, 0, (v14 - 11) / 2)
            v4.Size = UDim2.new(0, v14, 0, 16)
        end

        local connection = v2:getValue():GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- line: 46
            -- upvalues: v3 (copy)
            v3()
        end)

        return function() -- line: 49
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t1 = {
        Position = UDim2.fromScale(0, 0),
        Size = UDim2.new(0, 0, 1, 0),
        Rotation = -90,
        BackgroundTransparency = 1,
        LayoutOrder = p1.LayoutOrder,
        [src.Ref] = v2
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 2)
        }),
        src.createElement("Frame", {
            BackgroundTransparency = 1,
            LayoutOrder = 3,
            Size = UDim2.new(0.1, 0, 0, 16)
        }),
        src.createElement("TextLabel", {
            Text = "Free Pass",
            TextTransparency = 0.3,
            TextSize = 16,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            Size = UDim2.new(0.4, 0, 0, 16),
            TextXAlignment = Enum.TextXAlignment.Center,
            TextColor3 = ColorUtil.WHITE,
            Font = Enum.Font.Roboto
        })
    }
    local v15 = #t2
    local v16 = p1.ShowPaidTrack and src.createElement("TextLabel", {
        Text = "Premium Pass",
        TextSize = 16,
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 1,
        Size = UDim2.new(0.5, -8, 0, 16),
        TextXAlignment = Enum.TextXAlignment.Center,
        TextColor3 = ColorUtil.WHITE,
        Font = Enum.Font.Roboto
    })

    if v16 then
        t2[v15 + 1] = v16
    end

    return src.createFragment({
        BattlePassTitles = src.createElement("Frame", t1, t2)
    })
end

return {
    BattlePassRewardsListPassTitles = src2.new(src)(v1)
}
