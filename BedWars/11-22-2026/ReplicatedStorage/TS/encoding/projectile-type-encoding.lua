-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local ProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "projectile-meta").ProjectileMeta
local GuidedProjectileMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "projectile", "guided-projectile", "guided-projectile-meta").GuidedProjectileMeta
local t1 = {}
local t2 = {}
local t3 = {}
local t4 = {}

return {
    getProjectileTypeEncoding = function(p1) -- getProjectileTypeEncoding | line: 10
        -- upvalues: v1 (copy), ProjectileMeta (copy), t1 (copy), t2 (copy)
        if next(t1) ~= nil then
            return t1[p1]
        end

        local v2 = v1.keys(ProjectileMeta)

        local function v3(p2, p3) -- line: 13
            -- upvalues: t1 (copy), t2 (copy)
            t1[p2] = p3
            t2[p3] = p2
        end

        for v4, v5 in v2 do
            local v6 = v4 - 1

            t1[v5] = v6
            t2[v6] = v5
        end

        return t1[p1]
    end,
    getProjectileTypeByEncoding = function(p4) -- getProjectileTypeByEncoding | line: 28
        -- upvalues: v1 (copy), ProjectileMeta (copy), t1 (copy), t2 (copy)
        if next(t1) ~= nil then
            return t2[p4]
        end

        local v7 = v1.keys(ProjectileMeta)

        local function v8(p5, p6) -- line: 31
            -- upvalues: t1 (copy), t2 (copy)
            t1[p5] = p6
            t2[p6] = p5
        end

        for v9, v10 in v7 do
            local v11 = v9 - 1

            t1[v10] = v11
            t2[v11] = v10
        end

        return t2[p4]
    end,
    getGuidedProjectileTypeEncoding = function(p7) -- getGuidedProjectileTypeEncoding | line: 46
        -- upvalues: v1 (copy), GuidedProjectileMeta (copy), t3 (copy)
        if next(t3) ~= nil then
            return t3[p7]
        end

        local v12 = v1.keys(GuidedProjectileMeta)

        local function v13(p8, p9) -- line: 49
            -- upvalues: t3 (copy)
            t3[p8] = p9
        end

        for v14, v15 in v12 do
            t3[v15] = v14 - 1
        end

        return t3[p7]
    end,
    getGuidedProjectileTypeByEncoding = function(p10) -- getGuidedProjectileTypeByEncoding | line: 61
        -- upvalues: v1 (copy), GuidedProjectileMeta (copy), t3 (copy), t4 (copy)
        if next(t3) ~= nil then
            return t4[p10]
        end

        local v17 = v1.keys(GuidedProjectileMeta)

        local function v18(p11, p12) -- line: 64
            -- upvalues: t3 (copy)
            t3[p11] = p12
        end

        for v19, v20 in v17 do
            t3[v20] = v19 - 1
        end

        return t4[p10]
    end,
    projectileTypeEncodings = t1,
    projectileTypeByEncoding = t2,
    guidedProjectileTypeEncodings = t3,
    guidedProjectileTypeByEncoding = t4
}
