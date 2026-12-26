-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AutoCanvasScrollingFrame, DeviceUtil, Empty, Padding = out.AutoCanvasScrollingFrame, out.DeviceUtil, out.Empty, out.Padding
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact-hooks", "src")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "string-utils")
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local EventMissionsGeneratorSection = RuntimeLib.import(script, script.Parent, "event-missions-generator-section").EventMissionsGeneratorSection
local v3

local function v4(p1, p2) -- line: 16
    -- upvalues: AutoCanvasScrollingFrame (copy), DeviceUtil (copy), Empty (copy), Padding (copy), KnitClient (copy), v1 (copy), src (copy), v2 (copy), EventMeta (copy), EventMissionsGeneratorSection (copy), v3 (ref)
    local useState, useEffect = p2.useState, p2.useEffect
    local v5, v6 = useState(nil)

    useEffect(function() -- line: 20
        -- upvalues: p1 (copy), v6 (copy), DeviceUtil (copy), KnitClient (copy), v3 (ref)
        if DeviceUtil.isHoarceKat() then
            v6(v3(p1.EventType, p1.MissionsMap))
        else
            KnitClient.Controllers.MissionsController:getMissionData():andThen(function(p3) -- line: 25
                -- upvalues: v6 (copy)
                v6(p3)
            end)
        end
    end, {})

    local v7 = #EventMeta[p1.EventType].missionGenerators ~= 0 and v5

    if v7 then
        local v8 = v1.entries(p1.MissionsMap)

        local function v9(p4, p5) -- line: 35
            -- upvalues: p1 (copy), v5 (copy), src (copy), v2 (copy), EventMeta (copy), EventMissionsGeneratorSection (copy)
            local v10 = p4[1]
            local v11 = p4[2]

            if not v2.includes(string.lower(v11[1].id), string.lower(p1.EventType)) then
                return nil
            end

            local t1 = {
                GeneratorId = v10,
                Missions = v11,
                PlayerMissionData = v5,
                ClaimedMissions = p1.ClaimedMissions,
                EventType = p1.EventType
            }
            local t2 = {}
            local v12

            for v13, v14 in EventMeta[p1.EventType].missionGenerators do
                local _ = v13 - 1

                if v14.id == v10 == true then
                    v12 = v14
                    break
                end

                v12 = nil
            end

            if v12 ~= nil then
                v12 = v12.layoutOrder
            end

            t2.LayoutOrder = if v12 == nil then p5 else v12
            t1.FrameProps = t2

            return src.createElement(EventMissionsGeneratorSection, t1)
        end

        local t3 = {}
        local n1 = 0

        for v15, v16 in v8 do
            local v17 = v9(v16, v15 - 1, v8)

            if v17 ~= nil then
                n1 += 1
                t3[n1] = v17
            end
        end

        local t4 = {
            AdditionalSpace = 200,
            ScrollingFrameProps = {
                LayoutOrder = 2,
                Selectable = false,
                Size = UDim2.fromScale(1, 1)
            }
        }
        local t5 = {
            src.createElement(Padding, {
                Padding = {
                    Vertical = 2,
                    Horizontal = 2
                }
            }),
            src.createElement("UIListLayout", {
                FillDirection = "Vertical",
                SortOrder = "LayoutOrder",
                Padding = UDim.new(0, 10)
            })
        }
        local v18 = #t5

        for v19, v20 in t3 do
            t5[v18 + v19] = v20
        end

        v7 = src.createFragment({
            MissionsList = src.createElement(AutoCanvasScrollingFrame, t4, t5)
        })
    end

    local t6 = {
        Size = UDim2.fromScale(1, 1)
    }
    local t7 = {}
    local v21 = #t7

    if v7 then
        t7[v21 + 1] = v7
    end

    return src.createFragment({
        EventMissions = src.createElement(Empty, t6, t7)
    })
end

local v22 = src2.new(src)(v4)

v3 = function(_, p7) -- line: 128
    -- upvalues: v1 (copy)
    local t8 = {}
    local t9 = {}
    local v23 = Random.new()
    local v24 = v1.entries(p7)

    local function v25(p8) -- line: 133
        -- upvalues: t8 (copy), t9 (copy), v23 (copy)
        local _ = p8[1]
        local v26 = p8[2]

        local function v27(p9) -- line: 136
            -- upvalues: t8 (copy), t9 (copy), v23 (copy)
            t8[p9.id] = {
                [p9.stages[1].type] = v23:NextInteger(0, p9.stages[1].progress)
            }
            t9[p9.id] = v23:NextInteger(0, #p9.stages - 1)
        end

        for v29, v30 in v26 do
            v27(v30, v29 - 1, v26)
        end
    end

    for v31, v32 in v24 do
        v25(v32, v31 - 1, v24)
    end

    return {
        progress = t8,
        stages = t9
    }
end

return {
    EventMissions = v22
}
