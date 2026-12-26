-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local GooseWorldIndicatorComponent = RuntimeLib.import(script, script.Parent, "goose-world-indicator-component").GooseWorldIndicatorComponent

local function v1(p1, p2) -- line: 7
    -- upvalues: src (copy), GooseWorldIndicatorComponent (copy)
    local _ = p2.useState

    return src.createElement(GooseWorldIndicatorComponent, {
        despawnTime = p1.despawnTime,
        gooseHolderTeamId = p1.holderTeamId,
        billboardAdornee = p1.billboardAdornee
    })
end

local v2 = src2.new(src)(v1)

return {
    GooseIndicatorApp = src3.connect(function(p3, p4) -- line: 16
        local activeGoose = p3.Game.activeGoose

        if activeGoose ~= nil then
            activeGoose = activeGoose.despawnTime
        end

        if activeGoose == nil then
            activeGoose = 0
        end

        local t1 = {
            despawnTime = activeGoose
        }

        t1.holderTeamId = p3.Game.gooseOwnerTeam

        for v3, v4 in p4 do
            t1[v3] = v4
        end

        return t1
    end)(v2)
}
