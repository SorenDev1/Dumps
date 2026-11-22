-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local RadialWheel = RuntimeLib.import(script, script.Parent, "radial-wheel").RadialWheel
local t1 = {
    4, 5, 6, 7, 8, 9, 10, 11,
    12, 13, 14, 15, 16, 17, 18, 19,
    20
}

local function v1(_, p2) -- line: 8
    -- upvalues: Empty (copy), src (copy), RadialWheel (copy), t1 (copy)
    local useState = p2.useState
    local v2, v3 = useState(8)
    local v4, v5 = useState(0)
    local t2 = {}
    local n1 = 0
    local v6 = false

    while true do
        local v7 = n1

        if v6 then
            n1 += 1
            v7 = n1
        else
            v6 = true
        end

        if n1 < v2 then
            table.insert(t2, {
                element = src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    TextScaled = true,
                    Text = tostring(n1 + 1),
                    Size = UDim2.fromScale(1, 1),
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    Font = Enum.Font.Roboto
                }),
                title = "Slot " .. tostring(n1 + 1),
                description = tostring(v2) .. " slices",
                onSelect = function() -- onSelect | line: 37
                    -- upvalues: v5 (copy), v7 (ref)
                    return v5(v7)
                end
            })
            n1 = v7
            continue
        end

        break
    end

    local t5 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t6 = {}
    local v10 = #t6

    local function v11(p3) -- line: 50
        -- upvalues: v2 (copy), v3 (copy), v5 (copy), src (copy)
        return src.createFragment({
            [tostring(p3)] = src.createElement("TextButton", {
                Text = tostring(p3),
                LayoutOrder = p3,
                BackgroundColor3 = if p3 == v2 then Color3.fromRGB(65, 110, 180) else Color3.fromRGB(45, 45, 45),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Font = Enum.Font.Roboto,
                TextSize = 16,
                [src.Event.Activated] = function() -- line: 59
                    -- upvalues: p3 (copy), v3 (copy), v5 (copy)
                    v3(p3)
                    v5(0)
                end
            })
        })
    end

    local v13 = table.create(#t1)

    for v14, v15 in t1 do
        v13[v14] = v11(v15, v14 - 1, t1)
    end

    local t9 = {
        Size = UDim2.new(1, 0, 0, 68)
    }
    local t10 = {
        src.createElement("UIGridLayout", {
            FillDirectionMaxCells = 9,
            CellSize = UDim2.new(0.1111111111111111, -4, 0, 30),
            CellPadding = UDim2.fromOffset(4, 4),
            SortOrder = Enum.SortOrder.LayoutOrder,
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        })
    }
    local v16 = #t10

    for v17, v18 in v13 do
        t10[v16 + v17] = v18
    end

    t6[v10 + 1] = src.createElement(Empty, t9, t10)
    t6[v10 + 2] = src.createElement(Empty, {
        Position = UDim2.fromOffset(0, 80),
        Size = UDim2.new(1, 0, 1, -80)
    }, {
        [tostring(v2)] = src.createElement(RadialWheel, {
            angleOffset = 270,
            limitHoverDistance = true,
            enableClickToSelect = true,
            numSlices = v2,
            entries = t2,
            highlightSlice = v4,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(0.9, 0.9)
        })
    })

    return src.createElement(Empty, t5, t6)
end

local v19 = src2.new(src)(v1)

return function(p4) -- line: 107
    -- upvalues: src (copy), v19 (copy)
    local v20 = src.mount(src.createElement(v19), p4)

    return function() -- line: 109
        -- upvalues: v20 (copy), src (copy)
        return src.unmount(v20)
    end
end
