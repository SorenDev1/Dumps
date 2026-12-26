-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ColorUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ColorUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local CaretToggle = RuntimeLib.import(script, script.Parent, "caret-toggle").CaretToggle

local function v1(p1, p2) -- line: 8
    -- upvalues: ColorUtil (copy), make (copy), src (copy), CaretToggle (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2 = useState(src.createRef())
    local v3 = useState(src.createRef())
    local v4, v5 = useState(false)
    local WindowFrameProps = p1.WindowFrameProps

    if WindowFrameProps ~= nil then
        WindowFrameProps = WindowFrameProps.BackgroundColor3
    end

    if WindowFrameProps == nil then
        WindowFrameProps = Color3.fromRGB(4, 5, 8)
    end

    useEffect(function() -- line: 23
        -- upvalues: v2 (copy), v3 (copy), make (copy)
        local v6 = v2:getValue()

        if v6 ~= nil then
            v6 = v6.Position
        end

        local v7 = v6

        make("UIDragDetector", {
            Parent = v2:getValue(),
            DragStyle = Enum.UIDragDetectorDragStyle.TranslatePlane,
            DragContinue = function(p3) -- DragContinue | line: 32
                -- upvalues: v7 (ref), v2 (copy), v3 (copy)
                local v8 = v3:getValue()
                local v9 = v2:getValue()

                if not (v8 and v9) then
                    return false
                end

                local AbsolutePosition, AbsoluteSize = v8.AbsolutePosition, v8.AbsoluteSize
                local v10 = p3.X >= AbsolutePosition.X and p3.X <= AbsolutePosition.X + AbsoluteSize.X
                local v11 = p3.Y >= AbsolutePosition.Y and p3.Y <= AbsolutePosition.Y + AbsoluteSize.Y

                if (not v10 or not v11) and v7 then
                    v9.Position = v7
                end
            end,
            DragStart = function(_) -- DragStart | line: 48
            end,
            DragEnd = function(_) -- DragEnd | line: 49
                -- upvalues: v7 (ref), v2 (copy)
                local v12 = v2:getValue()

                if v12 ~= nil then
                    v12 = v12.Position
                end

                v7 = v12
            end
        })
    end, {})

    local t1 = {
        Size = UDim2.fromScale(0.3, 0.3),
        BackgroundTransparency = 1,
        [src.Ref] = v2
    }
    local WindowFrameProps2 = p1.WindowFrameProps

    if WindowFrameProps2 then
        for v13, v14 in WindowFrameProps2 do
            t1[v13] = v14
        end
    end

    local v15 = not v4

    if v15 then
        local t2 = {
            BackgroundTransparency = 0.4,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0, 1),
            AnchorPoint = Vector2.new(0, 1),
            Size = UDim2.fromScale(1, 0.935),
            BackgroundColor3 = WindowFrameProps
        }
        local t3 = {}
        local v16 = #t3
        local v17 = p1[src.Children]

        if v17 then
            for v18, v19 in v17 do
                if type(v18) == "number" then
                    t3[v16 + v18] = v19
                else
                    t3[v18] = v19
                end
            end
        end

        v15 = src.createFragment({
            WindowContent = src.createElement("Frame", t2, t3)
        })
    end

    local t4 = {
        WindowHeader = src.createElement("ImageButton", {
            Size = UDim2.fromScale(1, 0.065),
            BackgroundColor3 = WindowFrameProps,
            BorderSizePixel = 0,
            [src.Ref] = v3,
            [src.Event.Activated] = function() -- line: 101
                -- upvalues: v4 (copy), v5 (copy)
                v5(not v4)
            end,
            ZIndex = 100
        }, {
            src.createElement("TextLabel", {
                TextScaled = true,
                TextTransparency = 0.3,
                BackgroundTransparency = 1,
                ZIndex = 100,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromScale(0.75, 0.7),
                Text = v4 and "OPEN" or "HIDE",
                TextColor3 = ColorUtil.WHITE
            }),
            src.createElement(CaretToggle, {
                InitialValue = v4,
                OnClick = function(p6) -- OnClick | line: 119
                    -- upvalues: v5 (copy)
                    v5(p6)
                end,
                FrameProps = {
                    ZIndex = 100
                }
            })
        })
    }
    local v21 = #t4

    if v15 then
        t4[v21 + 1] = v15
    end

    return src.createFragment({
        DragWindow = src.createElement("Frame", t1, t4)
    })
end

return {
    DragWindow = src2.new(src)(v1)
}
