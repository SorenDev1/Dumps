-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local MatchEventCountdown = RuntimeLib.import(script, script.Parent, "match-event-countdown").MatchEventCountdown

local function v2(p1, p2) -- line: 9
    -- upvalues: Empty (copy), v1 (copy), src (copy), MatchEventCountdown (copy)
    local _ = p2.useState
    local v3 = v1.values(p1.MatchEvents)

    local function v4(p3) -- line: 12
        -- upvalues: src (copy), MatchEventCountdown (copy)
        local t1 = {
            AppId = "MatchEventCountdown"
        }

        for v5, v6 in p3 do
            t1[v5] = v6
        end

        return src.createElement(MatchEventCountdown, t1)
    end

    local v7 = table.create(#v3)

    for v8, v9 in v3 do
        local _ = v8 - 1
        local t2 = {
            AppId = "MatchEventCountdown"
        }

        for v10, v11 in v9 do
            t2[v10] = v11
        end

        v7[v8] = src.createElement(MatchEventCountdown, t2)
    end

    local t3 = {
        Size = p1.Size or UDim2.fromScale(1, 0.125)
    }
    local t4 = {
        src.createElement("UIListLayout", {
            FillDirection = "Horizontal",
            HorizontalAlignment = "Center",
            Padding = UDim.new(0.05, 0)
        })
    }
    local v12 = #t4

    for v13, v14 in v7 do
        t4[v12 + v13] = v14
    end

    return src.createElement(Empty, t3, t4)
end

local v15 = src2.new(src)(v2)

return {
    MatchEventList = src3.connect(function(p4, p5) -- line: 44
        local t5 = {}

        for v16, v17 in p5 do
            t5[v16] = v17
        end

        t5.MatchEvents = p4.Game.matchEvents

        return t5
    end)(v15)
}
