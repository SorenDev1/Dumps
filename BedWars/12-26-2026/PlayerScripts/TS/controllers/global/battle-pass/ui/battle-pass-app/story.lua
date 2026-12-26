-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local CreateRoduxApp = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "rodux", "create-rodux-app").CreateRoduxApp
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BattlePassUtils = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "battle-pass", "battle-pass-utils").BattlePassUtils
local BattlePassApp = RuntimeLib.import(script, script.Parent, "battle-pass-app").BattlePassApp

return function(p1) -- line: 8
    -- upvalues: src (copy), CreateRoduxApp (copy), ClientStore (copy), BattlePassUtils (copy), BattlePassApp (copy)
    ClientStore:dispatch({
        type = "BattlePassUpdateAll",
        battlePass = {
            paid = false,
            timePaid = 0,
            experience = 3100
        }
    })

    local v1 = CreateRoduxApp("BattlePassApp", BattlePassApp, {
        battlepass = BattlePassUtils.BATTLE_PASS_SEASON
    }, {}, {
        Parent = p1
    })

    return function() -- line: 22
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
