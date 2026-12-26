-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local EventMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "event", "event-meta").EventMeta
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local t1 = {
    ROBLOX_WINTER_SPOTLIGHT_ACTIVE = true
}

t1.makeStarterEventData = function() -- line: 12
    return {
        currencies = {},
        events = {}
    }
end

t1.getItemColorRarity = function(p1) -- line: 19
    if p1 >= 6000 then
        return Color3.fromRGB(255, 59, 59)
    end

    if p1 >= 4000 then
        return Color3.fromRGB(242, 255, 95)
    end

    if p1 >= 3000 then
        return Color3.fromRGB(95, 169, 255)
    end

    if p1 >= 500 then
        return Color3.fromRGB(79, 255, 107)
    end

    return Color3.fromHex("#FFFFFF")
end

function t1.isEventActive(p2) -- line: 32
    -- upvalues: EventMeta (copy), RunService (copy), PlaceUtil (copy)
    local v2 = EventMeta[p2]

    if not v2 then
        return false
    end

    if v2.active then
        return true
    end

    return not not ((PlaceUtil.isStaging() or RunService:IsStudio()) and v2.alwaysActiveInDevTesting == true)
end

function t1.isEventRunning(p3) -- line: 48
    -- upvalues: EventMeta (copy), RunService (copy), PlaceUtil (copy)
    local v3 = EventMeta[p3]

    if not v3 then
        return false
    end

    if (PlaceUtil.isStaging() or RunService:IsStudio()) and v3.alwaysActiveInDevTesting == true then
        return true
    end

    if not v3.active then
        return false
    end

    return os.time() > v3.startDate and os.time() < v3.endDate
end

function t1.getActiveEvents() -- line: 67
    -- upvalues: v1 (copy), EventMeta (copy), RunService (copy), PlaceUtil (copy)
    local v4 = v1.entries(EventMeta)

    local function v5(p4) -- line: 69
        -- upvalues: RunService (copy), PlaceUtil (copy)
        local v6 = p4[1]
        local v7 = p4[2]

        if (PlaceUtil.isStaging() or RunService:IsStudio()) and v7.alwaysActiveInDevTesting == true then
        end

        return if v7.active then v6 else nil
    end

    local t2 = {}
    local n1 = 0

    for v8, v9 in v4 do
        local _ = v8 - 1
        local v10 = v9[1]
        local v11 = v9[2]

        if PlaceUtil.isStaging() or RunService:IsStudio() then
            local _ = v11.alwaysActiveInDevTesting == true
        end

        if not v11.active then
            v10 = nil
        end

        if v10 ~= nil then
            n1 += 1
            t2[n1] = v10
        end
    end

    return t2
end

function t1.getActiveTeamEvents() -- line: 96
    -- upvalues: v1 (copy), EventMeta (copy), RunService (copy), PlaceUtil (copy)
    local v12 = v1.entries(EventMeta)

    local function v13(p5) -- line: 98
        -- upvalues: RunService (copy), PlaceUtil (copy)
        local v14 = p5[1]
        local v15 = p5[2]

        if (PlaceUtil.isStaging() or RunService:IsStudio()) and v15.alwaysActiveInDevTesting == true then
            return v14
        end

        if not v15.active then
            return nil
        end

        local customPagesConfig = v15.customPagesConfig

        if customPagesConfig ~= nil then
            customPagesConfig = customPagesConfig.setTeamPage
        end

        if customPagesConfig == nil then
            return
        end

        return v14
    end

    local t3 = {}
    local n2 = 0

    for v16, v17 in v12 do
        local _ = v16 - 1
        local v18 = v17[1]
        local v19 = v17[2]

        if not PlaceUtil.isStaging() and not RunService:IsStudio() or v19.alwaysActiveInDevTesting ~= true then
            if v19.active then
                local customPagesConfig = v19.customPagesConfig

                if customPagesConfig ~= nil then
                    customPagesConfig = customPagesConfig.setTeamPage
                end

                if customPagesConfig == nil then
                    v18 = nil
                end
            else
                v18 = nil
            end
        end

        if v18 ~= nil then
            n2 += 1
            t3[n2] = v18
        end
    end

    return t3
end

return {
    EventUtil = t1
}
