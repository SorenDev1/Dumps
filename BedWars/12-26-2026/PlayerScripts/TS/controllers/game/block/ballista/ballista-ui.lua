-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, DeviceUtil, Empty = out.Button, out.DeviceUtil, out.Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players = services.ContextActionService, services.Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 14
    -- upvalues: RuntimeLib (copy), Button (copy), DeviceUtil (copy), Empty (copy), KnitClient (copy), src (copy), ContextActionService (copy), Players (copy), Theme (copy)
    local _, useEffect = p2.useState, p2.useEffect
    local v2 = DeviceUtil.isMobileControls()

    useEffect(function() -- line: 18
        -- upvalues: p1 (copy), KnitClient (copy), ContextActionService (copy), Players (copy)
        ContextActionService:BindAction("ballista-exit", function(_, p4, _) -- line: 19
            -- upvalues: p1 (copy), KnitClient (copy), Players (copy)
            if p4 == Enum.UserInputState.End then
                KnitClient.Controllers.BallistaController:exitBallista(Players.LocalPlayer, p1.Ballista)
            end
        end, false, unpack(p1.inputTypes))
    end, {})

    local t1 = {
        Size = p1.Size or UDim2.fromScale(1, 0.075)
    }
    local t2 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center
        }),
        ExitButton = src.createElement(Button, {
            Text = "<b>EXIT(X)</b>",
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.125, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = RuntimeLib.async(function() -- line: 40
                -- upvalues: p1 (copy), KnitClient (copy), Players (copy)
                KnitClient.Controllers.BallistaController:exitBallista(Players.LocalPlayer, p1.Ballista)
            end)
        })
    }
    local v4 = #t2
    local v5 = v2 and src.createFragment({
        FireButton = src.createElement(Button, {
            Text = "<b>FIRE</b>",
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.125, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = RuntimeLib.async(function() -- line: 52
                -- upvalues: KnitClient (copy)
                KnitClient.Controllers.BallistaController:fire()
            end)
        })
    })

    if v5 then
        t2[v4 + 1] = v5
    end

    return src.createElement(Empty, t1, t2)
end

return {
    BallistaUI = src2.new(src)(v1)
}
