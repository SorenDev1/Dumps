-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local CircularSpinner, ColorUtil, DeviceUtil, Empty = out.CircularSpinner, out.ColorUtil, out.DeviceUtil, out.Empty
local UIUtil = out.UIUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local TweenService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").TweenService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents

local function v1(p1, p2) -- line: 14
    -- upvalues: CircularSpinner (copy), ColorUtil (copy), DeviceUtil (copy), Empty (copy), UIUtil (copy), Maid (copy), src (copy), TweenService (copy), ClientSyncEvents (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = src.createRef()
    local v3 = src.createRef()
    local v4 = src.createRef()

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v2 (copy), v3 (copy), v4 (copy), ColorUtil (copy), UIUtil (copy), Maid (copy), TweenService (copy), ClientSyncEvents (copy)
        local v5 = v4:getValue()
        local v6 = v3:getValue()
        local v7 = v2:getValue()
        local v8 = Maid.new()
        local v9 = false

        if v5 and v6 then
            if p1.DisableEnterFade then
                v6.Transparency = 1
            else
                local v10 = UIUtil:setContainerTransparency(v5, 1, {
                    onCleanUpTweenInfo = TweenInfo.new(0.5)
                })

                v6.BackgroundColor3 = ColorUtil.BLACK
                v6.Transparency = 1

                local v11 = TweenService:Create(v6, TweenInfo.new(1), {
                    BackgroundTransparency = 0
                })

                v11:Play()
                v8:GiveTask(v11.Completed:Connect(function() -- line: 41
                    -- upvalues: v6 (copy), v10 (copy), TweenService (copy)
                    TweenService:Create(v6, TweenInfo.new(1), {
                        BackgroundTransparency = 1
                    }):Play()
                    v10:DoCleaning()
                end))
            end
        end

        if v7 then
            TweenService:Create(v7, TweenInfo.new(30), {
                Offset = Vector2.new(0.15, 0)
            }):Play()
        end

        if v5 then
            ClientSyncEvents.SceneLoadingScreenEnd:connect(function(p3) -- line: 60
                -- upvalues: v5 (copy), v6 (copy), v9 (ref), ColorUtil (copy), UIUtil (copy), TweenService (copy)
                if v9 then
                    return nil
                end

                v9 = true
                p3:setEndAnimationLength(3)

                if not (v6 and v5) then
                    return
                end

                v6.BackgroundColor3 = ColorUtil.BLACK
                TweenService:Create(v6, TweenInfo.new(1), {
                    BackgroundTransparency = 0
                }):Play()
                task.delay(1, function() -- line: 72
                    -- upvalues: v5 (copy), v6 (copy), UIUtil (copy), TweenService (copy)
                    UIUtil:setContainerTransparency(v5, 1, {})
                    TweenService:Create(v6, TweenInfo.new(1), {
                        BackgroundTransparency = 1
                    }):Play()
                end)
            end)
        end

        return function() -- line: 83
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end)

    local t1 = {
        DisplayOrder = 1000,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }
    local t2 = {}
    local v12 = #t2
    local t3 = {
        BlackOverlay = src.createFragment({
            BlackOverlay = src.createElement("Frame", {
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = ColorUtil.BLACK,
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                ZIndex = 20,
                [src.Ref] = v3
            })
        })
    }
    local _ = #t3
    local t4 = {
        Size = UDim2.fromScale(1, 1),
        Image = p1.BackgroundImage,
        BackgroundTransparency = 1,
        BackgroundColor3 = Color3.fromRGB(0, 0, 0),
        ScaleType = "Crop",
        ZIndex = 1,
        [src.Ref] = v4
    }
    local t5 = {
        BlackOverlay = src.createElement("Frame", {
            BackgroundTransparency = 0.7,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = ColorUtil.BLACK
        })
    }
    local _ = #t5
    local t6 = {
        BorderSizePixel = 0,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = ColorUtil.WHITE
    }
    local t7 = {}
    local v13 = #t7
    local t8 = {
        Rotation = -30,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, ColorUtil.BLACK),
            ColorSequenceKeypoint.new(1, ColorUtil.BLACK)
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.3),
            NumberSequenceKeypoint.new(0.3, 0.3),
            NumberSequenceKeypoint.new(1, 1)
        })
    }
    local BackgroundGradient = p1.BackgroundGradient

    if BackgroundGradient then
        for v14, v15 in BackgroundGradient do
            t8[v14] = v15
        end
    end

    t8.Offset = Vector2.new(-0.1, 0)
    t8[src.Ref] = v2
    t7[v13 + 1] = src.createElement("UIGradient", t8)
    t5.OverlayGradient = src.createElement("Frame", t6, t7)

    local t9 = {
        Size = UDim2.fromScale(1, 1)
    }
    local createElement = src.createElement

    if DeviceUtil.isSmallScreen() then
    end

    local t10 = {}

    t10.PaddingTop = UDim.new(0.05, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t10.PaddingBottom = UDim.new(0.05, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t10.PaddingLeft = UDim.new(0.03, 0)

    if DeviceUtil.isSmallScreen() then
    end

    t10.PaddingRight = UDim.new(0.03, 0)

    local t11 = { createElement("UIPadding", t10) }
    local v16 = #t11
    local t12 = {
        ZIndex = 3,
        Position = UDim2.fromScale(0, 0.5),
        Size = UDim2.fromScale(0.4, 0.4)
    }
    local t17 = {
        src.createElement("UIListLayout", {
            FillDirection = "Vertical",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            Text = "<b>TRAVELING TO</b>",
            TextXAlignment = "Left",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 0),
            Font = Enum.Font.Roboto,
            TextColor3 = ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 18 or 24
            })
        }),
        src.createElement("TextLabel", {
            AutomaticSize = "Y",
            SizeConstraint = "RelativeXX",
            TextXAlignment = "Left",
            RichText = true,
            TextScaled = true,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
            ZIndex = 3,
            Size = UDim2.fromScale(1, 0),
            Text = "<b>" .. string.upper(p1.Title) .. "</b>",
            Font = Enum.Font.Roboto,
            TextColor3 = p1.TitleColor or ColorUtil.WHITE
        }, {
            src.createElement("UITextSizeConstraint", {
                MaxTextSize = DeviceUtil.isSmallScreen() and 40 or 60
            })
        })
    }
    local v19 = #t17
    local v20 = p1.Description ~= nil and src.createElement("TextLabel", {
        TextXAlignment = "Left",
        TextYAlignment = "Top",
        TextTransparency = 0.3,
        RichText = true,
        TextScaled = true,
        BackgroundTransparency = 1,
        LayoutOrder = 3,
        ZIndex = 3,
        Size = UDim2.fromScale(1, 0.2),
        Text = p1.Description,
        Font = Enum.Font.Roboto,
        TextColor3 = ColorUtil.WHITE
    }, {
        src.createElement("UITextSizeConstraint", {
            MaxTextSize = DeviceUtil.isSmallScreen() and 18 or 24
        })
    })

    if v20 then
        t17[v19 + 1] = v20
    end

    t11.TextContainer = src.createElement(Empty, t12, t17)
    t11[v16 + 1] = src.createElement(CircularSpinner, {
        ZIndex = 3,
        Size = UDim2.fromOffset(DeviceUtil.isSmallScreen() and 36 or 54, DeviceUtil.isSmallScreen() and 36 or 54),
        Position = UDim2.new(1, 0, 1, 0),
        AnchorPoint = Vector2.new(1, 1)
    })
    t5.Container = src.createElement(Empty, t9, t11)
    t3.LoadingSceneScreenUI = src.createFragment({
        LoadingSceneScreenUI = src.createElement("ImageLabel", t4, t5)
    })
    t2[v12 + 1] = src.createFragment(t3)

    return src.createFragment({
        LoadingSceneScreenGui = src.createElement("ScreenGui", t1, t2)
    })
end

return {
    SceneLoadingScreen = src2.new(src)(v1)
}
