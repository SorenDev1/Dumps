-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local FalconHealthbar = RuntimeLib.import(script, script.Parent, "falcon-healthbar").FalconHealthbar
local FalconHealthbarApp = src.Component:extend("FalconHealthbarApp")

function FalconHealthbarApp.init(p1, _) -- line: 10
    -- upvalues: Maid (copy)
    p1.maid = Maid.new()
end

function FalconHealthbarApp.didMount(_) -- line: 13
end

function FalconHealthbarApp.willUnmount(p4) -- line: 15
    p4.maid:DoCleaning()
end

function FalconHealthbarApp.render(p5) -- line: 18
    -- upvalues: DeviceUtil (copy), src (copy), FalconHealthbar (copy)
    return src.createElement("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.6, DeviceUtil.isSmallScreen() and 0.13 or 0.08),
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, DeviceUtil.isSmallScreen() and 0.95 or 0.99)
    }, {
        src.createElement("UIAspectRatioConstraint", {
            AspectRatio = 9
        }),
        src.createElement(FalconHealthbar, {
            instance = p5.props.instance
        })
    })
end

return {
    FalconHealthbarAppWrapper = function(p6) -- FalconHealthbarAppWrapper | line: 35
        -- upvalues: src (copy), FalconHealthbarApp (copy)
        return src.createElement("ScreenGui", {
            DisplayOrder = 9,
            ResetOnSpawn = false
        }, {
            src.createElement(FalconHealthbarApp, {
                store = p6.store,
                instance = p6.instance
            })
        })
    end,
    FalconHealthbarApp = FalconHealthbarApp
}
