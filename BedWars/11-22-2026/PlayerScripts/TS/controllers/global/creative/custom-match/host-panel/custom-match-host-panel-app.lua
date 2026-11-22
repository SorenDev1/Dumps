-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, DeviceUtil, SlideIn = out.DarkBackground, out.DeviceUtil, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local CustomMatchHostPanel = RuntimeLib.import(script, script.Parent, "custom-match-host-panel-core").CustomMatchHostPanel
local CustomMatchHostPanelBase = src.PureComponent:extend("CustomMatchHostPanelBase")

function CustomMatchHostPanelBase.init(_) -- line: 13
end

function CustomMatchHostPanelBase.render(p2) -- line: 15
    -- upvalues: DarkBackground (copy), DeviceUtil (copy), SlideIn (copy), src (copy), CustomMatchHostPanel (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        ResetOnSpawn = false,
        IgnoreGuiInset = not DeviceUtil.isSmallScreen()
    }, {
        src.createElement(DarkBackground, {
            AppId = p2.props.AppId
        }),
        src.createElement(SlideIn, {}, {
            src.createElement(CustomMatchHostPanel, {
                store = p2.props.store,
                AppId = p2.props.AppId
            })
        })
    })
end

return {
    CustomMatchHostPanelApp = src2.connect(function(p3, p4) -- line: 33
        local t1 = {
            store = p3
        }

        for v1, v2 in p4 do
            t1[v1] = v2
        end

        return t1
    end)(CustomMatchHostPanelBase)
}
