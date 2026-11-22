-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local KnitServer = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitServer
local RunService = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").RunService
local t1 = {}
local t2 = {}
local t3 = {}
local t4 = {}
local n1 = 0
local v1 = false
local v2 = false
local v3 = false
local v4 = nil
local v5
local v6 = false
local n2 = 0

local function resetSurfaceBlockCache() -- line: 25
    -- upvalues: t1 (ref), t2 (ref), t3 (ref), n1 (ref), v1 (ref), v2 (ref), v3 (ref), v6 (ref)
    t1 = {}
    t2 = {}
    t3 = {}
    n1 = 0
    v1 = false
    v2 = false
    v3 = false
    v6 = false
end

local function compactSurfaceBlockCacheIfNeeded() -- line: 35
    -- upvalues: t1 (ref), t2 (ref), n1 (ref), n2 (ref)
    if n2 > 0 or n1 == 0 then
        return nil
    end

    local v7 = #t1 - n1 > 0

    if v7 then
        local v8 = n1 < 512

        if not v8 then
            local v9 = n1

            v8 = v9 / #t1 < 0.2
        end

        v7 = v8
    end

    if v7 then
        return nil
    end

    local n3 = 0

    for _, v10 in t1 do
        if t2[v10] == nil then
            local t5 = t1
            local v11 = n3 + 1

            t5[n3 + 1] = v10
            n3 = v11
        end
    end

    while n3 < #t1 do
        local t6 = t1

        t6[#t1] = nil
    end

    t2 = {}
    n1 = 0
end

local function wasOccupiedBeforePendingChanges(p1, p2) -- line: 85
    -- upvalues: t3 (ref)
    if t3[p2] == nil then
        return p1:getBlockAt(p2) ~= nil
    end

    return t3[p2]
end

local function updateSurfaceBlock(p3, p4) -- line: 95
    -- upvalues: t1 (ref), t2 (ref), t3 (ref), n1 (ref)
    local v12 = p4 + Vector3.new(0, 1, 0)
    local v13 = if t3[p4] == nil then p3:getBlockAt(p4) ~= nil else t3[p4]

    v13 = v13 and not (if t3[v12] == nil then p3:getBlockAt(v12) ~= nil else t3[v12])

    local v14 = p3:getBlockAt(p4) ~= nil and p3:getBlockAt(v12) == nil

    if v13 == v14 then
        return nil
    end

    if v14 then
        local t7 = t2
        local v15 = t7[p4] ~= nil

        t7[p4] = nil

        if v15 then
            n1 -= 1
        else
            table.insert(t1, p4)
        end
    elseif t2[p4] == nil then
        local t9 = t2

        t9[p4] = true
        n1 += 1
    end
end

local function flushSurfaceBlockChanges() -- line: 108
    -- upvalues: t3 (ref), v1 (ref), v4 (ref), v6 (ref), compactSurfaceBlockCacheIfNeeded (copy), updateSurfaceBlock (copy)
    if not v6 then
        return nil
    end

    v6 = false

    local v16 = v4
    local v17 = v1

    if not v17 or not v16 then
        t3 = {}

        return nil
    end

    for v18 in t3 do
        updateSurfaceBlock(v16, v18)
    end

    for v19 in t3 do
        local v20 = v19 - Vector3.new(0, 1, 0)

        if t3[v20] == nil then
            updateSurfaceBlock(v16, v20)
        end
    end

    t3 = {}
    compactSurfaceBlockCacheIfNeeded()
end

local function queueSurfaceBlockChange(p5, p6, p7) -- line: 130
    -- upvalues: t3 (ref), v6 (ref), flushSurfaceBlockChanges (copy)
    if t3[p5] ~= nil then
        if t3[p5] == p7 then
            local t11 = t3

            t11[p5] = nil
        end
    else
        local t10 = t3

        t10[p5] = p6
    end

    if v6 then
        return nil
    end

    v6 = true
    task.defer(flushSurfaceBlockChanges)
end

local function getInternalBlockPositionMap(p8) -- line: 181
    local blocks = p8.blocks

    if type(blocks) ~= "table" then
        return nil
    end

    for v21 in blocks do
        return if typeof(v21) == "Vector3" then blocks else nil
    end

    return blocks
end

local function rebuildSurfaceBlockCache(p9, p10) -- line: 192
    -- upvalues: RunService (copy), t1 (ref), t2 (ref), t3 (ref), n1 (ref), v1 (ref), v2 (ref), v3 (ref)
    v1 = false
    v2 = true
    t3 = {}
    t2 = {}
    n1 = 0

    local t12 = {}
    local blocks = p9.blocks
    local elapsed, v22, v23, v24, v25, v26

    if type(blocks) == "table" then
        for v27 in blocks do
            v26 = p10

            if typeof(v27) == "Vector3" then
                while true do
                    table.clear(t12)
                    v3 = false
                    elapsed = os.clock()

                    if blocks then
                        v22 = 2048

                        for v28 in blocks do
                            if p9:getBlockAt(v28 + Vector3.new(0, 1, 0)) == nil then
                                table.insert(t12, v28)
                            end

                            if v26 then
                                v22 -= 1
                                v23 = v22 == 0
                            else
                                v23 = v26
                            end

                            if v23 then
                                if os.clock() - elapsed >= 0.006 then
                                    RunService.Heartbeat:Wait()
                                    elapsed = os.clock()
                                end

                                v22 = 2048
                            end
                        end
                    else
                        v24 = 2048

                        for _, v29 in p9:getAllBlockPositions() do
                            if p9:getBlockAt(v29 + Vector3.new(0, 1, 0)) == nil then
                                table.insert(t12, v29)
                            end

                            if v26 then
                                v24 -= 1
                                v25 = v24 == 0
                            else
                                v25 = v26
                            end

                            if v25 then
                                if os.clock() - elapsed >= 0.006 then
                                    RunService.Heartbeat:Wait()
                                    elapsed = os.clock()
                                end

                                v24 = 2048
                            end
                        end
                    end

                    if v3 and v26 then
                        v26 = false
                        continue
                    end

                    break
                end
            else
                while true do
                    table.clear(t12)
                    v3 = false
                    elapsed = os.clock()
                    v24 = 2048

                    for _, v30 in p9:getAllBlockPositions() do
                        if p9:getBlockAt(v30 + Vector3.new(0, 1, 0)) == nil then
                            table.insert(t12, v30)
                        end

                        if v26 then
                            v24 -= 1
                            v25 = v24 == 0
                        else
                            v25 = v26
                        end

                        if v25 then
                            if os.clock() - elapsed >= 0.006 then
                                RunService.Heartbeat:Wait()
                                elapsed = os.clock()
                            end

                            v24 = 2048
                        end
                    end

                    if v3 and v26 then
                        v26 = false
                        continue
                    end

                    break
                end
            end

            t1 = t12
            v1 = true
            v2 = false

            return
        end
    else
        blocks = nil
    end

    v26 = p10

    while true do
        table.clear(t12)
        v3 = false
        elapsed = os.clock()

        if blocks then
            v22 = 2048

            for v31 in blocks do
                if p9:getBlockAt(v31 + Vector3.new(0, 1, 0)) == nil then
                    table.insert(t12, v31)
                end

                if v26 then
                    v22 -= 1
                    v23 = v22 == 0
                else
                    v23 = v26
                end

                if v23 then
                    if os.clock() - elapsed >= 0.006 then
                        RunService.Heartbeat:Wait()
                        elapsed = os.clock()
                    end

                    v22 = 2048
                end
            end
        else
            v24 = 2048

            for _, v32 in p9:getAllBlockPositions() do
                if p9:getBlockAt(v32 + Vector3.new(0, 1, 0)) == nil then
                    table.insert(t12, v32)
                end

                if v26 then
                    v24 -= 1
                    v25 = v24 == 0
                else
                    v25 = v26
                end

                if v25 then
                    if os.clock() - elapsed >= 0.006 then
                        RunService.Heartbeat:Wait()
                        elapsed = os.clock()
                    end

                    v24 = 2048
                end
            end
        end

        if v3 and v26 then
            v26 = false
            continue
        end

        break
    end

    t1 = t12
    v1 = true
    v2 = false
end

local function ensureSurfaceBlockCache(p11) -- line: 252
    -- upvalues: BlockEngine (copy), KnitServer (copy), t3 (ref), t4 (copy), v1 (ref), v2 (ref), v3 (ref), v4 (ref), v5 (ref), v6 (ref), resetSurfaceBlockCache (copy), compactSurfaceBlockCacheIfNeeded (copy), flushSurfaceBlockChanges (copy), rebuildSurfaceBlockCache (copy)
    local v33 = p11 ~= nil and p11

    if not v2 then
        local v34 = KnitServer.Services.MapService:getWorldsFolder()

        if v34 then
            local v35 = BlockEngine:getStore()

            if v35 ~= v4 or v34 ~= v5 then
                resetSurfaceBlockCache()
                v4 = v35
                v5 = v34

                if t4[v35] == nil then
                    t4[v35] = true

                    local setBlock = v35.setBlock

                    v35.setBlock = function(_, p13, p14) -- line: 162
                        -- upvalues: v35 (copy), setBlock (copy), BlockEngine (copy), t3 (ref), v1 (ref), v2 (ref), v3 (ref), v4 (ref), v6 (ref), flushSurfaceBlockChanges (copy)
                        if not (v1 or v2) or v4 ~= v35 then
                            setBlock(v35, p13, p14)

                            return nil
                        end

                        local v36 = v35:getBlockAt(p13) ~= nil

                        setBlock(v35, p13, p14)

                        local v37 = p14 ~= nil

                        if v36 == v37 then
                            return nil
                        end

                        if v2 then
                            v3 = true
                        else
                            local v38 = BlockEngine:snapPosition(p13)

                            if t3[v38] ~= nil then
                                if t3[v38] == v37 then
                                    t3[v38] = nil
                                end
                            else
                                t3[v38] = v36
                            end

                            if not v6 then
                                v6 = true
                                task.defer(flushSurfaceBlockChanges)
                            end
                        end
                    end
                end
            end

            if not v1 then
                rebuildSurfaceBlockCache(v35, v33)
            end

            flushSurfaceBlockChanges()
            compactSurfaceBlockCacheIfNeeded()

            return v35
        end

        if v5 then
            resetSurfaceBlockCache()
            v5 = nil
        end
    end

    return nil
end

return {
    findRandomSurfaceBlock = function(p15) -- findRandomSurfaceBlock | line: 281
        -- upvalues: RuntimeLib (copy), RunService (copy), t1 (ref), t2 (ref), n1 (ref), n2 (ref), compactSurfaceBlockCacheIfNeeded (copy), ensureSurfaceBlockCache (copy)
        local v39 = ensureSurfaceBlockCache()
        local t15 = t1
        local t16 = t2
        local v40 = #t15

        if v39 and v40 ~= n1 then
            local v41 = math.random(0, v40 - 1)
            local n4 = 128
            local elapsed = os.clock()

            n2 += 1

            local v42, v43 = RuntimeLib.try(function() -- line: 293
                -- upvalues: p15 (copy), v39 (copy), t15 (copy), t16 (copy), v40 (copy), v41 (ref), n4 (ref), elapsed (ref), RuntimeLib (copy), RunService (copy)
                local n5 = 0
                local v44 = false
                local v45

                while true do
                    if v44 then
                        n5 += 1
                    else
                        v44 = true
                    end

                    if n5 < v40 then
                        local v46 = v41

                        v41 += 1
                        v45 = t15[v46 + 1]

                        if v41 == v40 then
                            v41 = 0
                        end

                        if t16[v45] == nil and p15(v39, v45) then
                            break
                        end

                        n4 -= 1

                        if n4 == 0 then
                            n4 = 128

                            if os.clock() - elapsed >= 0.002 then
                                RunService.Heartbeat:Wait()
                                elapsed = os.clock()
                            end
                        end

                        continue
                    end

                    return
                end

                return RuntimeLib.TRY_RETURN, { v45 }
            end, nil, function() -- line: 326
                -- upvalues: n2 (ref), compactSurfaceBlockCacheIfNeeded (copy)
                n2 -= 1
                compactSurfaceBlockCacheIfNeeded()
            end)

            if v42 then
                return unpack(v43)
            end
        end

        return nil
    end,
    initializeSurfaceBlockCache = function() -- initializeSurfaceBlockCache | line: 336
        -- upvalues: ensureSurfaceBlockCache (copy)
        ensureSurfaceBlockCache(true)
    end,
    getSurfaceBlockCount = function() -- getSurfaceBlockCount | line: 339
        -- upvalues: t1 (ref), n1 (ref), ensureSurfaceBlockCache (copy)
        if ensureSurfaceBlockCache() then
            return #t1 - n1
        end

        return 0
    end
}
