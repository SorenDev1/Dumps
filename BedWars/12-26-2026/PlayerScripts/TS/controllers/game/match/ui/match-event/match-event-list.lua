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

    local v8 = table.create(#v3)

    for v9, v10 in v3 do
        local _ = v9 - 1
        local t2 = {
            AppId = "MatchEventCountdown"
        }

        for v11, v12 in v10 do
            t2[v11] = v12
        end

        v8[v9] = src.createElement(MatchEventCountdown, t2)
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
    local v13 = #t4

    for v14, v15 in v8 do
        t4[v13 + v14] = v15
    end

    return src.createElement(Empty, t3, t4)
end

local v16 = src2.new(src)(v2)

return {
    MatchEventList = src3.connect(function(p4, p5) -- line: 44
        local t5 = {}

        for v17, v18 in p5 do
            t5[v17] = v18
        end

        t5.MatchEvents = p4.Game.matchEvents

        return t5
    end)(v16)
}
