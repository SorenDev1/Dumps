-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GiftingCore = RuntimeLib.import(script, script.Parent, "gifting-core").GiftingCore
local GiftingAppBase = src.PureComponent:extend("GiftingAppBase")

function GiftingAppBase.init(_) -- line: 10
end

function GiftingAppBase.render(p2) -- line: 12
    -- upvalues: DeviceUtil (copy), src (copy), GiftingCore (copy)
    local t1 = {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }
    local t2 = {}
    local v1 = #t2
    local t3 = {}

    for v2, v3 in p2.props do
        t3[v2] = v3
    end

    t2[v1 + 1] = src.createElement(GiftingCore, t3)

    return src.createElement("ScreenGui", t1, t2)
end

return {
    GiftingApp = src2.connect(function(_, p4) -- line: 27
        return p4
    end)(GiftingAppBase)
}
