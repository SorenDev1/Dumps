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

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), Maid (copy)
        local v6 = Maid.new()

        v6:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("Health"):Connect(function() -- line: 21
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.vehicleModel:GetAttribute("Health"))
        end))
        v6:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 24
            -- upvalues: p1 (copy), v5 (copy)
            v5(p1.vehicleModel:GetAttribute("MaxHealth"))
        end))

        return function() -- line: 27
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end)

    local v7 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountUp")[1].Name, "Button", "")
    local v8 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountDown")[1].Name, "Button", "")
    local v9 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController").actionBarRef:getValue()
    local t1 = {}
    local v10 = #t1
    local t2 = {
        Image = BedwarsImageId.UP_MOBILE,
        Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() else UDim2.fromScale(0.2, BedwarsUI:getActionBarPosition().Y.Scale),
        OnPressDown = function() -- OnPressDown | line: 39
            -- upvalues: p1 (copy)
            p1.upChanged(true)
        end,
        OnPressUp = function() -- OnPressUp | line: 42
            -- upvalues: p1 (copy)
            p1.upChanged(false)
        end
    }
    local t3 = {}
    local v11 = #t3
    local v12 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextStrokeTransparency = 0,
        TextXAlignment = "Left",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(1.2, 0.5),
        Text = v7,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v12 then
        t3[v11 + 1] = v12
    end

    t1[v10 + 1] = src.createElement(MobileButton, t2, t3)

    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0) else UDim2.fromScale(0.8, BedwarsUI:getActionBarPosition().Y.Scale)

    t4.OnPressDown = function() -- line: 77
        -- upvalues: p1 (copy)
        p1.downChanged(true)
    end

    t4.OnPressUp = function() -- line: 80
        -- upvalues: p1 (copy)
        p1.downChanged(false)
    end

    local t5 = {}
    local v13 = #t5
    local v14 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextXAlignment = "Right",
        TextStrokeTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(-0.2, 0.5),
        Text = v8,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v14 then
        t5[v13 + 1] = v14
    end

    t1[v10 + 2] = src.createElement(MobileButton, t4, t5)

    local v15 = if v9 then src.createElement(src.Portal, {
        target = v9
    }, {
        src.createElement(ProgressBar, {
            AcceptZero = true,
            LayoutOrder = 1,
            Size = Theme.actionBarProgressBarSize,
            Progress = v2 / v4,
            BarGradient = ColorSequence.new(Color3.fromRGB(217, 51, 51), Color3.fromRGB(138, 38, 18))
        })
    }) else nil

    if v15 then
        t1[v10 + 3] = v15
    end

    return src.createFragment(t1)
end

return {
    FlyingCloudUi = src2.new(src)(v1)
}
