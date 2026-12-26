-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local ConstantManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").ConstantManager
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local v1 = ConstantManager.registerConstants(script, {
    kbUpwardStrength = 10000,
    kbDirectionStrength = 11750,
    kbStandardMass = 300,
    nonGroundedHorizontalResistence = 0.6,
    nonGroundedVerticalResistence = 0.75
})
local t1 = {}
local getDirection, applyKnockbackDirection
local t2 = {}

function t2.applyKnockback(p1, p2, p3, p4) -- line: 17
    -- upvalues: getDirection (ref), applyKnockbackDirection (ref)
    local v2 = getDirection(p1.Position, p3)

    return applyKnockbackDirection(p1, p2, v2, p4)
end

function t2.getHorizontalDistance(p5, p6) -- line: 22
    return Vector3.new(p5.X - p6.X, 0, p5.Z - p6.Z).Magnitude
end

function getDirection(p7, p8) -- line: 26
    if not p8 then
        return (Vector3.new(0, 0, 0))
    end

    local v5 = if p8 == nil then p8 else p8.X

    if v5 == nil then
        v5 = 0
    end

    local v6 = if p8 == nil then p8 else p8.Z

    if v6 == nil then
        v6 = 0
    end

    local v7 = Vector3.new(v5, 0, v6)
    local v8 = Vector3.new(p7.X, 0, p7.Z) - v7

    if v8.Magnitude == 0 then
        return (Vector3.new(0, 0, 0))
    end

    return v8.Unit
end

t2.getDirection = getDirection

local calculateKnockbackVelocity

function t2.calculateKnockbackVelocityRelative(p9, p10, p11, p12) -- line: 63
    -- upvalues: getDirection (ref), calculateKnockbackVelocity (ref)
    local v9 = getDirection(p9.Position, p11)

    return calculateKnockbackVelocity(v9, p10, p12)
end

function calculateKnockbackVelocity(p13, p14, p15) -- line: 75
    -- upvalues: Workspace (copy), v1 (copy)
    if p13.Magnitude == 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v10 = if p15 == nil then p15 else p15.vertical

    if v10 == nil then
        v10 = 1
    end

    local v11 = if p15 == nil then p15 else p15.horizontal

    if v11 == nil then
        v11 = 1
    end

    local v13 = (Vector3.new(0, v1.kbUpwardStrength * v10, 0) + p13.Unit * (v1.kbDirectionStrength * v11)) * (p14 / v1.kbStandardMass)
    local kbmultiplier = Workspace:GetAttribute("kbmultiplier")

    if kbmultiplier == nil then
        kbmultiplier = 1
    end

    return v13 * kbmultiplier * 0.9
end

t2.calculateKnockbackVelocity = calculateKnockbackVelocity

local function getHumanoidFromDescendant(p16) -- line: 114
    -- upvalues: getHumanoidFromDescendant (copy)
    local Humanoid = p16:FindFirstChildWhichIsA("Humanoid")

    if Humanoid then
        return Humanoid
    end

    if p16.Parent then
        return getHumanoidFromDescendant(p16.Parent)
    end

    return nil
end

local applyKnockbackPlatformStand

function applyKnockbackDirection(p17, p18, p19, p20) -- line: 125
    -- upvalues: calculateKnockbackVelocity (ref), applyKnockbackPlatformStand (ref)
    local v14 = calculateKnockbackVelocity(p19, p18, p20)

    applyKnockbackPlatformStand(p17)
    p17:ApplyImpulse(v14)

    return v14
end

t2.applyKnockbackDirection = applyKnockbackDirection

function applyKnockbackPlatformStand(p21) -- line: 138
    -- upvalues: t1 (copy), getHumanoidFromDescendant (copy)
    local Humanoid = p21:FindFirstChildWhichIsA("Humanoid")

    if not Humanoid then
        Humanoid = if p21.Parent then getHumanoidFromDescendant(p21.Parent) else nil
    end

    if not Humanoid then
        return
    end

    Humanoid.PlatformStand = true

    local v15 = math.random()

    t1[Humanoid] = v15
    task.spawn(function() -- line: 145
        -- upvalues: Humanoid (ref), v15 (copy), t1 (copy)
        task.wait(0.065)

        if t1[Humanoid] ~= v15 then
            return nil
        end

        t1[Humanoid] = nil

        if Humanoid.Parent then
            Humanoid.PlatformStand = false
        end
    end)
end

t2.applyKnockbackPlatformStand = applyKnockbackPlatformStand

function t2.predictKnockBackVelocity(p22, p23, p24, p25) -- line: 160
    -- upvalues: getDirection (ref), applyKnockbackDirection (ref), applyKnockbackPlatformStand (ref)
    local v16 = getDirection(p22.Position, p24)

    applyKnockbackPlatformStand(p22)

    return applyKnockbackDirection(p22, p23, v16, p25)
end

return {
    KnockbackConstants = v1,
    KnockbackUtil = t2
}
