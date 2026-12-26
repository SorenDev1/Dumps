-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, UIUtil = out.DeviceUtil, out.UIUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local DefenderScannerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "defender", "defender-kit-balance").DefenderScannerUtil
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local DefenderScannerModeButton = RuntimeLib.import(script, script.Parent, "defender-scanner-mode-button").DefenderScannerModeButton

local function v1(p1, p2) -- line: 12
    -- upvalues: Flamework (copy), DeviceUtil (copy), UIUtil (copy), src (copy), DefenderScannerUtil (copy), BedwarsImageId (copy), DefenderScannerModeButton (copy)
    local useEffect = p2.useEffect
    local v2 = DeviceUtil.isMobileControls() or DeviceUtil.isSmallScreen()
    local ItemPrimary = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("ItemPrimary")

    if ItemPrimary ~= nil then
        ItemPrimary = ItemPrimary[1].Name
    end

    local v3 = src.createRef()

    useEffect(function() -- line: 21
        -- upvalues: v3 (copy)
        local v4 = v3:getValue()

        if not v4 then
            return nil
        end

        v4:SetAttribute("ActionBarLayoutOrder", 1000)
    end, {})

    local function v5(p3) -- line: 28
        -- upvalues: v2 (copy), src (copy)
        return src.createFragment({
            HotkeyComponent = src.createElement("Frame", {
                BorderSizePixel = 0,
                BackgroundTransparency = 0,
                Size = UDim2.new(0, 30, 0.3, 0),
                Position = UDim2.fromScale(0.5, 1),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Color3.fromRGB(46, 46, 46)
            }, {
                src.createElement("UICorner", {
                    CornerRadius = UDim.new(0, 6)
                }),
                if v2 then src.createElement("ImageLabel", {
                    SizeConstraint = "RelativeYY",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = p3.MobileImage,
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Fit
                }) else src.createElement("TextLabel", {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    TextScaled = true,
                    RichText = true,
                    Size = UDim2.fromScale(0.8, 0.7),
                    Position = UDim2.fromScale(0.5, 0.5),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Text = "<b>" .. tostring(p3.Hotkey) .. "</b>",
                    Font = Enum.Font.Roboto,
                    TextColor3 = Color3.fromRGB(255, 255, 255)
                })
            })
        })
    end

    local t5 = {
        Size = if v2 then UDim2.fromScale(0.25, 0.17) else UDim2.fromScale(1, 0.095),
        Position = if v2 then UDim2.fromScale(0.275, 0.75) else UIUtil:getActionBarPosition(),
        AnchorPoint = Vector2.new(0.5, 1),
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        LayoutOrder = 2,
        [src.Ref] = v3
    }
    local t6 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.03, 0)
        }),
        ModeTitle = src.createElement("TextLabel", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            LayoutOrder = 0,
            TextStrokeTransparency = 0.25,
            TextScaled = true,
            Size = UDim2.fromScale(1, 0.24),
            Text = "Mode: " .. DefenderScannerUtil.getModeTitle(p1.activeMode),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextStrokeColor3 = Color3.fromRGB(0, 0, 0),
            Font = Enum.Font.RobotoCondensed
        })
    }
    local _ = #t6
    local t7 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.5,
        LayoutOrder = 1,
        Size = UDim2.fromScale(1, 0.73),
        BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    }
    local t8 = {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = #p1.Modes * 0.8
        }),
        src.createElement("UICorner", {
            CornerRadius = UDim.new(0, 6)
        })
    }
    local v8 = #t8
    local Modes = p1.Modes
    local v10 = table.create(#Modes)

    for v11, v12 in Modes do
        local _ = v11 - 1

        v10[v11] = src.createElement(DefenderScannerModeButton, {
            ChangeMode = p1.ChangeMode,
            activeMode = p1.activeMode,
            mode = v12
        })
    end

    local t9 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(0.8, 0.8),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5)
    }
    local t10 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0.05, 0)
        })
    }
    local v13 = #t10

    for v14, v15 in v10 do
        t10[v13 + v14] = v15
    end

    t8.ModeButtons = src.createElement("Frame", t9, t10)

    local v16 = #p1.Modes > 1 and src.createElement(v5, {
        Hotkey = ItemPrimary,
        MobileImage = BedwarsImageId.SWAP_MOBILE
    })

    if v16 then
        t8[v8 + 1] = v16
    end

    t6.ScannerModesContainer = src.createElement("Frame", t7, t8)

    return src.createFragment({
        DefenderScannerModeBar = src.createElement("Frame", t5, t6)
    })
end

return {
    DefenderScannerModeBarCore = src2.new(src)(v1)
}
