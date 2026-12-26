-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CLUE_TO_TEXTURE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "scene", "constants", "halloween-graveyard-scene-constants").CLUE_TO_TEXTURE

local function v1(p1, p2) -- line: 6
    -- upvalues: src (copy), CLUE_TO_TEXTURE (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState({})

    useEffect(function() -- line: 10
        -- upvalues: p1 (copy), v3 (copy)
        local connection = p1.clueDiscoveredSignal:Connect(function(p3) -- line: 11
            -- upvalues: v3 (copy)
            v3(function(p4) -- line: 12
                -- upvalues: p3 (copy)
                local t1 = {}
                local v4 = #t1
                local v5 = #p4

                table.move(p4, 1, v5, v4 + 1, t1)
                t1[v4 + v5 + 1] = p3

                return t1
            end)
        end)

        return function() -- line: 22
            -- upvalues: connection (copy)
            connection:Disconnect()
        end
    end, {})

    local t2 = {
        ResetOnSpawn = true
    }
    local t3 = {}
    local _ = #t3
    local t4 = {
        BorderSizePixel = 0,
        Transparency = 1,
        Size = UDim2.fromScale(1, 1)
    }
    local t5 = {}
    local _ = #t5

    local function v6(p5, p6) -- line: 38
        -- upvalues: src (copy), CLUE_TO_TEXTURE (copy)
        return src.createElement("ImageLabel", {
            BackgroundTransparency = 1,
            SizeConstraint = "RelativeYY",
            ScaleType = "Fit",
            Image = CLUE_TO_TEXTURE[p5],
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = 2 + p6,
            ImageColor3 = Color3.fromRGB(78, 252, 223)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            })
        })
    end

    local v8 = table.create(#v2)

    for v9, v10 in v2 do
        v8[v9] = v6(v10, v9 - 1, v2)
    end

    local t6 = {
        BorderSizePixel = 0,
        Transparency = 1,
        Size = UDim2.fromOffset(125, 50),
        AnchorPoint = Vector2.new(0, 1),
        Position = UDim2.fromScale(0.015, 0.985)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4)
        }),
        src.createElement("TextLabel", {
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            Text = "CLUES: " .. tostring(#v2) .. "/3",
            Size = UDim2.fromScale(0.6, 1),
            Font = Enum.Font.RobotoMono,
            TextColor3 = Color3.fromRGB(255, 255, 255)
        })
    }
    local v13 = #t8

    for v14, v15 in v8 do
        t8[v13 + v14] = v15
    end

    t5.DiscoveredContainer = src.createElement("Frame", t6, t8)
    t3.ScreenContainer = src.createElement("Frame", t4, t5)

    return src.createElement("ScreenGui", t2, t3)
end

return {
    ClueHud = src2.new(src)(v1)
}
