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

function getDirection(p5, p6) -- line: 22
    if not p6 then
        return (Vector3.new(0, 0, 0))
    end

    local v3 = if p6 == nil then p6 else p6.X

    if v3 == nil then
        v3 = 0
    end

    local v4 = if p6 == nil then p6 else p6.Z

    if v4 == nil then
        v4 = 0
    end

    local v5 = Vector3.new(v3, 0, v4)
    local v6 = Vector3.new(p5.X, 0, p5.Z) - v5

    if v6.Magnitude == 0 then
        return (Vector3.new(0, 0, 0))
    end

    return v6.Unit
end

t2.getDirection = getDirection

local calculateKnockbackVelocity

function t2.calculateKnockbackVelocityRelative(p7, p8, p9, p10) -- line: 59
    -- upvalues: getDirection (ref), calculateKnockbackVelocity (ref)
    local v7 = getDirection(p7.Position, p9)

    return calculateKnockbackVelocity(v7, p8, p10)
end

function calculateKnockbackVelocity(p11, p12, p13) -- line: 71
    -- upvalues: Workspace (copy), v1 (copy)
    if p11.Magnitude == 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v8 = if p13 == nil then p13 else p13.vertical

    if v8 == nil then
        v8 = 1
    end

    local v9 = if p13 == nil then p13 else p13.horizontal

    if v9 == nil then
        v9 = 1
    end

    local v11 = (Vector3.new(0, v1.kbUpwardStrength * v8, 0) + p11.Unit * (v1.kbDirectionStrength * v9)) * (p12 / v1.kbStandardMass)
    local kbmultiplier = Workspace:GetAttribute("kbmultiplier")

    if kbmultiplier == nil then
        kbmultiplier = 1
    end

    return v11 * kbmultiplier * 0.9
end

t2.calculateKnockbackVelocity = calculateKnockbackVelocity

local function getHumanoidFromDescendant(p14) -- line: 110
    -- upvalues: getHumanoidFromDescendant (copy)
    local Humanoid = p14:FindFirstChildWhichIsA("Humanoid")

    if Humanoid then
        return Humanoid
    end

    if p14.Parent then
        return getHumanoidFromDescendant(p14.Parent)
    end

    return nil
end

local applyKnockbackPlatformStand

function applyKnockbackDirection(p15, p16, p17, p18) -- line: 121
    -- upvalues: calculateKnockbackVelocity (ref), applyKnockbackPlatformStand (ref)
    local v12 = calculateKnockbackVelocity(p17, p16, p18)

    applyKnockbackPlatformStand(p15)
    p15:ApplyImpulse(v12)

    return v12
end

t2.applyKnockbackDirection = applyKnockbackDirection

function applyKnockbackPlatformStand(p19) -- line: 134
    -- upvalues: t1 (copy), getHumanoidFromDescendant (copy)
    local Humanoid = p19:FindFirstChildWhichIsA("Humanoid")

    if not Humanoid then
        Humanoid = if p19.Parent then getHumanoidFromDescendant(p19.Parent) else nil
    end

    if not Humanoid then
        return
    end

    Humanoid.PlatformStand = true

    local v13 = math.random()

    t1[Humanoid] = v13
    task.spawn(function() -- line: 141
        -- upvalues: Humanoid (ref), v13 (copy), t1 (copy)
        task.wait(0.065)

        if t1[Humanoid] ~= v13 then
            return nil
        end

        t1[Humanoid] = nil

        if Humanoid.Parent then
            Humanoid.PlatformStand = false
        end
    end)
end

t2.applyKnockbackPlatformStand = applyKnockbackPlatformStand

function t2.predictKnockBackVelocity(p20, p21, p22, p23) -- line: 156
    -- upvalues: getDirection (ref), applyKnockbackDirection (ref), applyKnockbackPlatformStand (ref)
    local v14 = getDirection(p20.Position, p22)

    applyKnockbackPlatformStand(p20)

    return applyKnockbackDirection(p20, p21, v14, p23)
end

return {
    KnockbackConstants = v1,
    KnockbackUtil = t2
}
