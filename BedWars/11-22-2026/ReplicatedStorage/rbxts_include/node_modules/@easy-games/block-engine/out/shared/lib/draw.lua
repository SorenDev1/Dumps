-- https://lua.expert

local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local TextService = game:GetService("TextService")
local Terrain = Workspace.Terrain
local v1 = Color3.new(1, 0, 0)
local t1 = {
    _defaultColor = v1
}

function t1.setColor(p1) -- line: 17
    -- upvalues: t1 (copy)
    t1._defaultColor = p1
end

function t1.resetColor() -- line: 21
    -- upvalues: v1 (copy), t1 (copy)
    t1._defaultColor = v1
end

function t1.setRandomColor() -- line: 26
    -- upvalues: t1 (copy)
    t1.setColor(Color3.fromHSV(math.random(), 0.5 + 0.5 * math.random(), 1))
end

function t1.ray(p2, p3, p4, p5, p6) -- line: 36
    -- upvalues: t1 (copy)
    assert(typeof(p2) == "Ray", "Bad typeof(ray) for Ray")
    p3 = p3 or t1._defaultColor
    p4 = p4 or t1.getDefaultParent()
    p5 = p5 or 0.2
    p6 = p6 or 0.2

    local v7 = p2.Origin + p2.Direction / 2
    local Part = Instance.new("Part")

    Part.Material = Enum.Material.ForceField
    Part.Anchored = true
    Part.Archivable = false
    Part.CanCollide = false
    Part.CastShadow = false
    Part.CFrame = CFrame.new(v7, p2.Origin + p2.Direction) * CFrame.Angles(1.5707963267948966, 0, 0)
    Part.Color = p3
    Part.Name = "DebugRay"
    Part.Shape = Enum.PartType.Cylinder
    Part.Size = Vector3.new(p6, p2.Direction.Magnitude, p6)
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.Transparency = 0.5

    local Part2 = Instance.new("Part")

    Part2.Name = "RotatedPart"
    Part2.Anchored = true
    Part2.Archivable = false
    Part2.CanCollide = false
    Part2.CastShadow = false
    Part2.CFrame = CFrame.new(p2.Origin, p2.Origin + p2.Direction)
    Part2.Transparency = 1
    Part2.Size = Vector3.new(1, 1, 1)
    Part2.Parent = Part

    local LineHandleAdornment = Instance.new("LineHandleAdornment")

    LineHandleAdornment.Name = "DrawRayLineHandleAdornment"
    LineHandleAdornment.Length = p2.Direction.Magnitude
    LineHandleAdornment.Thickness = 5 * p6
    LineHandleAdornment.ZIndex = 3
    LineHandleAdornment.Color3 = p3
    LineHandleAdornment.AlwaysOnTop = true
    LineHandleAdornment.Transparency = 0
    LineHandleAdornment.Adornee = Part2
    LineHandleAdornment.Parent = Part2

    local SpecialMesh = Instance.new("SpecialMesh")

    SpecialMesh.Name = "DrawRayMesh"
    SpecialMesh.Scale = Vector3.new(0, 1, 0) + Vector3.new(p5, 0, p5) / p6
    SpecialMesh.Parent = Part
    Part.Parent = p4

    return Part
end

function t1.updateRay(p7, p8, p9) -- line: 92
    p9 = p9 or p7.Color

    local x = p7.Size.x
    local v9 = p8.Origin + p8.Direction / 2

    p7.CFrame = CFrame.new(v9, p8.Origin + p8.Direction) * CFrame.Angles(1.5707963267948966, 0, 0)
    p7.Size = Vector3.new(x, p8.Direction.Magnitude, x)
    p7.Color = p9

    local RotatedPart = p7:FindFirstChild("RotatedPart")

    if RotatedPart then
        RotatedPart.CFrame = CFrame.new(p8.Origin, p8.Origin + p8.Direction)
        RotatedPart = RotatedPart:FindFirstChild("DrawRayLineHandleAdornment")
    end

    if not RotatedPart then
        return
    end

    RotatedPart.Length = p8.Direction.Magnitude
    RotatedPart.Thickness = 5 * x
    RotatedPart.Color3 = p9
