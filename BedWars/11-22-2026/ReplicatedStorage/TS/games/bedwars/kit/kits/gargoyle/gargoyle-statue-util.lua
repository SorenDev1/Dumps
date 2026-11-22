-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Workspace = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local GargoyleBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gargoyle-balance").GargoyleBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local t1 = {}

function t1.getBlockFacing(p1) -- line: 11
    local LookVector = p1.CFrame.LookVector
    local v1 = Vector3.new(LookVector.X, 0, LookVector.Z)

    if v1.Magnitude < 0.01 then
        return (Vector3.new(0, 0, -1))
    end

    return v1.Unit
end

function t1.getFeetPosition(p2) -- line: 18
    -- upvalues: BLOCK_SIZE (copy)
    return p2.Position - Vector3.new(0, BLOCK_SIZE / 2, 0)
end

local function placeOnFeet(p3, p4, p5) -- line: 25
    local v3 = Vector3.new(p5.X, 0, p5.Z)

    if v3.Magnitude < 0.01 then
        v3 = Vector3.new(0, 0, -1)
    end

    local BoundingBox, BoundingBox2 = p3:GetBoundingBox()
    local v4 = p3:GetPivot().Position.Y - BoundingBox.Position.Y
    local v6 = p4 + Vector3.new(0, BoundingBox2.Y / 2 + v4, 0)

    p3:PivotTo(CFrame.lookAt(v6, v6 + v3))
end

t1.placeOnFeet = placeOnFeet

function t1.placeOnStatueBlock(p6, p7) -- line: 42
    -- upvalues: BLOCK_SIZE (copy), placeOnFeet (copy)
    local v8 = p7.Position - Vector3.new(0, BLOCK_SIZE / 2, 0)
    local LookVector = p7.CFrame.LookVector
    local v9 = Vector3.new(LookVector.X, 0, LookVector.Z)

    placeOnFeet(p6, v8, if v9.Magnitude < 0.01 then Vector3.new(0, 0, -1) else v9.Unit)
end

function t1.getFallDistance(p8) -- line: 47
    -- upvalues: Workspace (copy), GargoyleBalance (copy)
    if p8 <= 0 then
        return 0
    end

    local v11 = Workspace.Gravity * GargoyleBalance.STATUE_FALL_GRAVITY_MULTIPLIER
    local STATUE_FALL_MAX_SPEED = GargoyleBalance.STATUE_FALL_MAX_SPEED
    local v12 = STATUE_FALL_MAX_SPEED / v11

    if p8 <= v12 then
        return 0.5 * v11 * p8 * p8
    end

    return 0.5 * STATUE_FALL_MAX_SPEED * v12 + STATUE_FALL_MAX_SPEED * (p8 - v12)
end

function t1.getFallDuration(p9) -- line: 61
    -- upvalues: Workspace (copy), GargoyleBalance (copy)
    if p9 <= 0 then
        return 0
    end

    local v13 = Workspace.Gravity * GargoyleBalance.STATUE_FALL_GRAVITY_MULTIPLIER
    local STATUE_FALL_MAX_SPEED = GargoyleBalance.STATUE_FALL_MAX_SPEED
    local v14 = STATUE_FALL_MAX_SPEED / v13
    local v15 = 0.5 * STATUE_FALL_MAX_SPEED * v14

    if not (p9 <= v15) then
        return v14 + (p9 - v15) / STATUE_FALL_MAX_SPEED
    end

    return (math.sqrt(2 * p9 / v13))
end

function t1.getFallOffset(p10, p11) -- line: 81
    -- upvalues: Workspace (copy), GargoyleBalance (copy)
    local Y = p10.Y

    if Y <= 0 then
        return (Vector3.new(0, 0, 0))
    end

    local v17

    if p11 <= 0 then
        v17 = 0
    else
        local v18 = Workspace.Gravity * GargoyleBalance.STATUE_FALL_GRAVITY_MULTIPLIER
        local STATUE_FALL_MAX_SPEED = GargoyleBalance.STATUE_FALL_MAX_SPEED
        local v19 = STATUE_FALL_MAX_SPEED / v18

        v17 = if p11 <= v19 then 0.5 * v18 * p11 * p11 else 0.5 * STATUE_FALL_MAX_SPEED * v19 + STATUE_FALL_MAX_SPEED * (p11 - v19)
    end

    local v20 = Y - math.min(v17, Y)
    local v21 = Vector3.new(p10.X, 0, p10.Z)
    local v22 = v20 / Y
    local v23 = Vector3.new(0, v20, 0)

    return v21 * v22 + v23
end

return {
    GargoyleStatueUtil = t1
}
