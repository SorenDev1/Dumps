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
    local v6, v7 = useState(p1.vehicleModel:GetAttribute("IsAttack"))
    local v8, v9 = useState(p1.vehicleModel:GetAttribute("AttackEnergy"))

    useEffect(function() -- line: 21
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), v7 (copy), v9 (copy), Maid (copy)
        local v10 = Maid.new()

        v10:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("Health"):Connect(function() -- line: 23
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.vehicleModel:GetAttribute("Health"))
        end))
        v10:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 26
            -- upvalues: p1 (copy), v5 (copy)
            v5(p1.vehicleModel:GetAttribute("MaxHealth"))
        end))
        v10:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("IsAttack"):Connect(function() -- line: 29
            -- upvalues: p1 (copy), v7 (copy)
            v7(p1.vehicleModel:GetAttribute("IsAttack"))
        end))
        v10:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("AttackEnergy"):Connect(function() -- line: 32
            -- upvalues: p1 (copy), v9 (copy)
            v9(p1.vehicleModel:GetAttribute("AttackEnergy"))
        end))

        return function() -- line: 35
            -- upvalues: v10 (copy)
            v10:DoCleaning()
        end
    end)

    local v11 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountUp")[1].Name, "Button", "")
    local v12 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountDown")[1].Name, "Button", "")
    local v13 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController").actionBarRef:getValue()
    local t1 = {}
    local v14 = #t1
    local t2 = {
        Image = BedwarsImageId.UP_MOBILE,
        Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() else UDim2.fromScale(0.2, BedwarsUI:getActionBarPosition().Y.Scale),
        OnPressDown = function() -- OnPressDown | line: 47
            -- upvalues: p1 (copy)
            p1.upChanged(true)
        end,
        OnPressUp = function() -- OnPressUp | line: 50
            -- upvalues: p1 (copy)
            p1.upChanged(false)
        end
    }
    local t3 = {}
    local v15 = #t3
    local v16 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextStrokeTransparency = 0,
        TextXAlignment = "Left",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(1.2, 0.5),
        Text = v11,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v16 then
        t3[v15 + 1] = v16
    end

    t1[v14 + 1] = src.createElement(MobileButton, t2, t3)

    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0) else UDim2.fromScale(0.8, BedwarsUI:getActionBarPosition().Y.Scale)

    t4.OnPressDown = function() -- line: 85
        -- upvalues: p1 (copy)
        p1.downChanged(true)
    end

    t4.OnPressUp = function() -- line: 88
        -- upvalues: p1 (copy)
        p1.downChanged(false)
    end

    local t5 = {}
    local v17 = #t5
    local v18 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextXAlignment = "Right",
        TextStrokeTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(-0.2, 0.5),
        Text = v12,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v18 then
        t5[v17 + 1] = v18
    end

    t1[v14 + 2] = src.createElement(MobileButton, t4, t5)

    local v19

    if v13 then
        local t6 = {
            target = v13
        }
        local t7 = {
            src.createElement(ProgressBar, {
                AcceptZero = true,
                LayoutOrder = 1,
                Size = Theme.actionBarProgressBarSize,
                Progress = v2 / v4,
                BarGradient = ColorSequence.new(Color3.fromRGB(217, 51, 51), Color3.fromRGB(138, 38, 18))
            })
        }
        local v20 = #t7
        local v21 = if v6 then src.createElement(ProgressBar, {
            AcceptZero = true,
            LayoutOrder = 2,
            Size = Theme.actionBarProgressBarSize,
            Progress = v8,
            BarGradient = ColorSequence.new(Color3.fromRGB(42, 170, 255), Color3.fromRGB(26, 108, 159))
        }) else nil

        if v21 then
            t7[v20 + 1] = v21
        end

        v19 = src.createElement(src.Portal, t6, t7)
    end

    if v19 then
        t1[v14 + 3] = v19
    end

    return src.createFragment(t1)
end

return {
    HelicopterUi = src2.new(src)(v1)
}
