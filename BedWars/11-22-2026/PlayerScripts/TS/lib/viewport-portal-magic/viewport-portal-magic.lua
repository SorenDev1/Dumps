-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local DeviceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").DeviceUtil
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, StarterGui, Workspace = services.Lighting, services.Players, services.StarterGui, services.Workspace
local t1 = {}

local function createViewportSetup(p1, p2) -- line: 13
    -- upvalues: make (copy), Lighting (copy), Workspace (copy)
    local v1 = make("Camera", {
        FieldOfView = Workspace.CurrentCamera.FieldOfView,
        CFrame = Workspace.CurrentCamera.CFrame
    })
    local v2 = make("ViewportFrame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        AnchorPoint = Vector2.new(0, 0),
        Position = UDim2.fromScale(0, 0),
        LightColor = Color3.fromRGB(255, 255, 255),
        LightDirection = Lighting:GetSunDirection(),
        CurrentCamera = v1
    })
    local v3 = make("WorldModel", {
        Parent = v2
    })

    v1.Parent = v2

    if not p2 then
        return {
            undefined = nil,
            viewportFrame = v2,
            worldModel = v3,
            camera = v1
        }
    end

    p2.Archivable = true

    local clone = p2:Clone()

    clone:PivotTo(p1)
    clone.Parent = v3

    return {
        viewportFrame = v2,
        clone = clone,
        worldModel = v3,
        camera = v1
    }
end

t1.createViewportSetup = createViewportSetup

local function getSurfaceInfo(p3) -- line: 52
    local Adornee = p3.Adornee

    if Adornee == nil then
        return nil
    end

    local v4 = Vector3.FromNormalId(p3.Face) * -1
    local v5 = if math.abs(v4.Y) == 1 then Vector3.new(v4.Y, 0, 0) else Vector3.new(0, 1, 0)
    local v6 = CFrame.fromAxisAngle(v5, 1.5707963267948966) * v4
    local Unit = v4:Cross(v6).Unit
    local _CFrame = Adornee.CFrame
    local _CFrame2 = CFrame
    local v7 = v4 * -1
    local v8 = Adornee.Size / 2

    return {
        cf = _CFrame * _CFrame2.fromMatrix(v7 * v8, v6, Unit, v4),
        size = Vector2.new((Adornee.Size * v6).Magnitude, (Adornee.Size * Unit).Magnitude)
    }
end

t1.getSurfaceInfo = getSurfaceInfo

function t1.createFaces(p4, p5, p6) -- line: 74
    -- upvalues: DeviceUtil (copy), make (copy), Players (copy), StarterGui (copy), createViewportSetup (copy)
    local v9 = if p6 == nil then Enum.NormalId:GetEnumItems() else p6
    local t2 = {}

    for _, v10 in v9 do
        local v11 = if p5 == nil then p5 else p5:GetPivot()

        if v11 == nil then
            v11 = p4:GetPivot()
        end

        local v12 = createViewportSetup(v11, p5)

        t2[v10] = {
            surfaceGui = make("SurfaceGui", {
                ResetOnSpawn = false,
                LightInfluence = 1,
                ClipsDescendants = true,
                Adornee = p4,
                Face = v10,
                SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
                CanvasSize = Vector2.new(800, 800),
                Children = { v12.viewportFrame },
                Parent = if DeviceUtil.isHoarceKat() then StarterGui else Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
            }),
            slice = v12
        }
    end

    return t2
end

function t1.update(p7, p8) -- line: 108
    -- upvalues: Workspace (copy), getSurfaceInfo (copy)
    local _CFrame = Workspace.CurrentCamera.CFrame
    local v13 = getSurfaceInfo(p7)

    if v13 == nil or v13.cf:PointToObjectSpace(_CFrame.Position).Z > 0 then
        return nil
    end

    local v14 = v13.cf.YVector:Cross(_CFrame.ZVector)
    local v15 = if v14:Dot(v14) > 0 then v14.Unit else _CFrame.XVector
    local v16 = CFrame.fromMatrix(_CFrame.Position, v15, v13.cf.YVector)
    local v18 = v13.cf * Vector3.new(0, v13.size.Y / 2, 0)
    local v20 = v13.cf * Vector3.new(0, -v13.size.Y / 2, 0)
    local v21 = v16:PointToObjectSpace(v18)
    local v22 = v16:PointToObjectSpace(v20)
    local Unit = (v21 * Vector3.new(0, 1, 1)).Unit
    local Unit2 = (v22 * Vector3.new(0, 1, 1)).Unit
    local v25 = math.sign(Unit.Y) * math.acos(-Unit.Z)
    local v28 = math.sign(Unit2.Y) * math.acos(-Unit2.Z)
    local v31 = math.tan((math.rad(Workspace.CurrentCamera.FieldOfView / 2))) * 2
    local v32 = (math.tan(v25) - math.tan(v28)) / v31
    local v33 = v13.cf:VectorToObjectSpace(v13.cf.Position - _CFrame.Position)
    local Unit3 = (v33 * Vector3.new(1, 0, 1)).Unit
    local v34 = v33 * Vector3.new(0, 1, 1)
    local v35 = -Unit3.Z
    local v36 = (v13.cf:VectorToObjectSpace(_CFrame.LookVector) * Vector3.new(1, 0, 1)).Unit:Dot(Unit3) / v35
    local v38 = math.sqrt(1 - v35 * v35) / v35
    local v39 = v13.size.X / v13.size.Y
    local v41 = math.sign(v33.X * v33.Z) * v38
    local v42 = v34.Y / v34.Z * v39
    local v44 = math.abs(v36 * v32 * v39)
    local cf3 = v13.cf
    local cfPosition = v13.cf.Position
    local v45 = CFrame.fromEulerAnglesXYZ(0, 3.141592653589793, 0)
    local v46 = CFrame.new(0, 0, 0, 1, 0, 0, 0, v39, 0, v41, v42, v44)
    local t5 = {}

    for v47, v48 in { ((cf3 - cfPosition) * v45 * v46):GetComponents() } do
        t5[v47] = v48
    end

    local n1 = 0

    for _, v49 in t5 do
        n1 = math.max(n1, (math.abs(v49)))
    end

    for v51, v52 in ipairs(t5) do
        t5[v51 - 1 + 1] = v52 / n1
    end

    local v53 = CFrame.new(unpack(t5)) + _CFrame.Position

    p8.camera.FieldOfView = Workspace.CurrentCamera.FieldOfView
    p8.camera.CFrame = v53
end

return t1
