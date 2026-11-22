-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DarkBackground, SlideIn = out.DarkBackground, out.SlideIn
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GameUpdatesCore = RuntimeLib.import(script, script.Parent, "game-updates-core").GameUpdatesCore
local GameUpdatesAppBase = src.PureComponent:extend("GameUpdatesAppBase")

function GameUpdatesAppBase.init(_) -- line: 12
end

function GameUpdatesAppBase.render(p2) -- line: 14
    -- upvalues: DarkBackground (copy), SlideIn (copy), src (copy), GameUpdatesCore (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 20
    }, {
        src.createElement(SlideIn, {}, {
            src.createElement(DarkBackground, {
                AppId = p2.props.AppId
            }),
            src.createElement(GameUpdatesCore, {
                store = p2.props.store,
                AppId = p2.props.AppId
            })
        })
    })
end

return {
    GameUpdatesApp = src2.connect(function(p3, p4) -- line: 30
        local t1 = {
            store = p3
        }

        for v1, v2 in p4 do
            t1[v1] = v2
        end

        return t1
    end)(GameUpdatesAppBase)
}
