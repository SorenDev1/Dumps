-- https://lua.expert

return {
    HORIZONTAL_ROTATION_STEP = 1.5707963267948966,
    encodeHorizontalBlockRotation = function(p1) -- encodeHorizontalBlockRotation | line: 4
        return math.clamp(math.floor(p1), 0, 3) + 100
    end,
    decodeHorizontalBlockRotation = function(p2) -- decodeHorizontalBlockRotation | line: 7
        local v2 = p2 - 100

        return if not (v2 < 0) and not (v2 >= 4) and v2 % 1 == 0 then v2 else nil
    end,
    getHorizontalBlockRotationIndex = function(p3, p4) -- getHorizontalBlockRotationIndex | line: 14
        local v3 = if p4 == nil then Vector3.new(0, 0, -1) else p4
        local v4 = p3 * Vector3.new(1, 0, 1)

        if v4.Magnitude < 0.001 then
            return 0
        end

        local Unit = v4.Unit
        local n1 = 0
        local n2 = (-1e999)
        local n3 = 0
        local v5 = false

        while true do
            if v5 then
                n3 += 1
            else
                v5 = true
            end

            if not (n3 < 4) then
                break
            end

            local v6 = CFrame.Angles(0, n3 * 1.5707963267948966, 0):VectorToWorldSpace(v3):Dot(Unit)
            local v7

            if n2 < v6 then
                v7 = n3
            else
                v6 = n2
                v7 = n1
            end

            n2 = v6
            n1 = v7
        end

        return n1
    end
}
