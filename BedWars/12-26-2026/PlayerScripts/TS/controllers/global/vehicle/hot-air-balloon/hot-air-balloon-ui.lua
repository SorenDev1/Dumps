-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, ProgressBar = out.DeviceUtil, out.ProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local MoveMountUI = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "movement", "move-mount-ui").MoveMountUI
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil

local function v1(p1, p2) -- line: 14
    -- upvalues: Flamework (copy), DeviceUtil (copy), ProgressBar (copy), KnitClient (copy), Maid (copy), src (copy), MoveMountUI (copy), Theme (copy), PlaceUtil (copy)
    local useState, useEffect = p2.useState, p2.useEffect
    local v2, v3 = useState(p1.vehicleModel:GetAttribute("Health"))
    local v4, v5 = useState(p1.vehicleModel:GetAttribute("MaxHealth"))

    useEffect(function() -- line: 19
        -- upvalues: p1 (copy), v3 (copy), v5 (copy), DeviceUtil (copy), KnitClient (copy), Maid (copy)
        local v6 = Maid.new()

        v6:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("Health"):Connect(function() -- line: 21
            -- upvalues: p1 (copy), v3 (copy)
            v3(p1.vehicleModel:GetAttribute("Health"))
        end))
        v6:GiveTask(p1.vehicleModel:GetAttributeChangedSignal("MaxHealth"):Connect(function() -- line: 24
            -- upvalues: p1 (copy), v5 (copy)
            v5(p1.vehicleModel:GetAttribute("MaxHealth"))
        end))

        if DeviceUtil.isMobileControls() then
            KnitClient.Controllers.MobileUiController:toggleMountMovementControls(true)
            v6:GiveTask(function() -- line: 29
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.MobileUiController:toggleMountMovementControls(false)
            end)
        end

        return function() -- line: 33
            -- upvalues: v6 (copy)
            v6:DoCleaning()
        end
    end)

    local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController").actionBarRef:getValue()
    local t1 = {}
    local v8 = #t1
    local v9 = not DeviceUtil.isMobileControls() and src.createElement(MoveMountUI)

    if v9 then
        t1[v8 + 1] = v9
    end

    local v10 = #t1
    local v11 = if PlaceUtil.isLobbyServer() or not v7 then nil else src.createElement(src.Portal, {
        target = v7
    }, {
        src.createElement(ProgressBar, {
            AcceptZero = true,
            LayoutOrder = 1,
            Size = Theme.actionBarProgressBarSize,
            Progress = v2 / v4,
            BarGradient = ColorSequence.new(Color3.fromRGB(217, 51, 51), Color3.fromRGB(138, 38, 18))
        })
    })

    if v11 then
        t1[v10 + 1] = v11
    end

    return src.createFragment(t1)
end

return {
    HotAirBalloonUi = src2.new(src)(v1)
}
