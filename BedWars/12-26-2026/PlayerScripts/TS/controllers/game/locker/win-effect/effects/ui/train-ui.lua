-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, MobileButton = out.DeviceUtil, out.MobileButton
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local BedwarsUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "bedwars-ui").BedwarsUI
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId

local function v1(p1, p2) -- line: 11
    -- upvalues: Flamework (copy), DeviceUtil (copy), MobileButton (copy), src (copy), BedwarsUI (copy), BedwarsImageId (copy)
    local _, _ = p2.useState, p2.useEffect
    local v2 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountUp")[1].Name, "Button", "")
    local v3 = string.gsub(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):getActionKeycodes("MoveMountDown")[1].Name, "Button", "")
    local t1 = {}
    local v4 = #t1
    local t2 = {
        Image = BedwarsImageId.UP_MOBILE,
        Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() else UDim2.fromScale(0.2, BedwarsUI:getActionBarPosition().Y.Scale),
        OnPressDown = function() -- OnPressDown | line: 21
            -- upvalues: p1 (copy)
            p1.upChanged(true)
        end,
        OnPressUp = function() -- OnPressUp | line: 24
            -- upvalues: p1 (copy)
            p1.upChanged(false)
        end
    }
    local t3 = {}
    local v5 = #t3
    local v6 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextStrokeTransparency = 0,
        TextXAlignment = "Left",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(1.2, 0.5),
        Text = v2,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v6 then
        t3[v5 + 1] = v6
    end

    t1[v4 + 1] = src.createElement(MobileButton, t2, t3)

    local t4 = {
        Image = BedwarsImageId.DOWN_MOBILE
    }

    t4.Position = if DeviceUtil.isMobileControls() then BedwarsUI:getActionMobileButtonPosition() - UDim2.fromScale(0.08, 0) else UDim2.fromScale(0.8, BedwarsUI:getActionBarPosition().Y.Scale)

    t4.OnPressDown = function() -- line: 59
        -- upvalues: p1 (copy)
        p1.downChanged(true)
    end

    t4.OnPressUp = function() -- line: 62
        -- upvalues: p1 (copy)
        p1.downChanged(false)
    end

    local t5 = {}
    local v7 = #t5
    local v8 = not DeviceUtil.isMobileControls() and src.createElement("TextLabel", {
        BackgroundTransparency = 1,
        TextScaled = true,
        Font = "RobotoCondensed",
        TextXAlignment = "Right",
        TextStrokeTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = UDim2.fromScale(0.3, 0.3),
        Position = UDim2.fromScale(-0.2, 0.5),
        Text = v3,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        TextStrokeColor3 = Color3.fromRGB(18, 18, 18)
    })

    if v8 then
        t5[v7 + 1] = v8
    end

    t1[v4 + 2] = src.createElement(MobileButton, t4, t5)

    return src.createFragment(t1)
end

return {
    TrainUi = src2.new(src)(v1)
}
