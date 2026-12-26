-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local SocialConnectionsCore = RuntimeLib.import(script, script.Parent, "social-connections-core").SocialConnectionsCore
local SocialConnectionsAppBase = src.PureComponent:extend("SocialConnectionsAppBase")

function SocialConnectionsAppBase.init(_) -- line: 10
end

function SocialConnectionsAppBase.render(p2) -- line: 12
    -- upvalues: DeviceUtil (copy), src (copy), SocialConnectionsCore (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        IgnoreGuiInset = DeviceUtil.isSmallScreen()
    }, {
        src.createElement(SocialConnectionsCore, {
            store = p2.props.store,
            AppId = p2.props.AppId
        })
    })
end

return {
    SocialConnectionsApp = src2.connect(function(p3, p4) -- line: 24
        local t1 = {
            store = p3
        }

        for v1, v2 in p4 do
            t1[v1] = v2
        end

        return t1
    end)(SocialConnectionsAppBase)
}
