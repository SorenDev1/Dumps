-- https://lua.expert

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local v1, v2, v3, v4, v5, v6, v7
local v8 = nil
local v9
local _ = {
    CFrame.Angles(0, 0, 0),
    CFrame.Angles(1.5707963267948966, 0, 0),
    CFrame.Angles(0, 3.141592653589793, 3.141592653589793),
    CFrame.Angles(-1.5707963267948966, 0, 0),
    CFrame.Angles(0, 3.141592653589793, 1.5707963267948966),
    CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966),
    CFrame.Angles(0, 0, 1.5707963267948966),
    CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966),
    CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0),
    CFrame.Angles(0, -1.5707963267948966, 0),
    CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0),
    CFrame.Angles(0, 1.5707963267948966, 3.141592653589793),
    CFrame.Angles(0, -1.5707963267948966, 3.141592653589793),
    CFrame.Angles(0, 3.141592653589793, 0),
    CFrame.Angles(-1.5707963267948966, -3.141592653589793, 0),
    CFrame.Angles(0, 0, 3.141592653589793),
    CFrame.Angles(1.5707963267948966, 3.141592653589793, 0),
    CFrame.Angles(0, 0, -1.5707963267948966),
    CFrame.Angles(0, -1.5707963267948966, -1.5707963267948966),
    CFrame.Angles(0, -3.141592653589793, -1.5707963267948966),
    CFrame.Angles(0, 1.5707963267948966, -1.5707963267948966),
    CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0),
    CFrame.Angles(0, 1.5707963267948966, 0),
    CFrame.Angles(-1.5707963267948966, 1.5707963267948966, 0)
}

local function alloc(p1) -- line: 49
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v5 (ref)
    if v2 + p1 > v3 then
        while v2 + p1 > v3 do
            v3 *= 2
        end

        local v10 = buffer.create(v3)

        buffer.copy(v10, 0, v1, 0, v2)
        v1 = v10
    end

    v5 = v2
    v2 += p1

    return v5
end

local function read(p2) -- line: 67
    -- upvalues: v7 (ref)
    local v11 = v7

    v7 += p2

    return v11
end

local function save() -- line: 74
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    return {
        buff = v1,
        used = v2,
        size = v3,
        inst = v4
    }
end

local function load(p3) -- line: 83
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    v1 = p3.buff
    v2 = p3.used
    v3 = p3.size
    v4 = p3.inst
end

local function load_empty() -- line: 95
    -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref)
    v1 = buffer.create(64)
    v2 = 0
    v3 = 64
    v4 = {}
end

v1 = buffer.create(64)
v2 = 0
v3 = 64
v4 = {}

local t1 = {}

