-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local v1 = signal.new()
local v2 = signal.new()
local v3 = signal.new()

local function v4(_, p2) -- line: 11
    -- upvalues: Maid (copy), src (copy), images (copy), v1 (copy), v2 (copy), v3 (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState({})
    local v7, v8 = useState({})
    local v9, v10 = useState("")

    useEffect(function() -- line: 17
        -- upvalues: v6 (copy), v8 (copy), v10 (copy), Maid (copy), v1 (copy), v2 (copy), v3 (copy)
        local v11 = Maid.new()

        v11:GiveTask(v1:Connect(function(p3) -- line: 19
            -- upvalues: v6 (copy)
            v6(p3)
        end))
        v11:GiveTask(v3:Connect(function(p4) -- line: 22
            -- upvalues: v10 (copy)
            v10(p4)
        end))
        v11:GiveTask(v2:Connect(function(p5) -- line: 25
            -- upvalues: v8 (copy)
            v8(p5)
        end))

        return function() -- line: 28
            -- upvalues: v11 (copy)
            return v11:DoCleaning()
        end
    end, {})

    local function v12(p6) -- line: 32
        -- upvalues: v7 (copy), v9 (copy), src (copy), images (copy)
        local t1 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Size = if p6.id == v9 then UDim2.fromScale(1, 1) else UDim2.fromScale(0.8, 0.8),
            SizeConstraint = Enum.SizeConstraint.RelativeYY
        }
        local t2 = {
            ["Chimney-" .. p6.id] = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 25,
                Size = UDim2.fromScale(1, 1),
                Image = if p6.id == v9 then images.ui.kits.santa.selected_chimney else images.ui.kits.santa.unselected_chimney,
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            }),
            ["Chimney-" .. p6.id .. "-effect"] = src.createElement("ImageLabel", {
                BackgroundTransparency = 1,
                ZIndex = 30,
                Size = UDim2.fromScale(0.5, 0.5),
                Image = p6.effectImage,
                ScaleType = Enum.ScaleType.Fit,
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.6)
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                })
            })
        }
        local v14 = #t2
        local t4 = {
            ZIndex = 50,
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.1),
            AnchorPoint = Vector2.new(0.5, 1),
            Position = UDim2.fromScale(0.5, 1),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        }
        local t5 = {}
        local v15 = #t5
        local _UDim2 = UDim2
        local v16 = v7[p6.id]

        if v16 == nil then
            v16 = 1
        end

        local t6 = {
            Size = _UDim2.fromScale(v16, 1),
            ZIndex = 51,
            BackgroundColor3 = Color3.fromRGB(39, 231, 68),
            BorderSizePixel = 0
        }

        t5[v15 + 1] = src.createElement("Frame", t6)
        t2[v14 + 1] = src.createElement("Frame", t4, t5)

        return src.createElement("Frame", t1, t2)
    end

    local v18 = table.create(#v5)

    for v19, v20 in v5 do
        v18[v19] = v12(v20, v19 - 1, v5)
    end

    local t7 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.55, 0.15)
    }
    local t8 = {
        src.createElement("UIListLayout", {
            HorizontalFlex = "SpaceEvenly",
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder
        })
    }
    local v21 = #t8

    for v22, v23 in v18 do
        t8[v21 + v22] = v23
    end

    return src.createElement("Frame", t7, t8)
end

return {
    chimneyUpdate = v1,
    chimneyHealthUpdate = v2,
    selectChimney = v3,
    SantaChimneyBar = src2.new(src)(v4)
}
