-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local TimedProgressBar = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").TimedProgressBar
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local HiveTimerApp = src.Component:extend("HiveTimerApp")

function HiveTimerApp.init(p1, _) -- line: 8
    p1.alive = true
end

function HiveTimerApp.didMount(_) -- line: 11
end

function HiveTimerApp.willUnmount(p4) -- line: 13
    p4.alive = false
end

function HiveTimerApp.render(p5) -- line: 16
    -- upvalues: TimedProgressBar (copy), src (copy)
    Color3.fromRGB(255, 255, 255)

    return src.createFragment({
        ScarabTimer = src.createElement("BillboardGui", {
            StudsOffsetWorldSpace = Vector3.new(0, 4.5, 1.5),
            ResetOnSpawn = false,
            MaxDistance = 150,
            Adornee = p5.props.block,
            Size = UDim2.fromScale(8, 2)
        }, {
            src.createElement(TimedProgressBar, {
                Size = UDim2.fromScale(1, 0.05),
                EndTime = p5.props.expireTime,
                ProgressBarConfig = {
                    GradientRotation = 0,
                    BarGradient = ColorSequence.new(Color3.fromRGB(28, 112, 255), Color3.fromRGB(51, 148, 255))
                }
            })
        })
    })
end

return {
    HiveTimerApp = HiveTimerApp
}
