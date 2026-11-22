-- https://lua.expert

local t1 = {
    ["nil"] = 0,
    EnumItem = 4,
    boolean = 1,
    number = 8,
    UDim = 8,
    UDim2 = 16,
    Ray = 24,
    Faces = 6,
    Axes = 6,
    BrickColor = 4,
    Color3 = 12,
    Vector2 = 8,
    Vector3 = 12,
    Instance = 4,
    Vector2int16 = 4,
    Vector3int16 = 6,
    NumberSequenceKeypoint = 12,
    ColorSequenceKeypoint = 16,
    NumberRange = 8,
    Rect = 16,
    PhysicalProperties = 20,
    Color3uint8 = 3
}
local t2 = {
    [CFrame.Angles(0, 0, 0)] = true,
    [CFrame.Angles(0, 3.141592653589793, 0)] = true,
    [CFrame.Angles(1.5707963267948966, 0, 0)] = true,
    [CFrame.Angles(-1.5707963267948966, -3.141592653589793, 0)] = true,
    [CFrame.Angles(0, 3.141592653589793, 3.141592653589793)] = true,
    [CFrame.Angles(0, 0, 3.141592653589793)] = true,
    [CFrame.Angles(-1.5707963267948966, 0, 0)] = true,
    [CFrame.Angles(1.5707963267948966, 3.141592653589793, 0)] = true,
    [CFrame.Angles(0, 3.141592653589793, 1.5707963267948966)] = true,
    [CFrame.Angles(0, 0, -1.5707963267948966)] = true,
    [CFrame.Angles(0, 1.5707963267948966, 1.5707963267948966)] = true,
    [CFrame.Angles(0, -1.5707963267948966, -1.5707963267948966)] = true,
    [CFrame.Angles(0, 0, 1.5707963267948966)] = true,
    [CFrame.Angles(0, -3.141592653589793, -1.5707963267948966)] = true,
    [CFrame.Angles(0, -1.5707963267948966, 1.5707963267948966)] = true,
    [CFrame.Angles(0, 1.5707963267948966, -1.5707963267948966)] = true,
    [CFrame.Angles(-1.5707963267948966, -1.5707963267948966, 0)] = true,
    [CFrame.Angles(1.5707963267948966, 1.5707963267948966, 0)] = true,
    [CFrame.Angles(0, -1.5707963267948966, 0)] = true,
    [CFrame.Angles(0, 1.5707963267948966, 0)] = true,
    [CFrame.Angles(1.5707963267948966, -1.5707963267948966, 0)] = true,
    [CFrame.Angles(-1.5707963267948966, 1.5707963267948966, 0)] = true,
    [CFrame.Angles(0, 1.5707963267948966, 3.141592653589793)] = true,
    [CFrame.Angles(0, -1.5707963267948966, 3.141592653589793)] = true
}

local function GetVLQSize(p1, p2) -- line: 74
    return (math.max(math.ceil((math.log(p2 + p1, 128))), p1))
end

local function GetDataByteSize(p3, p4) -- line: 78
    -- upvalues: t1 (copy), t2 (copy), GetDataByteSize (copy)
    local v4 = typeof(p3)

    if t1[v4] then
        return t1[v4]
    end

    if v4 == "string" or v4 == "buffer" then
        local v5 = v4 == "string" and #p3 or buffer.len(p3)

        return math.max(math.ceil((math.log(v5 + 1, 128))), 1) + v5
    end

    if v4 == "table" then
        if p4[p3] then
            return 0
        end

        p4[p3] = true

        local v9 = p3[1] ~= nil
        local n1 = 0
        local n2 = 0
        local n3 = 1

        for v10, v11 in next, p3 do
            n3 += 1

            if not v9 then
                n1 += GetDataByteSize(v10, p4) + 1
            end

            n2 += GetDataByteSize(v11, p4) + 1
        end

        if v9 then
            return math.max(math.ceil((math.log(n3 + 1, 128))), 1) + n2
        end

        return math.max(math.ceil((math.log(n3 + 1, 128))), 1) + n1 + n2
    end

    if v4 == "CFrame" then
        local v18 = false

        for v19 in next, t2 do
            if v19 == p3.Rotation then
                v18 = true
                break
            end
        end

        if v18 then
            return 13
        end

        return 19
    end

    if v4 == "NumberSequence" or v4 == "ColorSequence" then
        local n4 = 4

        for _, v20 in next, p3.Keypoints do
            n4 += GetDataByteSize(v20, p4)
        end

        return n4
    end

    warn("[PacketSizeCounter]: Unsupported data type: " .. v4)

    return 0
end

local t3 = {
    BaseRemoteOverhead = 9,
    RemoteFunctionOverhead = 2,
    ClientToServerOverhead = 5,
    TypeOverhead = 1,
    GetPacketSize = function(p5) -- GetPacketSize | line: 173
        -- upvalues: GetDataByteSize (copy)
        local v21 = if p5.RemoteType == "RemoteFunction" then 9 + 2 else 9

        if p5.RunContext == "Client" then
            v21 += 5
        end

        local t4 = {}

        for _, v22 in ipairs(p5.PacketData) do
            v21 += GetDataByteSize(v22, t4) + 1
        end

        return v21
    end,
    GetDataByteSize = function(p6) -- GetDataByteSize | line: 195
        -- upvalues: GetDataByteSize (copy)
        return GetDataByteSize(p6, {}) + 1
    end
}

table.freeze(t3)

return t3
