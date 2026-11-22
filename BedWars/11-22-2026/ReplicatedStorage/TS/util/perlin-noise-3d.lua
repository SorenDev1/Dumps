-- https://lua.expert

return {
    perlinNoise3D = function(p1, p2, p3, p4) -- perlinNoise3D | line: 2
        local v1 = if p4 == nil then {} else p4
        local seed = v1.seed

        if seed == nil then
            seed = 0
        end

        local v2 = Random.new(seed):NextInteger(-1E+06, 1E+06)
        local scale = v1.scale

        if scale == nil then
            scale = 50
        end

        local _math = math
        local _math2 = math
        local octaves = v1.octaves

        if octaves == nil then
            octaves = 4
        end

        local v3 = _math2.floor(octaves)
        local v4 = _math.max(1, v3)
        local persistence = v1.persistence

        if persistence == nil then
            persistence = 0.5
        end

        local lacunarity = v1.lacunarity

        if lacunarity == nil then
            lacunarity = 2
        end

        local offsetX = v1.offsetX

        if offsetX == nil then
            offsetX = 0
        end

        local v5 = offsetX + v2
        local offsetY = v1.offsetY

        if offsetY == nil then
            offsetY = 0
        end

        local v6 = offsetY + v2
        local offsetZ = v1.offsetZ

        if offsetZ == nil then
            offsetZ = 0
        end

        local v7 = offsetZ + v2
        local v8 = 1 / scale
        local n1 = 0
        local n2 = 1
        local n3 = 0
        local n4 = 0
        local v9 = false

        while true do
            if v9 then
                n4 += 1
            else
                v9 = true
            end

            if n4 < v4 then
                local v10 = (p1 + v5) * v8
                local v11 = (p2 + v6) * v8
                local v12 = (p3 + v7) * v8

                n1 += math.noise(v10, v11, v12) * n2
                n3 += n2
                n2 *= persistence
                v8 *= lacunarity
                continue
            end

            break
        end

        return n1 / n3
    end
}
