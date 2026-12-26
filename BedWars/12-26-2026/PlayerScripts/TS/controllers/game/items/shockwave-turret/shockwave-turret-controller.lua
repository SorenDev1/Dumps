-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, TweenService, Workspace = services.Debris, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local v1 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 3),
    NumberSequenceKeypoint.new(0.06666666666666667, 24),
    NumberSequenceKeypoint.new(0.16666666666666669, 40),
    NumberSequenceKeypoint.new(1, 40)
})
local v2 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 2),
    NumberSequenceKeypoint.new(0.2, 9),
    NumberSequenceKeypoint.new(0.5, 28),
    NumberSequenceKeypoint.new(1, 39)
})
local v3 = ColorSequence.new(Color3.fromRGB(234, 255, 241), Color3.fromRGB(21, 255, 132))
local v4 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.05),
    NumberSequenceKeypoint.new(0.5, 0.18),
    NumberSequenceKeypoint.new(1, 1)
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "ShockwaveTurretController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ShockwaveTurretController"
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitController (copy), default2 (copy)
    KnitController.KnitStart(p2)
    default2.Client:Get("shockWaveRelease"):Connect(function(p3) -- line: 39
        -- upvalues: p2 (copy)
        p2:playEffect(p3.turret)
        p2:clear(p3.turret)
        p2:chargeUp(p3.turret)
    end)
end

function self.playEffect(_, p5) -- line: 45
    -- upvalues: make (copy), Debris (copy), TweenService (copy), Workspace (copy), images (copy), v1 (copy), v2 (copy), v3 (copy), v4 (copy)
    local ShockWave = p5:FindFirstChild("ShockWave")

    if not (if ShockWave == nil then ShockWave else ShockWave:IsA("BasePart")) then
        return nil
    end

    local CurrentCamera = Workspace.CurrentCamera
    local v7 = if CurrentCamera then (CurrentCamera.CFrame.Position - ShockWave.Position).Magnitude else 0

    if v7 > 240 then
        return nil
    end

    for _, descendant in ShockWave:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local v8 = descendant.Name == "GroundShockwaveMain"

            descendant.Lifetime = NumberRange.new(0.6)

            if v8 then
                descendant.Size = v1
                descendant.Color = v3
                descendant.Transparency = v4
            else
                descendant.Size = v2
                descendant.Color = ColorSequence.new(Color3.fromRGB(31, 255, 113))
                descendant.Transparency = NumberSequence.new(0.45, 1)
            end

            descendant.LightEmission = 0.85
            descendant.LightInfluence = 0
            descendant:Emit(1)
        end
    end

    if v7 > 120 then
        return nil
    end

    local v9 = make("PointLight", {
        Brightness = 5,
        Range = 15,
        Shadows = false,
        Color = Color3.fromRGB(103, 255, 168),
        Parent = ShockWave
    })

    TweenService:Create(v9, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play()
    Debris:AddItem(v9, 0.3)

    local v10 = make("ParticleEmitter", {
        Enabled = false,
        Drag = 3,
        Acceleration = Vector3.new(0, -42, 0),
        LightEmission = 1,
        LightInfluence = 0,
        Texture = images.effects.particles.spark_particle_texture,
        Orientation = Enum.ParticleOrientation.VelocityParallel,
        SpreadAngle = Vector2.new(180, 180),
        Speed = NumberRange.new(30, 62),
        Lifetime = NumberRange.new(0.25, 0.5),
        Size = NumberSequence.new(1.2, 0),
        Color = v3,
        Transparency = v4,
        Parent = ShockWave
    })

    v10:Emit(32)
    Debris:AddItem(v10, 0.6)
end

self.chargeUp = RuntimeLib.async(function(_, p7) -- line: 114
    -- upvalues: default (copy), ItemType (copy)
    if p7.Name ~= ItemType.SHOCK_WAVE_TURRET then
        return
    end

    local v12 = p7:WaitForChild("Circle", 3)

    if v12 ~= nil then
        local n1 = 0
        local v13 = false

        while true do
            if v13 then
                n1 += 1
            else
                v13 = true
            end

            if n1 < 5 then
                task.wait(0.9)

                if not v12.Parent then
                    break
                end

                local v14 = "Circle" .. tostring(n1)
                local v15 = v12:WaitForChild(v14, 3)

                if v15 then
                    v15.Color = Color3.fromRGB(0, 255, 0)
                else
                    default.Warn("ShockwaveTurretController: \"" .. v14 .. "\" did not appear under " .. v12:GetFullName())
                end

                continue
            end

            return
        end
    end

    return nil
end)

function self.clear(_, p9) -- line: 147
    -- upvalues: ItemType (copy)
    if p9.Name ~= ItemType.SHOCK_WAVE_TURRET then
        return
    end

    local v16 = p9:WaitForChild("Circle", 3)

    if v16 ~= nil then
        v16 = v16:GetChildren()
    end

    if v16 == nil then
        return nil
    end

    for _, v17 in v16 do
        v17.Color = Color3.fromRGB(77, 77, 77)
    end
end

KnitClient.CreateController(self.new())

return nil
