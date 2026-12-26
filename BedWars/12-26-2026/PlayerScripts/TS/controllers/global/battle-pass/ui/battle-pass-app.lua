-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DarkBackground = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DarkBackground
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BattlePassCore = RuntimeLib.import(script, script.Parent, "battle-pass-core").BattlePassCore
local BattlePassAppBase = src.PureComponent:extend("BattlePassAppBase")

function BattlePassAppBase.init(_) -- line: 11
end

function BattlePassAppBase.render(p2) -- line: 13
    -- upvalues: DarkBackground (copy), src (copy), BattlePassUtils (copy), BattlePassCore (copy)
    return src.createElement("ScreenGui", {
        DisplayOrder = 20,
        IgnoreGuiInset = true,
        ResetOnSpawn = false
    }, {
        src.createElement(DarkBackground, {
            AppId = p2.props.AppId
        }),
        src.createElement(BattlePassCore, {
            store = p2.props.store,
            battlepass = p2.props.battlepass or BattlePassUtils.BATTLE_PASS_SEASON,
            AppId = p2.props.AppId
        })
    })
end

return {
    BattlePassApp = src2.connect(function(p3, p4) -- line: 30
        local t3 = {
            store = p3
        }

        for v2, v3 in p4 do
            t3[v2] = v3
        end

        return t3
    end)(BattlePassAppBase)
}
