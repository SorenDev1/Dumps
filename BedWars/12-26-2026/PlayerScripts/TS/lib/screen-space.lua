-- https://lua.expert

local CurrentCamera = Game:GetService("Workspace").CurrentCamera
local t1 = {}

function t1.ViewSizeX() -- line: 7
    -- upvalues: CurrentCamera (copy)
    local X, _ = CurrentCamera.ViewportSize.X, CurrentCamera.ViewportSize.Y

    return X
end

function t1.ViewSizeY() -- line: 23
    -- upvalues: CurrentCamera (copy)
    local _ = CurrentCamera.ViewportSize.X

    return CurrentCamera.ViewportSize.Y
end

function t1.AspectRatio() -- line: 41
    -- upvalues: t1 (copy)
    return t1.ViewSizeX() / t1.ViewSizeY()
end

function t1.WorldToScreen(p1) -- line: 47
    -- upvalues: t1 (copy)
    local v1 = Workspace.CurrentCamera.CoordinateFrame:pointToObjectSpace(p1)
    local v2 = t1.AspectRatio()
    local v4 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v5 = v2 * v4
    local v6 = v1.x / v1.z / -v5
    local v7 = v1.y / v1.z / v4

    return Vector2.new(t1.ViewSizeX() * (0.5 + 0.5 * v6), t1.ViewSizeY() * (0.5 + 0.5 * v7))
end

function t1.ScreenToWorld(p2, p3, p4) -- line: 61
    -- upvalues: t1 (copy)
    local v8 = t1.AspectRatio()
    local v10 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v11 = v8 * v10
    local v12 = p2 / t1.ViewSizeX() * 2 - 1
    local v13 = p3 / t1.ViewSizeY() * 2 - 1

    return (Vector3.new(v12 * -v11 * p4, v13 * v10 * p4, p4))
end

function t1.ScreenWidthToWorldWidth(p5, p6, p7) -- line: 74
    -- upvalues: t1 (copy)
    local v19 = t1.AspectRatio() * math.tan(math.rad(if not p7 or not p7 then Workspace.CurrentCamera.FieldOfView else p7) / 2)

    return -(p5 / t1.ViewSizeX()) * 2 * v19 * p6
end

function t1.ScreenHeightToWorldHeight(p8, p9, p10) -- line: 82
    -- upvalues: t1 (copy)
    local v22 = math.tan(math.rad(if not p10 or not p10 then Workspace.CurrentCamera.FieldOfView else p10) / 2)

    return -(p8 / t1.ViewSizeY()) * 2 * v22 * p9
end

function t1.WorldWidthToScreenWidth(p11, p12) -- line: 91
    -- upvalues: t1 (copy)
    local v25 = t1.AspectRatio() * math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)

    return -(p11 * t1.ViewSizeX()) / (2 * v25 * p12)
end

function t1.WorldHeightToScreenHeight(p13, p14) -- line: 99
    -- upvalues: t1 (copy)
    local v27 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)

    return -(p13 * t1.ViewSizeY()) / (v27 * 2 * p14)
end

function t1.GetDepthForWidth(p15, p16) -- line: 107
    -- upvalues: t1 (copy)
    local v30 = t1.AspectRatio() * math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v31 = t1.ViewSizeX()

    t1.ViewSizeY()

    return -(v31 * p16) / (p15 * 2 * v30)
end

function t1.GetDepthForHeight(p17, p18) -- line: 115
    -- upvalues: t1 (copy)
    local v33 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)

    return -(t1.ViewSizeY() * p18) / (p17 * 2 * v33)
end

function t1.ScreenToWorldByHeightDepth(p19, p20, p21, p22) -- line: 125
    -- upvalues: t1 (copy)
    local v34 = t1.AspectRatio()
    local v36 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v37 = v34 * v36
    local v38 = t1.ViewSizeX()
    local v39 = t1.ViewSizeY()
    local v40 = -(p21 / v39) * 2 * v36 * p22
    local v41 = p19 / v38 * 2 - 1
    local v42 = p20 / v39 * 2 - 1

    return Vector3.new(v41 * -v37 * p22, v42 * v36 * p22, p22), v40
end

function t1.ScreenToWorldByWidthDepth(p23, p24, p25, p26) -- line: 143
    -- upvalues: t1 (copy)
    local v45 = t1.AspectRatio()
    local v47 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v48 = v45 * v47
    local v49 = t1.ViewSizeX()
    local v50 = t1.ViewSizeY()
    local v51 = p25 / v49 * 2 * -v48 * p26
    local v52 = p23 / v49 * 2 - 1
    local v53 = p24 / v50 * 2 - 1

    return Vector3.new(v52 * -v48 * p26, v53 * v47 * p26, p26), v51
end

function t1.ScreenToWorldByHeight(p27, p28, p29, p30) -- line: 161
    -- upvalues: t1 (copy)
    local v56 = t1.AspectRatio()
    local v58 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v59 = v56 * v58
    local v60 = t1.ViewSizeX()
    local v61 = t1.ViewSizeY()
    local v62 = -(v61 * p30) / (p29 * 2 * v58)
    local v63 = p27 / v60 * 2 - 1
    local v64 = p28 / v61 * 2 - 1

    return (Vector3.new(v63 * -v59 * v62, v64 * v58 * v62, v62))
end

function t1.ScreenToWorldByWidth(p31, p32, p33, p34) -- line: 179
    -- upvalues: t1 (copy)
    local v67 = t1.AspectRatio()
    local v69 = math.tan(math.rad(Workspace.CurrentCamera.FieldOfView) / 2)
    local v70 = v67 * v69
    local v71 = t1.ViewSizeX()
    local v72 = t1.ViewSizeY()
    local v73 = -(v71 * p34) / (p33 * 2 * v70)
    local v74 = p31 / v71 * 2 - 1
    local v75 = p32 / v72 * 2 - 1

    return (Vector3.new(v74 * -v70 * v73, v75 * v69 * v73, v73))
end

return t1
