-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, RunService, Workspace = services.CollectionService, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local LasersWinterMinigame = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "minigame", "lasers").LasersWinterMinigame
local v1 = Color3.fromRGB(0, 255, 220)
local v2 = Color3.fromRGB(200, 255, 248)
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 18
        return "LasersMinigameController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 24
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 28
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "LasersMinigameController"
    p1.lasers = {}
end

function self.KnitStart(p2) -- line: 33
    -- upvalues: CollectionService (copy), Workspace (copy), KnitController (copy), LasersWinterMinigame (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal(LasersWinterMinigame.LASER_TAG):Connect(function(p3) -- line: 36
        -- upvalues: p2 (copy)
        return p2:addLaser(p3)
    end)
    CollectionService:GetInstanceRemovedSignal(LasersWinterMinigame.LASER_TAG):Connect(function(p4) -- line: 39
        -- upvalues: p2 (copy)
        return p2:removeLaser(p4)
    end)

    for v5, v6 in (CollectionService:GetTagged(LasersWinterMinigame.LASER_TAG)) do
        local _ = v5 - 1

        p2:addLaser(v6)
    end

    Workspace:GetAttributeChangedSignal(LasersWinterMinigame.RUNNING_ATTRIBUTE):Connect(function() -- line: 50
        -- upvalues: p2 (copy)
        return p2:updateRound()
    end)
    p2:updateRound()
end

function self.updateRound(p5) -- line: 55
    -- upvalues: RunService (copy), Workspace (copy), LasersWinterMinigame (copy)
    local v7 = Workspace:GetAttribute(LasersWinterMinigame.RUNNING_ATTRIBUTE) == true

    if not v7 or p5.renderConnection then
        if not v7 and p5.renderConnection then
            p5.renderConnection:Disconnect()
            p5.renderConnection = nil
        end
    else
        p5.renderConnection = RunService.RenderStepped:Connect(function() -- line: 58
            -- upvalues: p5 (copy)
            return p5:render()
        end)
    end
end

function self.render(p6) -- line: 66
    -- upvalues: Workspace (copy), LasersWinterMinigame (copy)
    local ServerTimeNow = Workspace:GetServerTimeNow()
    local t4 = {}
    local t5 = {}
    local lasers = p6.lasers

    local function v8(p7) -- line: 71
        -- upvalues: p6 (copy), ServerTimeNow (copy), t4 (copy), t5 (copy), LasersWinterMinigame (copy)
        local v9 = LasersWinterMinigame.getTravel(p7.startTime, p7.speed, ServerTimeNow)
        local warning = p7.warning

        if v9 < -p7.halfLength then
            warning.Transparency = (math.sin(ServerTimeNow * 14) / 2 + 0.5) * 0.5 + 0.2
        else
            warning.Transparency = 1
        end

        p7.glow.Transparency = math.sin(ServerTimeNow * 20) * 0.15 + 0.55

        local v12 = p6:getLaserCFrame(p7.origin, p7.direction, p7.cross, v9)

        for v13, v14 in p7.movingParts do
            local v15 = v13 - 1

            table.insert(t4, v14)
            table.insert(t5, v12 * p7.offsets[v15 + 1])
        end
    end

    for v17, v18 in lasers do
        v8(v18, v17, lasers)
    end

    Workspace:BulkMoveTo(t4, t5, Enum.BulkMoveMode.FireCFrameChanged)
end

function self.addLaser(p8, p9) -- line: 95
    -- upvalues: Workspace (copy), LasersWinterMinigame (copy), v1 (copy), v2 (copy)
    local Origin = p9:GetAttribute("Origin")
    local Direction = p9:GetAttribute("Direction")
    local Cross = p9:GetAttribute("Cross")
    local Speed = p9:GetAttribute("Speed")
    local StartTime = p9:GetAttribute("StartTime")
    local HalfLength = p9:GetAttribute("HalfLength")

    if not Origin
        or not Direction
        or not Cross
        or Speed == nil
        or StartTime == nil
        or HalfLength == 0
        or HalfLength ~= HalfLength
        or not HalfLength then
        return nil
    end

    local Model = Instance.new("Model")

    Model.Name = "Laser"

    local v19 = HalfLength * 2
    local t6 = {}
    local t7 = {}
    local v20 = CFrame.new(0, LasersWinterMinigame.LASER_HEIGHT, 0)
    local v21 = p8:createPart(Vector3.new(v19, LasersWinterMinigame.LASER_THICKNESS, LasersWinterMinigame.LASER_THICKNESS), v2, 0)

    v21.Shape = Enum.PartType.Cylinder
    v21.Parent = Model
    table.insert(t6, v21)
    table.insert(t7, v20)

    local v22 = p8:createPart(Vector3.new(v19, 1.5, 1.5), v1, 0.6)

    v22.Shape = Enum.PartType.Cylinder
    v22.Parent = Model
    table.insert(t6, v22)
    table.insert(t7, v20)

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.Texture = "rbxasset://textures/particles/sparkles_main.dds"
    ParticleEmitter.Color = ColorSequence.new(v1)
    ParticleEmitter.LightEmission = 1
    ParticleEmitter.Shape = Enum.ParticleEmitterShape.Box
    ParticleEmitter.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
    ParticleEmitter.Rate = v19 * 1.5
    ParticleEmitter.Lifetime = NumberRange.new(0.2, 0.45)
    ParticleEmitter.Speed = NumberRange.new(1, 3)
    ParticleEmitter.SpreadAngle = Vector2.new(180, 180)
    ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 0)
    })
    ParticleEmitter.Parent = v22

    local v23 = p8:createPart(Vector3.new(v19, 0.1, 1.2), v1, 0.7)
    local v24 = CFrame.new(0, 0.06, 0)

    v23.Parent = Model
    table.insert(t6, v23)
    table.insert(t7, v24)

    local v26 = p8:createPart(Vector3.new(v19 * 0.4, 0.12, 2), v1, 0.3)

    v26.CFrame = p8:getLaserCFrame(Origin, Direction, Cross, -HalfLength + 1) * CFrame.new(0, 0.06, 0)
    v26.Parent = Model

    local v27 = p8:getLaserCFrame(Origin, Direction, Cross, LasersWinterMinigame.TRAVEL_START)

    for v28, v29 in t6 do
        v29.CFrame = v27 * t7[v28 - 1 + 1]

        local _ = v29.CFrame
    end

    Model.Parent = Workspace
    p8.lasers[p9] = {
        model = Model,
        origin = Origin,
        direction = Direction,
        cross = Cross,
        speed = Speed,
        startTime = StartTime,
        halfLength = HalfLength,
        movingParts = t6,
        offsets = t7,
        glow = v22,
        warning = v26
    }
end

function self.createPart(_, p11, p12, p13) -- line: 174
    local Part = Instance.new("Part")

    Part.Anchored = true
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CanTouch = false
    Part.CastShadow = false
    Part.Size = p11
    Part.Color = p12
    Part.Material = Enum.Material.Neon
    Part.Transparency = p13
    Part.TopSurface = Enum.SurfaceType.Smooth
    Part.BottomSurface = Enum.SurfaceType.Smooth

    return Part
end

function self.removeLaser(p14, p15) -- line: 189
    local v30 = p14.lasers[p15]

    if v30 ~= nil then
        v30.model:Destroy()
    end

    p14.lasers[p15] = nil
end

function self.getLaserCFrame(_, p17, p18, p19, p20) -- line: 200
    local v31 = p18:Cross(p19).Unit * -1

    return CFrame.fromMatrix(p17 + p18 * p20, p19, v31)
end

KnitClient.CreateController(self.new())

return nil
