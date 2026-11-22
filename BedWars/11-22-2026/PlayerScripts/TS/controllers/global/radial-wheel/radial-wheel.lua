-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, Empty = out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local SLICE_META = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "radial-wheel", "radial-wheel-type").SLICE_META

local function v1(p1, p2) -- line: 12
    -- upvalues: DeviceUtil (copy), Empty (copy), KnitClient (copy), Maid (copy), src (copy), UserInputService (copy), SLICE_META (copy)
    local useEffect, useState = p2.useEffect, p2.useState
    local v2, v3 = useState(-1)
    local v4 = useState(function() -- line: 16
        -- upvalues: src (copy)
        return src.createRef()
    end)
    local numSlices = p1.numSlices
    local v5 = SLICE_META[numSlices]
    local v6 = 250 - v5.imageSize.X
    local v7 = 360 / numSlices
    local v8 = if numSlices <= 8 then 87 else math.min(87, math.sin(3.141592653589793 / numSlices) * 384 / 1.4142135623730951 - 4)
    local image = v5.image
    local t1 = {}
    local n1 = 0
    local v11 = false

    while true do
        if v11 then
            n1 += 1
        else
            v11 = true
        end

        if n1 < numSlices then
            table.insert(t1, n1)
            continue
        end

        break
    end

    useEffect(function() -- line: 42
        -- upvalues: p1 (copy), v3 (copy), v4 (copy), numSlices (copy), v6 (copy), v7 (copy), Maid (copy), UserInputService (copy)
        local v12 = Maid.new()
        local v13 = v4:getValue()
        local t2 = {
            Enum.UserInputType.MouseMovement
        }

        v3(-1)
        v12:GiveTask(UserInputService.InputChanged:Connect(function(p3) -- line: 48
            -- upvalues: v13 (copy), t2 (copy), p1 (copy), v3 (copy), numSlices (copy), v6 (copy), v7 (copy)
            local UserInputType = p3.UserInputType

            if table.find(t2, UserInputType) ~= nil then
                local t3 = {
                    Enum.UserInputState.Begin,
                    Enum.UserInputState.Change
                }
                local UserInputState = p3.UserInputState

                if table.find(t3, UserInputState) ~= nil then
                    local v14 = v13

                    if v13 ~= nil then
                        v14 = v13.Parent
                    end

                    if v14 then
                        local v15 = (Vector2.new(p3.Position.X, p3.Position.Y) - v13.AbsolutePosition) / v13.AbsoluteSize - Vector2.new(0.5, 0.5)

                        if not (v15.Magnitude < v6 / 250 / 2) and not (p1.limitHoverDistance and v15.Magnitude > 0.5) then
                            local v16 = math.atan2(v15.Y, v15.X)
                            local _math = math
                            local v17 = math.deg(v16)
                            local angleOffset = p1.angleOffset

                            if angleOffset == nil then
                                angleOffset = 0
                            end

                            local v18 = (v17 - angleOffset) / v7

                            v3(_math.floor(v18) % numSlices)

                            return
                        end

                        v3(-1)
                    end
                end
            end

            return nil
        end))

        return function() -- line: 95
            -- upvalues: v12 (copy)
            v12:DoCleaning()
        end
    end, {
        numSlices,
        p1.angleOffset,
        p1.limitHoverDistance
    })
    useEffect(function() -- line: 99
        -- upvalues: p1 (copy)
        return function() -- line: 100
            -- upvalues: p1 (copy)
            local onClose = p1.onClose

            if onClose ~= nil then
                onClose = onClose()
            end

            return onClose
        end
    end, {})
    useEffect(function() -- line: 108
        -- upvalues: p1 (copy), v2 (copy), KnitClient (copy), Maid (copy), UserInputService (copy)
        local v20 = Maid.new()

        v20:GiveTask(UserInputService.InputEnded:Connect(function(p4) -- line: 111
            -- upvalues: p1 (copy), v2 (copy), KnitClient (copy)
            if p4 ~= p1.inputObject then
                return nil
            end

            if v2 >= 0 then
                local v21 = p1.entries[v2 + 1]

                if v21 ~= nil then
                    v21.onSelect()
                end
            end

            KnitClient.Controllers.RadialWheelController:closeRadialWheel()
        end))

        return function() -- line: 123
            -- upvalues: v20 (copy)
            v20:DoCleaning()
        end
    end, {
        v2,
        p1.entries,
        p1.inputObject
    })

    local function v22(p5) -- line: 127
        return p5.UserInputType == Enum.UserInputType.MouseButton1 or p5.UserInputType == Enum.UserInputType.Touch or p5.KeyCode == Enum.KeyCode.ButtonR2
    end

    useEffect(function() -- line: 146
        -- upvalues: p1 (copy), v4 (copy), numSlices (copy), v6 (copy), v7 (copy), Maid (copy), UserInputService (copy)
        if not p1.enableClickToSelect then
            return nil
        end

        local v23 = Maid.new()
        local v24 = v4:getValue()

        v23:GiveTask(UserInputService.InputEnded:Connect(function(p6) -- line: 152
            -- upvalues: v24 (copy), p1 (copy), numSlices (copy), v6 (copy), v7 (copy)
            if p6.UserInputType ~= Enum.UserInputType.MouseButton1 and p6.UserInputType ~= Enum.UserInputType.Touch and p6.KeyCode ~= Enum.KeyCode.ButtonR2 then
                return nil
            end

            local v25 = v24

            if v24 ~= nil then
                v25 = v24.Parent
            end

            if not v25 then
                return nil
            end

            local v26 = (Vector2.new(p6.Position.X, p6.Position.Y) - v24.AbsolutePosition) / v24.AbsoluteSize - Vector2.new(0.5, 0.5)

            if v26.Magnitude < v6 / 250 / 2 or p1.limitHoverDistance and v26.Magnitude > 0.5 then
                return nil
            end

            local v27 = math.atan2(v26.Y, v26.X)
            local _math = math
            local v28 = math.deg(v27)
            local angleOffset = p1.angleOffset

            if angleOffset == nil then
                angleOffset = 0
            end

            local v29 = (v28 - angleOffset) / v7
            local v30 = _math.floor(v29) % numSlices
            local v31 = p1.entries[v30 + 1]

            if v31 ~= nil then
                v31.onSelect()
            end
        end))

        return function() -- line: 193
            -- upvalues: v23 (copy)
            v23:DoCleaning()
        end
    end, {
        numSlices,
        p1.angleOffset,
        p1.limitHoverDistance,
        p1.enableClickToSelect,
        p1.entries
    })

    local t4 = {
        Size = p1.Size or UDim2.fromScale(1, 1),
        Position = p1.Position,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1,
        [src.Ref] = v4
    }
    local t5 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 1
        })
    }
    local v32 = #t5
    local v33

    if v2 == -1 then
        v33 = false
    else
        local v34 = if v2 < #p1.entries then p1.entries[v2 + 1] else nil

        if v34 then
            local t6 = {
                BackgroundTransparency = 0.45,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.fromScale(0.528, 0.528),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            }
            local t7 = {}
            local v35 = #t7
            local t8 = {
                Text = v34.title
            }
            local _UDim2 = UDim2
            local description = v34.description

            t8.Position = _UDim2.fromScale(0.5, if description == "" then 0.5 elseif description then 0.15 else 0.5)

            local description2 = v34.description

            t8.AnchorPoint = Vector2.new(0.5, (description2 == "" or not description2) and 0.5 or 0)
            t8.Size = UDim2.fromScale(0.75, 0.2)
            t8.FontFace = Font.fromName("Roboto", Enum.FontWeight.SemiBold)
            t8.TextScaled = true
            t8.BackgroundTransparency = 1
            t8.TextColor3 = Color3.fromRGB(255, 255, 255)
            t7[v35 + 1] = src.createElement("TextLabel", t8)

            local v36 = v34.description ~= nil and src.createElement("TextLabel", {
                TextScaled = true,
                BackgroundTransparency = 1,
                Text = v34.description,
                Position = UDim2.fromScale(0.5, 0.37),
                AnchorPoint = Vector2.new(0.5, 0),
                Size = UDim2.fromScale(0.925, 0.45),
                Font = Enum.Font.Roboto,
                TextColor3 = Color3.fromRGB(255, 255, 255)
            }, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = DeviceUtil.isSmallScreen() and 16 or 22
                })
            })

            if v36 then
                t7[v35 + 2] = v36
            end

            t7[#t7 + 1] = src.createElement("UICorner", {
                CornerRadius = UDim.new(1, 0)
            })
            v33 = src.createFragment({
                HoveredEntry = src.createElement("Frame", t6, t7)
            })
        else
            v33 = src.createFragment()
        end
    end

    if v33 then
        t5[v32 + 1] = v33
    end

    local v37 = #t5

    local function v38(p7) -- line: 267
        -- upvalues: p1 (copy), v2 (copy), v5 (copy), v6 (copy), v7 (copy), image (copy), v8 (copy), DeviceUtil (copy), Empty (copy), src (copy)
        local v39 = if p7 < #p1.entries then p1.entries[p7 + 1] else nil
        local angleOffset = p1.angleOffset

        if angleOffset == nil then
            angleOffset = 0
        end

        local v40 = angleOffset + (p7 + 0.5) * v7
        local v41 = math.rad(v40)
        local v42 = 0.5 + math.cos(v41) * (v6 / 250 / 2 + v5.imageSize.X / 2 / 500)
        local v43 = 0.5 + math.sin(v41) * (v6 / 250 / 2 + v5.imageSize.X / 2 / 500)
        local v44 = UDim2.fromScale(v5.imageSize.X / 500, v5.imageSize.Y / 500)
        local v45 = UDim2.fromScale((192 - (250 - v5.imageSize.X)) / v5.imageSize.X, 0.5)
        local t11 = {
            Image = image,
            Position = UDim2.fromScale(v42, v43),
            Rotation = v40,
            Size = v44,
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
            ImageColor3 = if p1.highlightSlice == p7 then Color3.fromRGB(255, 255, 255) else Color3.fromRGB(0, 0, 0),
            ImageTransparency = if v2 == p7 then 0.05 elseif p1.highlightSlice == p7 then 0.15 else 0.45,
            ScaleType = Enum.ScaleType.Fit,
            [src.Event.Activated] = function() -- line: 289
                -- upvalues: v39 (copy), DeviceUtil (copy)
                if DeviceUtil.isGamepadControls() and v39 ~= nil then
                    v39.onSelect()
                end
            end
        }
        local t12 = {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = v5.imageSize.X / v5.imageSize.Y
            })
        }
        local v46 = #t12
        local v47 = v39 and src.createElement(Empty, {
            BackgroundTransparency = 1,
            Size = UDim2.fromScale(v8 / 500 / v44.X.Scale, v8 / 500 / v44.Y.Scale),
            Rotation = -v40,
            Position = v45,
            AnchorPoint = Vector2.new(0.5, 0.5)
        }, {
            src.createElement("UIAspectRatioConstraint", {
                AspectRatio = 1
            }),
            v39.element
        })

        if v47 then
            t12[v46 + 1] = v47
        end

        return src.createFragment({
            ["Slice" .. tostring(p7)] = src.createElement("ImageButton", t11, t12)
        })
    end

    local v48 = table.create(#t1)

    for v49, v50 in t1 do
        v48[v49] = v38(v50, v49 - 1, t1)
    end

    for v51, v52 in v48 do
        t5[v37 + v51] = v52
    end

    return src.createElement("Frame", t4, t5)
end

return {
    RadialWheel = src2.new(src)(v1)
}
