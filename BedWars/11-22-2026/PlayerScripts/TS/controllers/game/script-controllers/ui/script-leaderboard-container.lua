-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local ScriptLeaderboardRow = RuntimeLib.import(script, script.Parent, "script-leaderboard-row").ScriptLeaderboardRow
local ScriptLeaderboardContainer = src.Component:extend("ScriptLeaderboardContainer")

function ScriptLeaderboardContainer.init(_) -- line: 8
end

function ScriptLeaderboardContainer.render(p2) -- line: 10
    -- upvalues: src (copy), ScriptLeaderboardRow (copy)
    local v1 = #p2.props.leaderboard ~= 0

    if v1 then
        local leaderboard = p2.props.leaderboard

        local function v2(p3, _) -- line: 14
            -- upvalues: src (copy), ScriptLeaderboardRow (copy)
            return src.createElement(ScriptLeaderboardRow, {
                data = p3
            })
        end

        local v3 = table.create(#leaderboard)

        for v4, v5 in leaderboard do
            local _ = v4 - 1

            v3[v4] = src.createElement(ScriptLeaderboardRow, {
                data = v5
            })
        end

        local t1 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.84, 0.012),
            Size = UDim2.fromScale(0.15, 0.3)
        }
        local t2 = {}
        local v6 = #t2

        for v7, v8 in v3 do
            t2[v6 + v7] = v8
        end

        v1 = src.createFragment({
            ScriptLeaderboardContainer = src.createElement("Frame", t1, t2)
        })
    end

    local t3 = {
        ResetOnSpawn = false
    }
    local t4 = {}
    local v9 = #t4

    if v1 then
        t4[v9 + 1] = v1
    end

    return src.createFragment({
        ScriptLeaderboardGUI = src.createElement("ScreenGui", t3, t4)
    })
end

function ScriptLeaderboardContainer.didMount(_) -- line: 52
end

return {
    ScriptLeaderboardContainer = ScriptLeaderboardContainer
}
