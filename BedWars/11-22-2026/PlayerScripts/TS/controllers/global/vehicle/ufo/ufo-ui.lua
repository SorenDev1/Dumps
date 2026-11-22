-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton, ProgressBar = out.DeviceUtil, out.MobileButton, out.ProgressBar
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileButton (copy), ProgressBar (copy), Maid (copy), src (copy), BedwarsUI (copy), BedwarsImageId (copy), Theme (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.vehicleModel:GetAttribute("Health"))
    local v4, v5 = useState(p1.vehicleModel:GetAttribute("MaxHealth"))
    local v6, v7 = useState(p1.vehicleModel:GetAttribute("TractorBeamEnergy"))

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), Maid (copy)
        local v8 = Maid.new()

        v8:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("Health"):Connect(function() -- line: 22
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.vehicleModel:GetAttribute("Health"))
        end))
        v8:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 25
            -- upvalues: p1 (copy), v5 (copy)
            v5(p1.vehicleModel:GetAttribute("MaxHealth"))
        end))
        v8:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("TractorBeamEnergy"):Connect(function() -- line: 28
            -- upvalues: p1 (copy), v7 (copy)
            v7(p1.vehicleModel:GetAttribute("TractorBeamEnergy"))
        end))

        return function() -- line: 31
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end)

    local v9 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountUp")[1].Name, "Button", "")
    local v10 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountDown")[1].Name, "Button", "")
    local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController").actionBarRef:getValue()
    local t1 = {}
    local v12 = #t1
    local t2 = {
        Image = BedwarsImageId.UP_MOBILE,
        Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() else UDim2.fromScale(0.2, BedwarsUI:getActionBarPosition().Y.Scale),
        OnPressDown = function() -- OnPressDown | line: 43
            -- upvalues: p1 (copy)
            p1.upChanged(true)
        end,
        OnPressUp = function() -- OnPressUp | line: 46
            -- upvalues: p1 (copy)
            p1.upChanged(false)
        end
    }
    local t3 = {}
    local v13 = #t3
    local v14 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextStrokeTransparency = 0,
        TextXAlignment = "Left",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(1.2, 0.5),
        Text = v9,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v14 then
        t3[v13 + 1] = v14
    end

    t1[v12 + 1] = src.createElement(MobileButton, t2, t3)

    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0) else UDim2.fromScale(0.8, BedwarsUI:getActionBarPosition().Y.Scale)

    t4.OnPressDown = function() -- line: 81
        -- upvalues: p1 (copy)
        p1.downChanged(true)
    end

    t4.OnPressUp = function() -- line: 84
        -- upvalues: p1 (copy)
        p1.downChanged(false)
    end

    local t5 = {}
    local v15 = #t5
    local v16 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextXAlignment = "Right",
        TextStrokeTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(-0.2, 0.5),
        Text = v10,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v16 then
        t5[v15 + 1] = v16
    end

    t1[v12 + 2] = src.createElement(MobileButton, t4, t5)

    local v17 = if v11 then src.createElement(src.Portal, {
        target = v11
    }, {
        src.createElement(ProgressBar, {
            AcceptZero = true,
            LayoutOrder = 1,
            Size = Theme.actionBarProgressBarSize,
            Progress = v2 / v4,
            BarGradient = ColorSequence.new(Color3.fromRGB(217, 51, 51), Color3.fromRGB(138, 38, 18))
        }),
        src.createElement(ProgressBar, {
            AcceptZero = true,
            LayoutOrder = 2,
            Size = Theme.actionBarProgressBarSize,
            Progress = v6,
            BarGradient = ColorSequence.new(Color3.fromRGB(42, 170, 255), Color3.fromRGB(26, 108, 159))
        })
    }) else nil

    if v17 then
        t1[v12 + 3] = v17
    end

    return src.createFragment(t1)
end

return {
    UfoUi = src2.new(src)(v1)
}