end

function t1.text(p10, p11, p12) -- line: 115
    -- upvalues: Terrain (copy), t1 (copy)
    if typeof(p10) == "Vector3" then
        local Attachment = Instance.new("Attachment")

        Attachment.WorldPosition = p10
        Attachment.Parent = Terrain
        Attachment.Name = "DebugTextAttachment"
        t1._textOnAdornee(Attachment, p11, p12)

        return Attachment
    end

    if typeof(p10) == "Instance" then
        return t1._textOnAdornee(p10, p11, p12)
    end

    error("Bad adornee")
end

function t1._textOnAdornee(p13, p14, p15) -- line: 132
    -- upvalues: TextService (copy), t1 (copy)
    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Name = "DebugBillboardGui"
    BillboardGui.SizeOffset = Vector2.new(0, 0.5)
    BillboardGui.ExtentsOffset = Vector3.new(0, 1, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.Adornee = p13
    BillboardGui.StudsOffset = Vector3.new(0, 0, 0.01)

    local Frame = Instance.new("Frame")

    Frame.Name = "Background"
    Frame.Size = UDim2.new(1, 0, 1, 0)
    Frame.Position = UDim2.new(0.5, 0, 1, 0)
    Frame.AnchorPoint = Vector2.new(0.5, 1)
    Frame.BackgroundTransparency = 0.3
    Frame.BorderSizePixel = 0
    Frame.BackgroundColor3 = p15 or t1._defaultColor
    Frame.Parent = BillboardGui

    local TextLabel = Instance.new("TextLabel")

    TextLabel.Text = tostring(p14)
    TextLabel.TextScaled = true
    TextLabel.TextSize = 32
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.TextColor3 = Color3.new(1, 1, 1)
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Parent = Frame

    if tonumber(p14) then
        TextLabel.Font = Enum.Font.Code
    else
        TextLabel.Font = Enum.Font.GothamSemibold
    end

    local TextSize = TextService:GetTextSize(TextLabel.Text, TextLabel.TextSize, TextLabel.Font, Vector2.new(1024, 1E+06))
    local v10 = TextSize.y / TextLabel.TextSize
    local v11 = TextLabel.TextSize * 0.5
    local v12 = TextSize.y + 2 * v11
    local v13 = TextSize.x + 2 * v11
    local v14 = v13 / v12
    local UIAspectRatioConstraint = Instance.new("UIAspectRatioConstraint")

    UIAspectRatioConstraint.AspectRatio = v14
    UIAspectRatioConstraint.Parent = Frame

    local UIPadding = Instance.new("UIPadding")

    UIPadding.PaddingBottom = UDim.new(v11 / v12, 0)
    UIPadding.PaddingTop = UDim.new(v11 / v12, 0)
    UIPadding.PaddingLeft = UDim.new(v11 / v13, 0)
    UIPadding.PaddingRight = UDim.new(v11 / v13, 0)
    UIPadding.Parent = Frame

    local UICorner = Instance.new("UICorner")

    UICorner.CornerRadius = UDim.new(v11 / v12 / 2, 0)
    UICorner.Parent = Frame

    local v15 = v10 * 2 * 2 * 0.5

    BillboardGui.Size = UDim2.new(v15 * v14, 0, v15, 0)
    BillboardGui.Parent = p13

    return BillboardGui
end

function t1.sphere(p16, p17, p18, p19) -- line: 206
    -- upvalues: t1 (copy)
    return t1.point(p16, p18, p19, p17 * 2)
end

function t1.point(p20, p21, p22, p23) -- line: 215
    -- upvalues: t1 (copy)
    local v16 = if typeof(p20) == "CFrame" then p20.p else p20

    assert(typeof(v16) == "Vector3", "Bad vector3")
    p21 = p21 or t1._defaultColor
    p22 = p22 or t1.getDefaultParent()
    p23 = p23 or 1

    local Part = Instance.new("Part")

    Part.Material = Enum.Material.ForceField
    Part.Anchored = true
    Part.Archivable = false
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.CanCollide = false
    Part.CastShadow = false
    Part.CFrame = CFrame.new(v16)
    Part.Color = p21
    Part.Name = "DebugPoint"
    Part.Shape = Enum.PartType.Ball
    Part.Size = Vector3.new(p23, p23, p23)
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.Transparency = 0.5

    local SphereHandleAdornment = Instance.new("SphereHandleAdornment")

    SphereHandleAdornment.Archivable = false
    SphereHandleAdornment.Radius = p23 / 4
    SphereHandleAdornment.Color3 = p21
    SphereHandleAdornment.AlwaysOnTop = true
    SphereHandleAdornment.Adornee = Part
    SphereHandleAdornment.ZIndex = 2
    SphereHandleAdornment.Parent = Part
    Part.Parent = p22

    return Part
end

function t1.labelledPoint(p24, p25, p26, p27) -- line: 255
    -- upvalues: t1 (copy)
    local v21 = if typeof(p24) == "CFrame" then p24.p else p24
    local v22 = t1.point(v21, p26, p27)

    t1.text(v22, p25, p26)

    return v22
end

function t1.cframe(p28) -- line: 267
    -- upvalues: t1 (copy)
    local Model = Instance.new("Model")

    Model.Name = "DebugCFrame"

    local Position = p28.Position

    t1.point(Position, nil, Model, 0.1)
    t1.ray(Ray.new(Position, p28.XVector), Color3.new(0.75, 0.25, 0.25), Model, 0.1).Name = "XVector"
    t1.ray(Ray.new(Position, p28.YVector), Color3.new(0.25, 0.75, 0.25), Model, 0.1).Name = "YVector"
    t1.ray(Ray.new(Position, p28.ZVector), Color3.new(0.25, 0.25, 0.75), Model, 0.1).Name = "ZVector"
    Model.Parent = t1.getDefaultParent()

    return Model
end

function t1.box(p29, p30, p31) -- line: 297
    -- upvalues: t1 (copy)
    assert(typeof(p30) == "Vector3", "Bad size")
    p31 = p31 or t1._defaultColor

    local v25 = typeof(p29) == "Vector3" and CFrame.new(p29) or p29
    local Part = Instance.new("Part")

    Part.Color = p31
    Part.Material = Enum.Material.ForceField
    Part.Name = "DebugPart"
    Part.Anchored = true
    Part.CanCollide = false
    Part.CastShadow = false
    Part.Archivable = false
    Part.BottomSurface = Enum.SurfaceType.Smooth
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.Transparency = 0.75
    Part.Size = p30
    Part.CFrame = v25

    local BoxHandleAdornment = Instance.new("BoxHandleAdornment")

    BoxHandleAdornment.Adornee = Part
    BoxHandleAdornment.Size = p30
    BoxHandleAdornment.Color3 = p31
    BoxHandleAdornment.AlwaysOnTop = true
    BoxHandleAdornment.Transparency = 0.75
    BoxHandleAdornment.ZIndex = 1
    BoxHandleAdornment.Parent = Part
    Part.Parent = t1.getDefaultParent()

    return Part
end

function t1.region3(p32, p33) -- line: 331
    -- upvalues: t1 (copy)
    return t1.box(p32.CFrame, p32.Size, p33)
end

function t1.terrainCell(p34, p35) -- line: 335
    -- upvalues: Terrain (copy), t1 (copy)
    local v26 = Terrain:WorldToCell(p34)
    local v27 = Terrain:CellCenterToWorld(v26.x, v26.y, v26.z)
    local v28 = t1.box(CFrame.new(v27), Vector3.new(4, 4, 4), p35)

    v28.Name = "DebugTerrainCell"

    return v28
end

function t1.vector(p36, p37, p38, p39, p40) -- line: 347
    -- upvalues: t1 (copy)
    return t1.ray(Ray.new(p36, p37), p38, p39, p40)
end

function t1.getDefaultParent() -- line: 351
    -- upvalues: Workspace (copy), RunService (copy)
    return RunService:IsRunning() and RunService:IsServer() and Workspace or Workspace.CurrentCamera
end

return t1
