-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local CollectionService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").CollectionService
local t1 = {}
local t2 = {}

local function CollectionTagAdded(p1, p2) -- line: 7
    -- upvalues: CollectionService (copy)
    CollectionService:GetInstanceAddedSignal(p1):Connect(function(p3) -- line: 8
        -- upvalues: p2 (copy)
        p2(p3)
    end)

    for _, v1 in CollectionService:GetTagged(p1) do
        p2(v1)
    end
end

local getTaggedShops

local function PlayerInRange(p4, p5) -- line: 16
    -- upvalues: Flamework (copy), getTaggedShops (ref)
    local v2 = Flamework.resolveDependency("modules/anticheat/server/data/physics@PhysicsDataService"):getLastPhysicsData(p4)

    if v2 ~= nil then
        v2 = v2.cframe.Position
    end

    if not v2 then
        return false
    end

    local v3 = false

    for v4, v5 in (getTaggedShops(p5)) do
        local _ = v4 - 1

        if (v2 - v5.Position).Magnitude < 20 then
            v3 = true
            break
        end
    end

    return v3
end

function getTaggedShops(p6) -- line: 43
    -- upvalues: CollectionService (copy), t1 (copy), t2 (copy)
    if t1[p6] ~= nil then
        return t1[p6]
    end

    local Tagged = CollectionService:GetTagged(p6)

    t1[p6] = Tagged
    t2[p6] = {
        CollectionService:GetInstanceAddedSignal(p6):Connect(function(p7) -- line: 49
            -- upvalues: p6 (copy), t1 (copy)
            local v6 = t1[p6]

            if v6 ~= nil then
                table.insert(v6, p7)
            end
        end),
        (CollectionService:GetInstanceRemovedSignal(p6):Connect(function(p8) -- line: 57
            -- upvalues: p6 (copy), t1 (copy)
            local v7 = t1[p6]

            if v7 and #v7 ~= 0 then
                local n1 = -1

                for v8, v9 in v7 do
                    local _ = v8 - 1

                    if v9 == p8 == true then
                        n1 = v8 - 1
                        break
                    end
                end

                if not (n1 >= 0) then
                    return
                end

                local v10 = n1 + 1
                local v11 = #v7

                if v7[v10] ~= nil then
                    v7[v10] = v7[v11]
                    v7[v11] = nil
                end
            end
        end))
    }

    return Tagged
end

return {
    CollectionTagAdded = CollectionTagAdded,
    PlayerInRange = PlayerInRange
}
