-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local t1 = {}

function t1.setPosition(p1, p2) -- line: 7
    local v1 = CFrame.new(p2) * p1:GetPivot().Rotation

    p1:PivotTo(v1)

    return v1
end

function t1.setPositionAndGlobalRotationRadians(p3, p4, p5) -- line: 15
    local v2 = CFrame.new(p4) * CFrame.fromEulerAnglesYXZ(p5.X, p5.Y, p5.Z)

    p3:PivotTo(v2)

    return v2
end

function t1.setPositionAndGlobalRotationDegrees(p6, p7, p8) -- line: 23
    local v6 = Vector3.new(math.rad(p8.X), math.rad(p8.Y), (math.rad(p8.Z)))
    local v7 = CFrame.new(p7) * CFrame.fromEulerAnglesYXZ(v6.X, v6.Y, v6.Z)

    p6:PivotTo(v7)

    return v7
end

function t1.setGlobalRotationRadians(p9, p10, p11, p12) -- line: 28
    local Pivot = p9:GetPivot()
    local PivotPosition = Pivot.Position
    local v8 = if p10 == nil then Pivot.Rotation.X else p10
    local v9 = if p11 == nil then Pivot.Rotation.Y else p11
    local v10 = if p12 == nil then Pivot.Rotation.Z else p12
    local v11 = CFrame.new(PivotPosition) * CFrame.Angles(v8, v9, v10)

    p9:PivotTo(v11)

    return v11
end

function t1.setGlobalRotationDegrees(p13, p14, p15, p16) -- line: 47
    local Pivot = p13:GetPivot()
    local PivotPosition = Pivot.Position
    local v12 = if p14 == nil then math.deg(Pivot.Rotation.X) else p14
    local v13 = if p15 == nil then math.deg(Pivot.Rotation.Y) else p15
    local v14 = if p16 == nil then math.deg(Pivot.Rotation.Z) else p16
    local v15 = CFrame.new(PivotPosition) * CFrame.Angles(math.rad(v12), math.rad(v13), (math.rad(v14)))

    p13:PivotTo(v15)

    return v15
end

function t1.rotateLocalRadians(p17, p18) -- line: 66
    local v16 = p17:GetPivot() * CFrame.fromEulerAnglesYXZ(p18.X, p18.Y, p18.Z)

    p17:PivotTo(v16)

    return v16
end

function t1.rotateLocalDegrees(p19, p20) -- line: 74
    local v20 = Vector3.new(math.rad(p20.X), math.rad(p20.Y), (math.rad(p20.Z)))
    local v21 = p19:GetPivot() * CFrame.fromEulerAnglesYXZ(v20.X, v20.Y, v20.Z)

    p19:PivotTo(v21)

    return v21
end

function t1.rotateCframeLocalRadians(p21, p22) -- line: 79
    return p21 * CFrame.fromEulerAnglesYXZ(p22.X, p22.Y, p22.Z)
end

function t1.rotateCframeLocalDegrees(p23, p24) -- line: 86
    local v25 = Vector3.new(math.rad(p24.X), math.rad(p24.Y), (math.rad(p24.Z)))

    return p23 * CFrame.fromEulerAnglesYXZ(v25.X, v25.Y, v25.Z)
end

function t1.setCframePositionWithoutChangingRotation(p25, p26) -- line: 91
    return CFrame.new(p26) * p25.Rotation
end

function t1.billboardOnYAxis(p27, _, p29) -- line: 98
    -- upvalues: Workspace (copy)
    local v26 = if p29 == nil then 0 else p29
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local Position = p27:GetPivot().Position
    local Unit = (CurrentCamera.CFrame.Position - Position).Unit
    local v27 = math.atan2(Unit.X, Unit.Z)

    p27:PivotTo(CFrame.new(Position) * CFrame.Angles(0, v27 + math.rad(v26), 0))
end

function t1.billboardToCameraOnlyOnYAxis(p30, p31) -- line: 116
    -- upvalues: Workspace (copy)
    local v28 = if p31 == nil then 0 else p31
    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local Position = p30:GetPivot().Position
    local Unit = (CurrentCamera.CFrame.Position - Position).Unit
    local v29 = math.atan2(Unit.X, Unit.Z)

    p30:PivotTo(CFrame.new(Position) * CFrame.Angles(0, v29 + math.rad(v28), 0))
end

function t1.setXSize(p32, p33) -- line: 134
    local Size = p32.Size

    p32.Size = Vector3.new(p33, Size.Y, Size.Z)
end

function t1.setYSize(p34, p35) -- line: 139
    local Size = p34.Size

    p34.Size = Vector3.new(Size.X, p35, Size.Z)
end

function t1.setZSize(p36, p37) -- line: 144
    local Size = p36.Size

    p36.Size = Vector3.new(Size.X, Size.Y, p37)
end

function t1.multiplyXSize(p38, p39) -- line: 149
    local Size = p38.Size

    p38.Size = Vector3.new(Size.X * p39, Size.Y, Size.Z)
end

function t1.multiplyYSize(p40, p41) -- line: 154
    local Size = p40.Size

    p40.Size = Vector3.new(Size.X, Size.Y * p41, Size.Z)
end

function t1.multiplyZSize(p42, p43) -- line: 159
    local Size = p42.Size

    p42.Size = Vector3.new(Size.X, Size.Y, Size.Z * p43)
end

return {
    CFrameUtil = t1
}
