-- https://lua.expert

local v1 = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")

local function registerMissions(...) -- line: 4
    -- upvalues: v1 (copy)
    local t1 = { ... }
    local t2 = {}
    local t3 = {}

    for v2, v3 in t1 do
        local _ = v2 - 1
        local id = v3.id

        t2[id] = v3

        local _ = t2[id]
    end

    local function v4(p1) -- line: 17
        -- upvalues: t2 (copy)
        if t2[p1.id] then
            return t2[p1.id]
        end

        t2[p1.id] = p1

        return p1
    end

    local function v5(p2) -- line: 24
        -- upvalues: t2 (copy)
        if not t2[p2] then
            return false
        end

        t2[p2] = nil

        return true
    end

    local function v6(p3) -- line: 31
        -- upvalues: t3 (copy)
        if t3[p3.missionGenerator] == nil then
            t3[p3.missionGenerator] = p3
        end

        return p3
    end

    local function v7(p4) -- line: 41
        -- upvalues: t3 (copy)
        return t3[p4]
    end

    return {
        register = v4,
        unregister = v5,
        registerGeneratorClass = v6,
        getMission = function(p5) -- getMission | line: 49
            -- upvalues: t2 (copy)
            return t2[p5]
        end,
        getMissionGeneratorClass = v7,
        values = function() -- values | line: 53
            -- upvalues: t2 (copy), v1 (copy)
            return v1.values(t2)
        end
    }
end

return {
    MissionContext = registerMissions()
}