if RunService:IsRunning() then
    if RunService:IsServer() then
        error("Cannot use the client module on the server!")
    end

    local v12 = ReplicatedStorage:WaitForChild("ZAP", 10)

    assert(v12, "Timed out waiting for ReplicatedStorage.ZAP")

    local v13 = v12:WaitForChild("ZAP_RELIABLE", 10)

    assert(v13, "Timed out waiting for ReplicatedStorage.ZAP.ZAP_RELIABLE")
    assert(v13:IsA("RemoteEvent"), "Expected ZAP_RELIABLE to be a RemoteEvent")

    local function SendEvents() -- line: 157
        -- upvalues: v1 (ref), v2 (ref), v3 (ref), v4 (ref), v13 (copy)
        if v2 == 0 then
            return
        end

        local v14 = buffer.create(v2)

        buffer.copy(v14, 0, v1, 0, v2)
        v13:FireServer(v14, v4)
        v1 = buffer.create(64)
        v2 = 0
        v3 = 64
        table.clear(v4)
    end

    RunService.Heartbeat:Connect(SendEvents)

    local v17 = table.create(11)
    local v18 = table.create(11)

    v17[0] = {}
    v18[0] = {}
    v17[1] = {}
    v18[1] = {}
    v17[2] = {}
    v18[2] = {}
    v17[3] = {}
    v18[3] = {}
    v17[4] = {}
    v18[4] = {}
    v17[5] = {}
    v18[5] = {}
    v17[6] = {}
    v18[6] = {}
    v17[7] = {}
    v18[7] = {}
    v17[8] = {}
    v18[8] = {}
    v17[9] = {}
    v18[9] = {}
    v17[10] = {}
    v18[10] = {}
    v13.OnClientEvent:Connect(function(p4, p5) -- line: 197
        -- upvalues: v6 (ref), v7 (ref), v8 (ref), v9 (ref), v17 (copy), v18 (copy)
        v6 = p4
        v8 = p5
        v7 = 0
        v9 = 0

        local v19 = buffer.len(p4)

        while v7 < v19 do
            local v20 = v7

            v7 += 1

            local v21 = buffer.readu8(p4, v20)

            if v21 == 0 then
                v9 += 1

                local v22 = v8[v9]

                assert(v22 ~= nil)
                assert(v22:IsA("Model"))

                local v24 = v6
                local v25 = v7

                v7 += 8

                local v26 = buffer.readf64(v24, v25)

                v24 = v6
                v25 = v7
                v7 += 1

                local v27 = buffer.readu8(v24, v25)

                v24 = v6
                v25 = v7
                v7 += 1

                local v28, v29

                if buffer.readu8(v24, v25) == 1 then
                    v25 = v6
                    v28 = v7
                    v7 += 4
                    v24 = buffer.readf32(v25, v28)
                    v28 = v6

                    local v30 = v7

                    v7 += 4
                    v25 = buffer.readf32(v28, v30)
                    v30 = v6

                    local v31 = v7

                    v7 += 4
                    v28 = buffer.readf32(v30, v31)
                    v29 = vector.create(v24, v25, v28)
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v32

                if buffer.readu8(v24, v25) == 1 then
                    v9 += 1
                    v32 = v8[v9]
                    assert(v32 == nil or v32:IsA("Model"))
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local t2

                if buffer.readu8(v24, v25) == 1 then
                    t2 = {}
                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 8
                        t2.horizontal = buffer.readf64(v24, v25)
                    else
                        t2.horizontal = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 8
                        t2.vertical = buffer.readf64(v24, v25)
                    else
                        t2.vertical = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t2.disabled = buffer.readu8(v25, v28) == 1
                    else
                        t2.disabled = nil
                    end
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v35

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 2
                    v35 = buffer.readu16(v24, v25)
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v36, t4

                if buffer.readu8(v24, v25) == 1 then
                    local t5 = {}

                    t4 = t5
                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 2
                        v36 = buffer.readu16(v24, v25)
                        v24 = buffer.readstring
                        v25 = v6
                        v28 = v7
                        v7 += v36
                        t5.itemUsed = v24(v25, v28, v36)
                    else
                        t5.itemUsed = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 4
                        t5.swingTimeRatio = buffer.readf32(v24, v25)
                    else
                        t5.swingTimeRatio = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        t5.projectileData = {}
                        v36 = t5.projectileData
                        v25 = v6
                        v28 = v7
                        v7 += 2
                        v36.projectileType = buffer.readu16(v25, v28)
                        v9 += 1
                        t5.projectileData.projectileModel = v8[v9]
                        assert(t5.projectileData.projectileModel ~= nil)
                        v24 = t5.projectileData.projectileModel
                        assert(v24:IsA("Model"))
                    else
                        t5.projectileData = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 1
                        t5.guidedProjectile = buffer.readu8(v24, v25)
                    else
                        t5.guidedProjectile = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.paintBlast = buffer.readu8(v25, v28) == 1
                    else
                        t5.paintBlast = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.pyroBrittleAttack = buffer.readu8(v25, v28) == 1
                    else
                        t5.pyroBrittleAttack = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v24 = v6
                        v25 = v7
                        v7 += 4
                        t5.chargeRatio = buffer.readf32(v24, v25)
                    else
                        t5.chargeRatio = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.isVoidAttack = buffer.readu8(v25, v28) == 1
                    else
                        t5.isVoidAttack = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.isDoubleHit = buffer.readu8(v25, v28) == 1
                    else
                        t5.isDoubleHit = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.halloweenEventFog = buffer.readu8(v25, v28) == 1
                    else
                        t5.halloweenEventFog = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.halloweenLaser = buffer.readu8(v25, v28) == 1
                    else
                        t5.halloweenLaser = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.seahorseAttack = buffer.readu8(v25, v28) == 1
                    else
                        t5.seahorseAttack = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.headshot = buffer.readu8(v25, v28) == 1
                    else
                        t5.headshot = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.damageOverTime = buffer.readu8(v25, v28) == 1
                    else
                        t5.damageOverTime = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.ignorePurgatoryDisable = buffer.readu8(v25, v28) == 1
                    else
                        t5.ignorePurgatoryDisable = nil
                    end

                    v24 = v6
                    v25 = v7
                    v7 += 1

                    if buffer.readu8(v24, v25) == 1 then
                        v25 = v6
                        v28 = v7
                        v7 += 1
                        t5.spiderKill = buffer.readu8(v25, v28) == 1
                    else
                        t5.spiderKill = nil
                    end
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v38

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 1
                    v38 = buffer.readu8(v24, v25) == 1
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v39

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 2
                    v39 = buffer.readu16(v24, v25)
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local t6

                if buffer.readu8(v24, v25) == 1 then
                    t6 = {}
                    v24 = v6
                    v25 = v7
                    v7 += 2
                    v36 = buffer.readu16(v24, v25)

                    for i = 1, v36 do
                        local v40 = v6
                        local v41 = v7

                        v7 += 2
                        t6[i] = buffer.readu16(v40, v41)
                    end
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v42

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 1
                    v42 = buffer.readu8(v24, v25) == 1
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v43

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 1
                    v43 = buffer.readu8(v24, v25) == 1
                end

                v24 = v6
                v25 = v7
                v7 += 1

                local v44

                if buffer.readu8(v24, v25) == 1 then
                    v24 = v6
                    v25 = v7
                    v7 += 1
                    v44 = buffer.readu8(v24, v25)
                end

                if v17[0][1] then
                    for _, v45 in v17[0] do
                        task.spawn(v45, v22, v26, v27, v29, v32, t2, v35, t4, v38, v39, t6, v42, v43, v44)
                    end
                else
                    v24 = v18[0]
                    v25 = {
                        v22,
                        v26,
                        v27,
                        v29,
                        v32,
                        t2,
                        v35,
                        t4,
                        v38,
                        v39,
                        t6,
                        v42,
                        v43,
                        v44
                    }
                    table.insert(v24, v25)

                    if #v18[0] > 64 then
                        warn((`[ZAP] {#v18[0]} events in queue for EntityDamageEventZap. Did you forget to attach a listener?`))
                    end
                end
            else
                local v46, v47, v48, v49, v50, v51, v52

                if v21 == 1 then
                    v48 = v6
                    v49 = v7
                    v7 += 2
                    v47 = buffer.readu16(v48, v49)
                    v49 = v6
                    v50 = v7
                    v7 += 4
                    v48 = buffer.readf32(v49, v50)
                    v50 = v6
                    v51 = v7
                    v7 += 4
                    v49 = buffer.readf32(v50, v51)
                    v51 = v6
                    v52 = v7
                    v7 += 4
                    v50 = buffer.readf32(v51, v52)
                    v46 = vector.create(v48, v49, v50)

                    if v17[1][1] then
                        for _, v53 in v17[1] do
                            task.spawn(v53, v47, v46)
                        end
                    else
                        v48 = v18[1]
                        v49 = {
                            v47,
                            v46
                        }
                        table.insert(v48, v49)

                        if #v18[1] > 64 then
                            warn((`[ZAP] {#v18[1]} events in queue for PickupItemEventZap. Did you forget to attach a listener?`))
                        end
                    end
                else
                    local v54, v55, v56, v57, v58, v59, v60, v61, v62, v63

                    if v21 == 2 then
                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v9 += 1
                            v63 = v8[v9]
                        end

                        v62 = v6
                        v54 = v7
                        v7 += 4
                        v61 = buffer.readf32(v62, v54)
                        v54 = v6
                        v57 = v7
                        v7 += 4
                        v62 = buffer.readf32(v54, v57)
                        v57 = v6
                        v56 = v7
                        v7 += 4
                        v54 = buffer.readf32(v57, v56)
                        v58 = vector.create(v61, v62, v54)
                        v9 += 1
                        v47 = v8[v9]
                        v61 = v47 ~= nil
                        assert(v61)
                        assert(v47:IsA("Model"))

                        local v64 = buffer.readstring

                        v61 = v6
                        v62 = v7
                        v7 += 8
                        v64 = v64(v61, v62, 8)
                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v9 += 1
                            v49 = v8[v9]
                            assert(v49 == nil or v49:IsA("Accessory"))
                        else
                            v49 = nil
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v9 += 1
                            v50 = v8[v9]
                            assert(v50 == nil or v50:IsA("BasePart"))
                        else
                            v50 = nil
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v9 += 1
                            v51 = v8[v9]
                            assert(v51 == nil or v51:IsA("Model"))
                        else
                            v51 = nil
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v52 = {}
                            v61 = v6
                            v62 = v7
                            v7 += 1

                            if buffer.readu8(v61, v62) == 1 then
                                v61 = v6
                                v62 = v7
                                v7 += 4
                                v52.drawDurationSec = buffer.readf32(v61, v62)
                            else
                                v52.drawDurationSec = nil
                            end

                            v61 = v6
                            v62 = v7
                            v7 += 1

                            if buffer.readu8(v61, v62) == 1 then
                                local readstring = buffer.readstring

                                v61 = v6
                                v62 = v7
                                v7 += 8
                                v52.shotId = readstring(v61, v62, 8)
                            else
                                v52.shotId = nil
                            end
                        else
                            v52 = nil
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v61 = v6
                            v62 = v7
                            v7 += 1
                            v60 = buffer.readu8(v61, v62) == 1
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v61 = v6
                            v62 = v7
                            v7 += 1
                            v59 = buffer.readu8(v61, v62) == 1
                        end

                        v61 = v6
                        v62 = v7
                        v7 += 1

                        if buffer.readu8(v61, v62) == 1 then
                            v55 = {}
                            v61 = v6
                            v62 = v7
                            v7 += 1

                            if buffer.readu8(v61, v62) == 1 then
                                v62 = v6
                                v54 = v7
                                v7 += 1
                                v55.detectHitTerrain = buffer.readu8(v62, v54) == 1
                            else
                                v55.detectHitTerrain = nil
                            end
                        end

                        if v17[2][1] then
                            for _, v71 in v17[2] do
                                task.spawn(v71, v63, v58, v47, v64, v49, v50, v51, v52, v60, v59, v55)
                            end
                        else
                            v61 = v18[2]
                            v62 = {
                                v63,
                                v58,
                                v47,
                                v64,
                                v49,
                                v50,
                                v51,
                                v52,
                                v60,
                                v59,
                                v55
                            }
                            table.insert(v61, v62)

                            if #v18[2] > 64 then
                                warn((`[ZAP] {#v18[2]} events in queue for ProjectileLaunchZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 3 then
                        v55 = v6
                        v58 = v7
                        v7 += 4
                        v59 = buffer.readf32(v55, v58)
                        v58 = v6
                        v61 = v7
                        v7 += 4
                        v55 = buffer.readf32(v58, v61)
                        v61 = v6
                        v62 = v7
                        v7 += 4
                        v58 = buffer.readf32(v61, v62)
                        v60 = vector.create(v59, v55, v58)
                        v59 = v6
                        v55 = v7
                        v7 += 1

                        local v72 = buffer.readu8(v59, v55)

                        v9 += 1
                        v47 = v8[v9]
                        v59 = v47 ~= nil
                        assert(v59)
                        assert(v47:IsA("Model"))
                        v59 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v59, v55) == 1 then
                            v9 += 1
                            v48 = v8[v9]
                            assert(v48 == nil or v48:IsA("Accessory"))
                        else
                            v48 = nil
                        end

                        v59 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v59, v55) == 1 then
                            v9 += 1
                            v49 = v8[v9]
                            assert(v49 == nil or v49:IsA("BasePart"))
                        else
                            v49 = nil
                        end

                        v59 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v59, v55) == 1 then
                            v9 += 1
                            v50 = v8[v9]
                            assert(v50 == nil or v50:IsA("Player"))
                        else
                            v50 = nil
                        end

                        v59 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v59, v55) == 1 then
                            v9 += 1
                            v51 = v8[v9]
                            assert(v51 == nil or v51:IsA("Model"))
                        else
                            v51 = nil
                        end

                        v59 = v6
                        v55 = v7
                        v7 += 1

                        if buffer.readu8(v59, v55) == 1 then
                            v59 = v6
                            v55 = v7
                            v7 += 1
                            v52 = buffer.readu8(v59, v55) == 1
                        else
                            v52 = nil
                        end

                        if v17[3][1] then
                            for _, v81 in v17[3] do
                                task.spawn(v81, v60, v72, v47, v48, v49, v50, v51, v52)
                            end
                        else
                            v59 = v18[3]
                            v55 = {
                                v60,
                                v72,
                                v47,
                                v48,
                                v49,
                                v50,
                                v51,
                                v52
                            }
                            table.insert(v59, v55)

                            if #v18[3] > 64 then
                                warn((`[ZAP] {#v18[3]} events in queue for ProjectileImpactZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 4 then
                        v63 = {}
                        v48 = v6
                        v49 = v7
                        v7 += 2
                        v47 = buffer.readu16(v48, v49)

                        for i = 1, v47 do
                            v51 = {}
                            v59 = v6
                            v55 = v7
                            v7 += 2
                            v60 = buffer.readu16(v59, v55)
                            v55 = v6
                            v58 = v7
                            v7 += 2
                            v59 = buffer.readu16(v55, v58)
                            v58 = v6
                            v61 = v7
                            v7 += 2
                            v55 = buffer.readu16(v58, v61)
                            v51.center = vector.create(v60, v59, v55)
                            v59 = v6
                            v55 = v7
                            v7 += 1
                            v60 = buffer.readu8(v59, v55)
                            v55 = v6
                            v58 = v7
                            v7 += 1
                            v59 = buffer.readu8(v55, v58)
                            v51.radius = vector.create(v60, v59, 0)
                            v59 = v6
                            v55 = v7
                            v7 += 1
                            v51.box = buffer.readu8(v59, v55) == 1
                            v60 = v6
                            v59 = v7
                            v7 += 1

                            if buffer.readu8(v60, v59) == 1 then
                                v60 = v6
                                v59 = v7
                                v7 += 2
                                v52 = buffer.readu16(v60, v59)
                                v60 = buffer.readstring
                                v59 = v6
                                v55 = v7
                                v7 += v52
                                v51.whiteListTeamId = v60(v59, v55, v52)
                            else
                                v51.whiteListTeamId = nil
                            end

                            v63[i] = v51
                        end

                        v49 = v6
                        v50 = v7
                        v7 += 1
                        v20 = buffer.readu8(v49, v50) == 1

                        if v17[4][1] then
                            for _, v82 in v17[4] do
                                task.spawn(v82, v63, v20)
                            end
                        else
                            v49 = v18[4]
                            v50 = {
                                v63,
                                v20
                            }
                            table.insert(v49, v50)

                            if #v18[4] > 64 then
                                warn((`[ZAP] {#v18[4]} events in queue for UpdateMapDataZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 5 then
                        v49 = v6
                        v50 = v7
                        v7 += 2
                        v48 = buffer.readu16(v49, v50)
                        v50 = v6
                        v51 = v7
                        v7 += 2
                        v49 = buffer.readu16(v50, v51)
                        v51 = v6
                        v52 = v7
                        v7 += 2
                        v50 = buffer.readu16(v51, v52)
                        v47 = vector.create(v48, v49, v50)
                        v48 = v6
                        v49 = v7
                        v7 += 2
                        v46 = buffer.readu16(v48, v49)
                        v48 = buffer.readstring
                        v49 = v6
                        v50 = v7
                        v7 += v46
                        v48 = v48(v49, v50, v46)

                        if v17[5][1] then
                            for _, v83 in v17[5] do
                                task.spawn(v83, v47, v48)
                            end
                        else
                            v49 = v18[5]
                            v50 = {
                                v47,
                                v48
                            }
                            table.insert(v49, v50)

                            if #v18[5] > 64 then
                                warn((`[ZAP] {#v18[5]} events in queue for PlaceBlockEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 6 then
                        v52 = v6
                        v60 = v7
                        v7 += 2
                        v51 = buffer.readu16(v52, v60)
                        v60 = v6
                        v59 = v7
                        v7 += 2
                        v52 = buffer.readu16(v60, v59)
                        v59 = v6
                        v55 = v7
                        v7 += 2
                        v60 = buffer.readu16(v59, v55)
                        v50 = vector.create(v51, v52, v60)
                        v51 = v6
                        v52 = v7
                        v7 += 2

                        local v84 = buffer.readu16(v51, v52)

                        v51 = buffer.readstring
                        v52 = v6
                        v60 = v7
                        v7 += v84
                        v51 = v51(v52, v60, v84)
                        v60 = v6
                        v59 = v7
                        v7 += 4
                        v52 = buffer.readf32(v60, v59)
                        v59 = v6
                        v55 = v7
                        v7 += 4
                        v60 = buffer.readf32(v59, v55)
                        v55 = v6
                        v58 = v7
                        v7 += 4
                        v59 = buffer.readf32(v55, v58)

                        local v85 = vector.create(v52, v60, v59)

                        v52 = v6
                        v60 = v7
                        v7 += 1

                        if buffer.readu8(v52, v60) == 1 then
                            v60 = v6
                            v59 = v7
                            v7 += 1
                            v52 = buffer.readu8(v60, v59)
                            v59 = v6
                            v55 = v7
                            v7 += 1
                            v60 = buffer.readu8(v59, v55)
                            v55 = v6
                            v58 = v7
                            v7 += 1
                            v59 = buffer.readu8(v55, v58)
                            v48 = vector.create(v52, v60, v59)
                        else
                            v48 = nil
                        end

                        v52 = v6
                        v60 = v7
                        v7 += 1

                        if buffer.readu8(v52, v60) == 1 then
                            v9 += 1
                            v49 = v8[v9]
                            assert(v49 == nil or v49:IsA("Player"))
                        else
                            v49 = nil
                        end

                        if v17[6][1] then
                            for _, v88 in v17[6] do
                                task.spawn(v88, v50, v51, v85, v48, v49)
                            end
                        else
                            v52 = v18[6]
                            v60 = {
                                v50,
                                v51,
                                v85,
                                v48,
                                v49
                            }
                            table.insert(v52, v60)

                            if #v18[6] > 64 then
                                warn((`[ZAP] {#v18[6]} events in queue for BreakBlockEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 7 then
                        v9 += 1
                        v63 = v8[v9]
                        v50 = v63 ~= nil
                        assert(v50)
                        assert(v63:IsA("Model"))
                        v50 = v6
                        v51 = v7
                        v7 += 8
                        v49 = buffer.readf64(v50, v51)
                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v50 = v6
                            v51 = v7
                            v7 += 2

                            local v89 = buffer.readu16(v50, v51)

                            v50 = buffer.readstring
                            v51 = v6
                            v52 = v7
                            v7 += v89
                            v47 = v50(v51, v52, v89)
                        else
                            v47 = nil
                        end

                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v50 = v6
                            v51 = v7
                            v7 += 1
                            v48 = buffer.readu8(v50, v51) == 1
                        else
                            v48 = nil
                        end

                        if v17[7][1] then
                            for _, v90 in v17[7] do
                                task.spawn(v90, v63, v49, v47, v48)
                            end
                        else
                            v50 = v18[7]
                            v51 = {
                                v63,
                                v49,
                                v47,
                                v48
                            }
                            table.insert(v50, v51)

                            if #v18[7] > 64 then
                                warn((`[ZAP] {#v18[7]} events in queue for EntityHealEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 8 then
                        v59 = v6
                        v55 = v7
                        v7 += 2
                        v60 = buffer.readu16(v59, v55)
                        v59 = buffer.readstring
                        v55 = v6
                        v58 = v7
                        v7 += v60
                        v59 = v59(v55, v58, v60)

                        local v91 = v6

                        v55 = v7
                        v7 += 2
                        v60 = buffer.readu16(v91, v55)
                        v91 = buffer.readstring
                        v55 = v6
                        v58 = v7
                        v7 += v60
                        v91 = v91(v55, v58, v60)

                        local v92 = v6

                        v55 = v7
                        v7 += 2
                        v60 = buffer.readu16(v92, v55)
                        v92 = buffer.readstring
                        v55 = v6
                        v58 = v7
                        v7 += v60
                        v92 = v92(v55, v58, v60)
                        v55 = v6
                        v58 = v7
                        v7 += 8

                        local v93 = buffer.readf64(v55, v58)

                        v49 = {}
                        v58 = v6
                        v61 = v7
                        v7 += 1
                        v49.shouldDisplay = buffer.readu8(v58, v61) == 1
                        v55 = v6
                        v58 = v7
                        v7 += 1

                        if buffer.readu8(v55, v58) == 1 then
                            v58 = v6
                            v61 = v7
                            v7 += 1
                            v49.permanentDisplay = buffer.readu8(v58, v61) == 1
                        else
                            v49.permanentDisplay = nil
                        end

                        v55 = v6
                        v58 = v7
                        v7 += 1

                        local fromRGB

                        if buffer.readu8(v55, v58) == 1 then
                            fromRGB = Color3.fromRGB
                            v58 = v6
                            v61 = v7
                            v7 += 1
                            v55 = buffer.readu8(v58, v61)
                            v61 = v6
                            v62 = v7
                            v7 += 1
                            v58 = buffer.readu8(v61, v62)
                            v62 = v6
                            v54 = v7
                            v7 += 1
                            v50 = fromRGB(v55, v58, (buffer.readu8(v62, v54)))
                        else
                            v50 = nil
                        end

                        v55 = v6
                        v58 = v7
                        v7 += 1

                        if buffer.readu8(v55, v58) == 1 then
                            fromRGB = Color3.fromRGB
                            v58 = v6
                            v61 = v7
                            v7 += 1
                            v55 = buffer.readu8(v58, v61)
                            v61 = v6
                            v62 = v7
                            v7 += 1
                            v58 = buffer.readu8(v61, v62)
                            v62 = v6
                            v54 = v7
                            v7 += 1
                            v51 = fromRGB(v55, v58, (buffer.readu8(v62, v54)))
                        else
                            v51 = nil
                        end

                        v55 = v6
                        v58 = v7
                        v7 += 1

                        if buffer.readu8(v55, v58) == 1 then
                            v55 = v6
                            v58 = v7
                            v7 += 4
                            v52 = buffer.readf32(v55, v58)
                        else
                            v52 = nil
                        end

                        if v17[8][1] then
                            for _, v94 in v17[8] do
                                task.spawn(v94, v59, v91, v92, v93, v49, v50, v51, v52)
                            end
                        else
                            v55 = v18[8]
                            v58 = {
                                v59,
                                v91,
                                v92,
                                v93,
                                v49,
                                v50,
                                v51,
                                v52
                            }
                            table.insert(v55, v58)

                            if #v18[8] > 64 then
                                warn((`[ZAP] {#v18[8]} events in queue for AddMatchEventCountdownZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 9 then
                        v48 = v6
                        v49 = v7
                        v7 += 8
                        v47 = buffer.readf64(v48, v49)
                        v48 = v6
                        v49 = v7
                        v7 += 2
                        v46 = buffer.readu16(v48, v49)
                        v48 = buffer.readstring
                        v49 = v6
                        v50 = v7
                        v7 += v46
                        v48 = v48(v49, v50, v46)

                        if v17[9][1] then
                            for _, v95 in v17[9] do
                                task.spawn(v95, v47, v48)
                            end
                        else
                            v49 = v18[9]
                            v50 = {
                                v47,
                                v48
                            }
                            table.insert(v49, v50)

                            if #v18[9] > 64 then
                                warn((`[ZAP] {#v18[9]} events in queue for KitsUpdateEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    elseif v21 == 10 then
                        local t8 = {}

                        v47 = v6
                        v48 = v7
                        v7 += 1

                        if buffer.readu8(v47, v48) == 1 then
                            v47 = v6
                            v48 = v7
                            v7 += 2
                            v20 = buffer.readu16(v47, v48)
                            v47 = buffer.readstring
                            v48 = v6
                            v49 = v7
                            v7 += v20
                            t8.teamIdBefore = v47(v48, v49, v20)
                        else
                            t8.teamIdBefore = nil
                        end

                        v47 = v6
                        v48 = v7
                        v7 += 1

                        if buffer.readu8(v47, v48) == 1 then
                            v9 += 1
                            t8.entityInstance = v8[v9]
                            assert(t8.entityInstance == nil or t8.entityInstance:IsA("Model"))
                        else
                            t8.entityInstance = nil
                        end

                        v47 = v6
                        v48 = v7
                        v7 += 1

                        if buffer.readu8(v47, v48) == 1 then
                            v47 = v6
                            v48 = v7
                            v7 += 2
                            v20 = buffer.readu16(v47, v48)
                            v47 = buffer.readstring
                            v48 = v6
                            v49 = v7
                            v7 += v20
                            t8.itemUsed = v47(v48, v49, v20)
                        else
                            t8.itemUsed = nil
                        end

                        v47 = v6
                        v48 = v7
                        v7 += 1
                        t8.damageType = buffer.readu8(v47, v48)
                        v47 = v6
                        v48 = v7
                        v7 += 1

                        if buffer.readu8(v47, v48) == 1 then
                            v9 += 1
                            t8.fromEntity = v8[v9]
                            assert(t8.fromEntity == nil or t8.fromEntity:IsA("Model"))
                        else
                            t8.fromEntity = nil
                        end

                        v48 = v6
                        v49 = v7
                        v7 += 4
                        v47 = buffer.readf32(v48, v49)
                        v49 = v6
                        v50 = v7
                        v7 += 4
                        v48 = buffer.readf32(v49, v50)
                        v50 = v6
                        v51 = v7
                        v7 += 4
                        v49 = buffer.readf32(v50, v51)
                        v20 = Vector3.new(v47, v48, v49)
                        v49 = v6
                        v50 = v7
                        v7 += 4
                        v48 = buffer.readf32(v49, v50)
                        v50 = v6
                        v51 = v7
                        v7 += 4
                        v49 = buffer.readf32(v50, v51)
                        v51 = v6
                        v52 = v7
                        v7 += 4
                        v50 = buffer.readf32(v51, v52)
                        v47 = Vector3.new(v48, v49, v50)
                        v48 = v47.Magnitude
                        t8.cframe = if v48 == 0 then CFrame.new(v20) else CFrame.fromAxisAngle(v47, v48) + v20
                        v50 = v6
                        v51 = v7
                        v7 += 8
                        t8.respawnDuration = buffer.readf64(v50, v51)
                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v50 = v6
                            v51 = v7
                            v7 += 2
                            t8.multiKillCount = buffer.readu16(v50, v51)
                        else
                            t8.multiKillCount = nil
                        end

                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            t8.deathPayout = {}
                            v60 = v6
                            v59 = v7
                            v7 += 2
                            v52 = buffer.readu16(v60, v59)

                            for _ = 1, v52 do
                                v55 = v6
                                v58 = v7
                                v7 += 8
                                v59 = buffer.readf64(v55, v58)
                                v60 = {}
                                v62 = v6
                                v54 = v7
                                v7 += 2
                                v61 = buffer.readu16(v62, v54)

                                for _ = 1, v61 do
                                    v57 = v6
                                    v56 = v7
                                    v7 += 2
                                    v54 = buffer.readu16(v57, v56)

                                    local readstring = buffer.readstring

                                    v57 = v6
                                    v56 = v7
                                    v7 += v54
                                    v54 = readstring(v57, v56, v54)
                                    v62 = {}
                                    v57 = v6
                                    v56 = v7
                                    v7 += 8
                                    v62.amount = buffer.readf64(v57, v56)
                                    v57 = v6
                                    v56 = v7
                                    v7 += 1

                                    if buffer.readu8(v57, v56) == 1 then
                                        v56 = v6

                                        local v98 = v7

                                        v7 += 1
                                        v62.visualOnly = buffer.readu8(v56, v98) == 1
                                    else
                                        v62.visualOnly = nil
                                    end

                                    v60[v54] = v62
                                end

                                t8.deathPayout[v59] = v60
                            end
                        else
                            t8.deathPayout = nil
                        end

                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v51 = v6
                            v52 = v7
                            v7 += 1
                            t8.finalKill = buffer.readu8(v51, v52) == 1
                        else
                            t8.finalKill = nil
                        end

                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v51 = v6
                            v52 = v7
                            v7 += 1
                            t8.noKillSound = buffer.readu8(v51, v52) == 1
                        else
                            t8.noKillSound = nil
                        end

                        v50 = v6
                        v51 = v7
                        v7 += 1

                        if buffer.readu8(v50, v51) == 1 then
                            v51 = v6
                            v52 = v7
                            v7 += 1
                            t8.customUI = buffer.readu8(v51, v52) == 1
                        else
                            t8.customUI = nil
                        end

                        if v17[10][1] then
                            for _, v99 in v17[10] do
                                task.spawn(v99, t8)
                            end
                        else
                            v50 = v18[10]
                            table.insert(v50, t8)

                            if #v18[10] > 64 then
                                warn((`[ZAP] {#v18[10]} events in queue for EntityDeathEventZap. Did you forget to attach a listener?`))
                            end
                        end
                    else
                        error("Unknown event id")
                    end
                end
            end
        end
    end)
    table.freeze(t1)

    return {
        SendEvents = SendEvents,
        EntityDamageEventZap = {
            On = function(p6) -- On | line: 793
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[0], p6)

                for _, v101 in v18[0] do
                    task.spawn(p6, unpack(v101))
                end

                v18[0] = {}

                return function() -- line: 823
                    -- upvalues: p6 (copy), v17 (copy)
                    table.remove(v17[0], table.find(v17[0], p6))
                end
            end
        },
        PickupItemEventZap = {
            On = function(p7) -- On | line: 829
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[1], p7)

                for _, v103 in v18[1] do
                    task.spawn(p7, unpack(v103))
                end

                v18[1] = {}

                return function() -- line: 835
                    -- upvalues: p7 (copy), v17 (copy)
                    table.remove(v17[1], table.find(v17[1], p7))
                end
            end
        },
        ProjectileLaunchZap = {
            On = function(p8) -- On | line: 841
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[2], p8)

                for _, v105 in v18[2] do
                    task.spawn(p8, unpack(v105))
                end

                v18[2] = {}

                return function() -- line: 852
                    -- upvalues: p8 (copy), v17 (copy)
                    table.remove(v17[2], table.find(v17[2], p8))
                end
            end
        },
        ProjectileImpactZap = {
            On = function(p9) -- On | line: 858
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[3], p9)

                for _, v107 in v18[3] do
                    task.spawn(p9, unpack(v107))
                end

                v18[3] = {}

                return function() -- line: 864
                    -- upvalues: p9 (copy), v17 (copy)
                    table.remove(v17[3], table.find(v17[3], p9))
                end
            end
        },
        UpdateMapDataZap = {
            On = function(p10) -- On | line: 870
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[4], p10)

                for _, v109 in v18[4] do
                    task.spawn(p10, unpack(v109))
                end

                v18[4] = {}

                return function() -- line: 881
                    -- upvalues: p10 (copy), v17 (copy)
                    table.remove(v17[4], table.find(v17[4], p10))
                end
            end
        },
        PlaceBlockEventZap = {
            On = function(p11) -- On | line: 887
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[5], p11)

                for _, v111 in v18[5] do
                    task.spawn(p11, unpack(v111))
                end

                v18[5] = {}

                return function() -- line: 893
                    -- upvalues: p11 (copy), v17 (copy)
                    table.remove(v17[5], table.find(v17[5], p11))
                end
            end
        },
        BreakBlockEventZap = {
            On = function(p12) -- On | line: 899
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[6], p12)

                for _, v113 in v18[6] do
                    task.spawn(p12, unpack(v113))
                end

                v18[6] = {}

                return function() -- line: 905
                    -- upvalues: p12 (copy), v17 (copy)
                    table.remove(v17[6], table.find(v17[6], p12))
                end
            end
        },
        EntityHealEventZap = {
            On = function(p13) -- On | line: 911
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[7], p13)

                for _, v115 in v18[7] do
                    task.spawn(p13, unpack(v115))
                end

                v18[7] = {}

                return function() -- line: 917
                    -- upvalues: p13 (copy), v17 (copy)
                    table.remove(v17[7], table.find(v17[7], p13))
                end
            end
        },
        AddMatchEventCountdownZap = {
            On = function(p14) -- On | line: 923
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[8], p14)

                for _, v117 in v18[8] do
                    task.spawn(p14, unpack(v117))
                end

                v18[8] = {}

                return function() -- line: 932
                    -- upvalues: p14 (copy), v17 (copy)
                    table.remove(v17[8], table.find(v17[8], p14))
                end
            end
        },
        KitsUpdateEventZap = {
            On = function(p15) -- On | line: 938
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[9], p15)

                for _, v119 in v18[9] do
                    task.spawn(p15, unpack(v119))
                end

                v18[9] = {}

                return function() -- line: 944
                    -- upvalues: p15 (copy), v17 (copy)
                    table.remove(v17[9], table.find(v17[9], p15))
                end
            end
        },
        EntityDeathEventZap = {
            On = function(p16) -- On | line: 950
                -- upvalues: v17 (copy), v18 (copy)
                table.insert(v17[10], p16)

                for _, v121 in v18[10] do
                    task.spawn(p16, v121)
                end

                v18[10] = {}

                return function() -- line: 972
                    -- upvalues: p16 (copy), v17 (copy)
                    table.remove(v17[10], table.find(v17[10], p16))
                end
            end
        }
    }
end

local function v122() -- line: 108
end

return (table.freeze({
    SendEvents = v122,
    EntityDamageEventZap = table.freeze({
        On = v122
    }),
    PickupItemEventZap = table.freeze({
        On = v122
    }),
    ProjectileLaunchZap = table.freeze({
        On = v122
    }),
    ProjectileImpactZap = table.freeze({
        On = v122
    }),
    UpdateMapDataZap = table.freeze({
        On = v122
    }),
    PlaceBlockEventZap = table.freeze({
        On = v122
    }),
    BreakBlockEventZap = table.freeze({
        On = v122
    }),
    EntityHealEventZap = table.freeze({
        On = v122
    }),
    AddMatchEventCountdownZap = table.freeze({
        On = v122
    }),
    KitsUpdateEventZap = table.freeze({
        On = v122
    }),
    EntityDeathEventZap = table.freeze({
        On = v122
    })
}))
