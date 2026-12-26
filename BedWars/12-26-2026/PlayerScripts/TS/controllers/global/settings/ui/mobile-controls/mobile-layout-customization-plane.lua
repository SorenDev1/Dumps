-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local UserInputService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").UserInputService
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local MobileLayoutUtil = RuntimeLib.import(script, script.Parent, "mobile-layout-util").MobileLayoutUtil
local t1 = {
    KitPrimary = "Kit1",
    KitSecondary = "Kit2",
    KitTertiary = "Kit3",
    ItemPrimary = "Item1",
    ItemSecondary = "Item2",
    MiscPrimary = "Misc1",
    MiscSecondary = "Misc2"
}
local ButtonMaxSize, ButtonMinSize = MobileLayoutUtil.ButtonMaxSize, MobileLayoutUtil.ButtonMinSize
local v1 = signal.new()
local v2 = signal.new()

local function v3(p1, p2) -- line: 25
    -- upvalues: MapUtil (copy), Maid (copy), make (copy), src (copy), UserInputService (copy), Theme (copy), MobileLayoutUtil (copy), t1 (copy), ButtonMaxSize (copy), ButtonMinSize (copy), v1 (copy), v2 (copy)
    local useEffect, useState, _ = p2.useEffect, p2.useState, p2.useValue
    local v4 = useState(src.createRef())
    local v5 = Maid.new()

    useEffect(function() -- line: 31
        -- upvalues: p1 (copy), Maid (copy), make (copy), v1 (copy), v2 (copy)
        local v6 = Maid.new()

        local function v7(p3) -- line: 33
            -- upvalues: make (copy), v1 (copy), v2 (copy)
            local v8 = make("UIDragDetector", {
                Enabled = true,
                Parent = p3,
                BoundingBehavior = Enum.UIDragDetectorBoundingBehavior.Automatic
            })

            return {
                v8,
                v8.DragStart:Connect(function() -- line: 39
                    -- upvalues: p3 (copy), v1 (copy)
                    v1:Fire(p3)
                end),
                (v8.DragEnd:Connect(function() -- line: 42
                    -- upvalues: p3 (copy), v2 (copy)
                    v2:Fire(p3)
                end))
            }
        end

        task.delay(1, function() -- line: 47
            -- upvalues: v6 (copy), v7 (copy), p1 (copy)
            for v9, _ in p1.imageButtons do
                local v10 = v7(v9:getValue())
                local _ = v10[1]
                local v11 = v10[2]
                local v12 = v10[3]

                v6:GiveTask(v11)
                v6:GiveTask(v12)
            end

            for v13, _ in p1.textButtons do
                local v14 = v7(v13:getValue())
                local _ = v14[1]
                local v15 = v14[2]
                local v16 = v14[3]

                v6:GiveTask(v15)
                v6:GiveTask(v16)
            end
        end)

        return function() -- line: 73
            -- upvalues: v6 (copy)
            return v6:DoCleaning()
        end
    end, {})
    useEffect(function() -- line: 77
        -- upvalues: p1 (copy), v5 (copy), UserInputService (copy), ButtonMaxSize (copy), ButtonMinSize (copy), v1 (copy), v2 (copy)
        v5:DoCleaning()
        v5:GiveTask(UserInputService.TouchPinch:Connect(function(_, p5, _, p7) -- line: 79
            -- upvalues: p1 (copy), ButtonMaxSize (copy), ButtonMinSize (copy), v1 (copy), v2 (copy)
            local currentlySelected = p1.currentlySelected
            local v17 = if currentlySelected == nil then currentlySelected else currentlySelected.AbsoluteSize

            if not v17 then
                return nil
            end

            local v18 = if p5 > 1 then math.min(ButtonMaxSize - v17.Y, (math.min(ButtonMaxSize - v17.X, 2))) else math.min(v17.Y - ButtonMinSize, (math.min(v17.X - ButtonMinSize, 2))) * -1

            currentlySelected.Size += UDim2.fromOffset(v18, v18)

            if p7 == Enum.UserInputState.End then
                v2:Fire(p1.currentlySelected)
            elseif p7 == Enum.UserInputState.Begin then
                v1:Fire(p1.currentlySelected)
            end
        end))

        return function() -- line: 100
            -- upvalues: v5 (copy)
            v5:DoCleaning()
        end
    end, { p1.currentlySelected })

    local v25 = MapUtil.entries(p1.imageButtons)

    local function v26(p8) -- line: 105
        -- upvalues: p1 (copy), src (copy), MobileLayoutUtil (copy)
        local v27 = p8[1]
        local v28 = p8[2]

        return src.createFragment({
            ["Layout-" .. v28.buttonType] = src.createElement("ImageButton", {
                [src.Ref] = v27,
                Image = MobileLayoutUtil.getImage(v28.buttonType),
                ImageRectSize = MobileLayoutUtil.getImageRectSize(v28.buttonType),
                ImageRectOffset = MobileLayoutUtil.getImageRectOffset(v28.buttonType),
                ImageTransparency = 0.2,
                BackgroundTransparency = 1,
                Size = v28.size,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = v28.position,
                [src.Event.TouchTap] = function() -- line: 119
                    -- upvalues: v27 (copy), p1 (copy)
                    p1.setCurrentlySelected(v27:getValue())
                end
            }, {
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = not (p1.currentlySelected and p1.currentlySelected == v27:getValue()) and 0 or 2,
                    Color = Color3.fromRGB(255, 80, 80),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })
            })
        })
    end

    local v33 = table.create(#v25)

    for v34, v35 in v25 do
        v33[v34] = v26(v35, v34 - 1, v25)
    end

    local t5 = {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 0.07,
        BackgroundColor3 = Theme.Gray,
        ScaleType = Enum.ScaleType.Crop,
        Selectable = false,
        AutoButtonColor = false,
        Active = true,
        Modal = true,
        [src.Ref] = v4
    }
    local t6 = {}
    local v36 = #t6

    for v37, v38 in v33 do
        t6[v36 + v37] = v38
    end

    local v39 = #t6
    local v40 = MapUtil.entries(p1.textButtons)

    local function v41(p9) -- line: 161
        -- upvalues: p1 (copy), src (copy), t1 (copy)
        local v42 = p9[1]
        local v43 = p9[2]
        local t7 = {
            [src.Ref] = v42
        }
        local v44 = t1[v43.buttonType]

        if v44 == nil then
            v44 = v43.buttonType
        end

        t7.Text = "<b>" .. v44 .. "</b>"
        t7.FontFace = Font.fromName("Roboto")
        t7.RichText = true
        t7.LineHeight = 2
        t7.TextScaled = true
        t7.TextColor3 = Color3.fromRGB(255, 255, 255)
        t7.BackgroundColor3 = Color3.fromRGB(255, 191, 66)
        t7.BackgroundTransparency = 0.2
        t7.AnchorPoint = Vector2.new(0.5, 0.5)
        t7.Size = v43.size
        t7.Position = v43.position

        t7[src.Event.TouchTap] = function() -- line: 183
            -- upvalues: v42 (copy), p1 (copy)
            p1.setCurrentlySelected(v42:getValue())
        end

        return src.createFragment({
            ["Layout-" .. v43.buttonType] = src.createElement("TextButton", t7, {
                src.createElement("UITextSizeConstraint", {
                    MaxTextSize = 16
                }),
                src.createElement("UIAspectRatioConstraint", {
                    AspectRatio = 1
                }),
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(1, 0)
                }),
                src.createElement("UIStroke", {
                    Thickness = not (p1.currentlySelected and p1.currentlySelected == v42:getValue()) and 0 or 2,
                    Color = Color3.fromRGB(255, 80, 80),
                    ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                })
            })
        })
    end

    local v50 = table.create(#v40)

    for v51, v52 in v40 do
        v50[v51] = v41(v52, v51 - 1, v40)
    end

    for v53, v54 in v50 do
        t6[v39 + v53] = v54
    end

    return src.createFragment({
        MobileLayoutPositioningContainer = src.createElement("ImageButton", t5, t6)
    })
end

return {
    ButtonUpdateStartSignal = v1,
    ButtonUpdateEndSignal = v2,
    MobileLayoutCustomizationPlane = src2.new(src)(v3)
}
