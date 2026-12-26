-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local FlagScoreUI = RuntimeLib.import(script, script.Parent, "flag-capture-ui").FlagScoreUI

return function(p1) -- line: 5
    -- upvalues: src (copy), FlagScoreUI (copy)
    local v1 = src.mount(src.createElement(FlagScoreUI, {
        yourScore = 1,
        enemyScore = 2,
        yourFlag = true,
        enemyFlag = false,
        teamFlagPosition = 0,
        enemyFlagPosition = 1,
        neutralFlagPosition = nil
    }), p1)

    return function() -- line: 15
        -- upvalues: v1 (copy), src (copy)
        return src.unmount(v1)
    end
end
