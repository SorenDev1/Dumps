-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Empty = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").Empty
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local src3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-rodux", "src")
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local PvPArenaSoloHealthPanel = RuntimeLib.import(script, script.Parent, "pvp-arena-solo-health-panel").PvPArenaSoloHealthPanel
local PvPArenaTeamHealthPanel = RuntimeLib.import(script, script.Parent, "pvp-arena-team-health-panel").PvPArenaTeamHealthPanel

local function v1(p1) -- line: 13
    local t1 = {}
    local v2 = #t1

    table.move(p1, 1, #p1, v2 + 1, t1)

    local function v3(p2, p3) -- line: 17
        return p2.health > p3.health
    end

    table.sort(t1, v3)

    return t1
end

local function v4(p4, p5) -- line: 26
    -- upvalues: Empty (copy), KnitClient (copy), Maid (copy), src (copy), ClientStore (copy), QueueType (copy), PvPArenaSoloHealthPanel (copy), PvPArenaTeamHealthPanel (copy), v1 (copy)
    local useState, useEffect = p5.useState, p5.useEffect
    local v5, v6 = useState((v1(p4.PvPArenaTeamHealth)))
    local v7 = KnitClient.Controllers.MatchController:getQueueType() == QueueType.PVP_ARENA_SOLO

    useEffect(function() -- line: 35
        -- upvalues: v6 (copy), Maid (copy), ClientStore (copy), v1 (copy)
        local v8 = Maid.new()
        local v9 = ClientStore.changed:connect(function(p6, p7) -- line: 37
            -- upvalues: v6 (copy), v1 (copy)
            if p6.Game.pvpArenaTeamHealth ~= p7.Game.pvpArenaTeamHealth then
                v6((v1(p6.Game.pvpArenaTeamHealth)))
            end
        end)

        v8:GiveTask(function() -- line: 42
            -- upvalues: v9 (copy)
            v9:disconnect()
        end)

        return function() -- line: 45
            -- upvalues: v8 (copy)
            v8:DoCleaning()
        end
    end, {})

    if v7 then
        local function v10(p8, p9) -- line: 87
            -- upvalues: src (copy), PvPArenaSoloHealthPanel (copy)
            return src.createFragment({
                ["team-" .. p8.team.id] = src.createElement(PvPArenaSoloHealthPanel, {
                    LayoutOrder = p9 + 1,
                    teamHealth = {
                        team = p8.team,
                        health = p8.health
                    }
                })
            })
        end

        local v11 = table.create(#v5)

        for v12, v13 in v5 do
            v11[v12] = v10(v13, v12 - 1, v5)
        end

        local t2 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 1, 0)
        }
        local t3 = {
            src.createElement("UIListLayout", {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Right,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12)
            })
        }
        local v14 = #t3

        for v15, v16 in v11 do
            t3[v14 + v15] = v16
        end

        return (src.createElement(Empty, t2, t3))
    end

    local function v17(p10, p11) -- line: 51
        -- upvalues: src (copy), PvPArenaTeamHealthPanel (copy)
        return src.createFragment({
            ["team-" .. p10.team.id] = src.createElement(PvPArenaTeamHealthPanel, {
                LayoutOrder = p11 + 1,
                teamHealth = {
                    team = p10.team,
                    health = p10.health
                }
            })
        })
    end

    local v18 = table.create(#v5)

    for v19, v20 in v5 do
        v18[v19] = v17(v20, v19 - 1, v5)
    end

    local t4 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0)
    }
    local t5 = {
        src.createElement("UIListLayout", {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 12)
        })
    }
    local v21 = #t5

    for v22, v23 in v18 do
        t5[v21 + v22] = v23
    end

    return (src.createElement(Empty, t4, t5))
end

local v24 = src2.new(src)(v4)

return {
    PvPArenaIntermissionHealthHolder = src3.connect(function(p12, p13) -- line: 126
        local t6 = {}

        for v25, v26 in p13 do
            t6[v25] = v26
        end

        t6.PvPArenaTeamHealth = p12.Game.pvpArenaTeamHealth

        return t6
    end)(v24)
}
