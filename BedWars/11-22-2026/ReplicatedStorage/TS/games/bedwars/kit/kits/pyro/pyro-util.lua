-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "pyro", "flamethrower-upgrade")
local FlamethrowerUpgrade, getFlamethrowerUpgradeMeta = v2.FlamethrowerUpgrade, v2.getFlamethrowerUpgradeMeta
local t1 = {
    FLAMETHROWER_COOLDOWN_SEC = 5
}
local t2 = {}

local function getEffects(p1) -- line: 15
    local Descendants = p1:GetDescendants()

    local function v3(p2) -- line: 17
        return p2:IsA("ParticleEmitter") or p2:IsA("Light")
    end

    local t3 = {}
    local n1 = 0

    for v4, v5 in Descendants do
        local _ = v4 - 1

        if v3(v5) == true then
            n1 += 1
            t3[n1] = v5
        end
    end

    return t3
end

function t1.getFireParticles(p3) -- line: 32
    -- upvalues: getEffects (copy)
    local v6 = getEffects(p3)

    local function v7(p4) -- line: 34
        return p4:IsA("ParticleEmitter") and p4.Name == "FireParticle"
    end

    local t4 = {}
    local n2 = 0

    for v8, v9 in v6 do
        local _ = v8 - 1

        if v7(v9) == true then
            n2 += 1
            t4[n2] = v9
        end
    end

    return t4
end

function t1.getSmokeParticles(p5) -- line: 51
    -- upvalues: getEffects (copy)
    local v10 = getEffects(p5)

    local function v11(p6) -- line: 53
        return p6:IsA("ParticleEmitter") and p6.Name == "SmokeParticle"
    end

    local t5 = {}
    local n3 = 0

    for v12, v13 in v10 do
        local _ = v12 - 1

        if v11(v13) == true then
            n3 += 1
            t5[n3] = v13
        end
    end

    return t5
end

function t1.getSparkleParticles(p7) -- line: 70
    -- upvalues: getEffects (copy)
    local v14 = getEffects(p7)

    local function v15(p8) -- line: 72
        return p8:IsA("ParticleEmitter") and p8.Name == "SparkleParticle"
    end

    local t6 = {}
    local n4 = 0

    for v16, v17 in v14 do
        local _ = v16 - 1

        if v15(v17) == true then
            n4 += 1
            t6[n4] = v17
        end
    end

    return t6
end

function t1.getLights(p9) -- line: 89
    -- upvalues: getEffects (copy)
    local v18 = getEffects(p9)

    local function v19(p10) -- line: 91
        return p10:IsA("Light")
    end

    local t7 = {}
    local n5 = 0

    for v20, v21 in v18 do
        local _ = v20 - 1

        if v21:IsA("Light") == true then
            n5 += 1
            t7[n5] = v21
        end
    end

    return t7
end

function t1.getUpgradesFromFlamethrower(p11) -- line: 108
    -- upvalues: v1 (copy), FlamethrowerUpgrade (copy)
    local t8 = {}

    for _, v22 in v1.values(FlamethrowerUpgrade) do
        local Attribute = p11:GetAttribute(v22)

        if Attribute == nil then
            Attribute = -1
        end

        t8[v22] = Attribute
    end

    return t8
end

function t1.setEnabled(p12, p13, p14) -- line: 121
    -- upvalues: FlamethrowerUpgrade (copy), getFlamethrowerUpgradeMeta (copy), t1 (copy), t2 (copy)
    if not p12.Parent then
        return nil
    end

    if p13 then
        t2[p12] = p14
    else
        local v23 = t2[p12]

        if v23 ~= nil and v23 ~= p14 then
            return nil
        end

        t2[p12] = nil
    end

    local v24 = getFlamethrowerUpgradeMeta(FlamethrowerUpgrade.RANGE)
    local n6 = 1
    local Attribute = p12:GetAttribute(FlamethrowerUpgrade.RANGE)

    if Attribute ~= nil then
        local v25 = v24.tiers[Attribute + 1].values[1]

        if v25 == nil then
            v25 = 0
        end

        n6 = 1 + v25 / 100
    end

    for v26, v27 in (t1.getSparkleParticles(p12)) do
        local _ = v26 - 1

        v27.Enabled = p13

        local _ = v27.Enabled
    end

    for v28, v29 in (t1.getFireParticles(p12)) do
        local _ = v28 - 1

        v29.Enabled = p13
        v29.Speed = NumberRange.new(n6 * 25)
    end

    for v30, v31 in (t1.getSmokeParticles(p12)) do
        local _ = v30 - 1

        v31.Enabled = p13
        v31.Speed = NumberRange.new(n6 * 15)
    end

    for v32, v33 in (t1.getLights(p12)) do
        local _ = v32 - 1

        v33.Enabled = p13

        local _ = v33.Enabled
    end
end

function t1.setUpgrades(p15, p16) -- line: 183
    -- upvalues: MapUtil (copy)
    for _, v34 in MapUtil.keys(p16) do
        p15:SetAttribute(v34, p16[v34])
    end
end

return {
    PyroUtil = t1
}
