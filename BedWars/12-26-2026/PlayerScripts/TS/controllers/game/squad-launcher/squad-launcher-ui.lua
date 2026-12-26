-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local Button, Countdown, Empty, TimedProgressBar = out.Button, out.Countdown, out.Empty, out.TimedProgressBar
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme

local function v1(p1, p2) -- line: 13
    -- upvalues: RuntimeLib (copy), Button (copy), Countdown (copy), Empty (copy), TimedProgressBar (copy), KnitClient (copy), src (copy), Players (copy), Theme (copy)
    local _, _ = p2.useState, p2.useEffect

    return src.createElement(Empty, {
        Size = p1.Size or UDim2.fromScale(1, 0.075)
    }, {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            SortOrder = "LayoutOrder",
            Padding = UDim.new(0.05, 0)
        }),
        ExitButton = src.createElement(Button, {
            Text = "<b>EXIT</b>",
            LayoutOrder = 1,
            Size = UDim2.fromScale(0.125, 1),
            BackgroundColor3 = Theme.backgroundSuccess,
            OnClick = RuntimeLib.async(function() -- line: 29
                -- upvalues: p1 (copy), KnitClient (copy), Players (copy)
                KnitClient.Controllers.SquadLauncherController:exitLauncher(Players.LocalPlayer, p1.SquadLauncher)
            end)
        }),
        src.createElement(TimedProgressBar, {
            LayoutOrder = 2,
            Size = UDim2.fromScale(0.6, 1),
            StartTime = p1.StartTime,
            EndTime = p1.EndTime,
            ProgressBarConfig = {
                Flip = true,
                GradientRotation = 180,
                BarGradient = ColorSequence.new(Color3.fromHex("33B6FF"), Color3.fromHex("C8EBFF"))
            }
        }),
        src.createElement(Countdown, {
            EndTime = p1.EndTime,
            TextLabel = {
                LayoutOrder = 3,
                RichText = false,
                Size = UDim2.fromScale(0.15, 1)
            },
            CountdownConfig = {
                minutes = false,
                hours = false,
                days = false
            }
        }, { src.createElement("UIStroke") })
    })
end

return {
    SquadLauncherUI = src2.new(src)(v1)
}
