-- https://lua.expert

local v1 = Color3.new(1, 1, 1)
local v2 = NumberSequence.new(10)
local v3 = NumberRange.new(0.8)
local t1 = {}
local t2 = {}
local t3 = {}
local v5 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 5.33, 2.75),
    NumberSequenceKeypoint.new(1, 5.33, 2.75)
})
local v6 = NumberRange.new(0.8)
local v7 = NumberRange.new(0, 360)
local v8 = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0),
    NumberSequenceKeypoint.new(0.4, 3),
    NumberSequenceKeypoint.new(1, 0)
})
local v9 = NumberRange.new(0.1, 0.15)
local v10 = NumberRange.new(0, 360)
local v11 = Vector2.new(10, 10)
local t4 = {
    (Vector3.new(0.14142136, 0, 0.14142136)),
    (Vector3.new(-0.14142136, 0, 0.14142136)),
    (Vector3.new(-0.14142136, 0, -0.14142136)),
    (Vector3.new(0.14142136, 0, -0.14142136)),
    (Vector3.new(0.4, 0, 0)),
    (Vector3.new(0.28284273, 0, 0.28284273)),
    (Vector3.new(2.4492937E-17, 0, 0.4)),
    (Vector3.new(-0.28284273, 0, 0.28284273)),
    (Vector3.new(-0.4, 0, 4.8985874E-17)),
    (Vector3.new(-0.28284273, 0, -0.28284273)),
    (Vector3.new(-7.3478805E-17, 0, -0.4)),
    (Vector3.new(0.28284273, 0, -0.28284273)),
    (Vector3.new(0.6, 0, 0)),
    (Vector3.new(0.4854102, 0, 0.35267115)),
    (Vector3.new(0.1854102, 0, 0.57063395)),
    (Vector3.new(-0.1854102, 0, 0.57063395)),
    (Vector3.new(-0.4854102, 0, 0.35267115)),
    (Vector3.new(-0.6, 0, 7.347881E-17)),
    (Vector3.new(-0.4854102, 0, -0.35267115)),
    (Vector3.new(-0.1854102, 0, -0.57063395)),
    (Vector3.new(0.1854102, 0, -0.57063395)),
    (Vector3.new(0.4854102, 0, -0.35267115)),
    (Vector3.new(0.77274066, 0, 0.20705524)),
    (Vector3.new(0.56568545, 0, 0.56568545)),
    (Vector3.new(0.20705524, 0, 0.77274066)),
    (Vector3.new(-0.20705524, 0, 0.77274066)),
    (Vector3.new(-0.56568545, 0, 0.56568545)),
    (Vector3.new(-0.77274066, 0, 0.20705524)),
    (Vector3.new(-0.77274066, 0, -0.20705524)),
    (Vector3.new(-0.56568545, 0, -0.56568545)),
    (Vector3.new(-0.20705524, 0, -0.77274066)),
    (Vector3.new(0.20705524, 0, -0.77274066)),
    (Vector3.new(0.56568545, 0, -0.56568545)),
    (Vector3.new(0.77274066, 0, -0.20705524))
}
local t5 = {
    None = 0,
    Whitelist = 1,
    Blacklist = 2,
    Function = 3
}
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local NumberValue = Instance.new("NumberValue")

NumberValue.Value = 1

local t6 = {}
local v12 = true

t1[1] = Vector3.new(0, -1, 0)
t2[1] = nil

local None = t5.None
local v13 = None
local t7, v14
local n1 = 1
local n2 = 1
local n3 = 0
local n4 = 0

t3[1] = 0

local new3 = Vector3.new
local v15 = NumberSequenceKeypoint.new(0, 1, 0)
local v16 = NumberSequenceKeypoint.new(1, 1, 0)
local t8 = {}

for _, v17 in pairs(t4) do
    table.insert(t8, v17 * 35)
end

table.sort(t8, function(p1, p2) -- line: 269
    return p1.magnitude < p2.magnitude
end)

local NumberValue2 = Instance.new("NumberValue")

NumberValue2.Name = "__RainLocalVolume"
NumberValue2.Value = 0.2
NumberValue2.Archivable = false

local AudioPlayer = Instance.new("AudioPlayer")

AudioPlayer.Name = "RainAudioPlayer"
AudioPlayer.Volume = 0 * NumberValue2.Value
AudioPlayer.Asset = "rbxassetid://1516791621"
AudioPlayer.Looping = true
AudioPlayer:SetAttribute("AudioCategory", "Ambience")
AudioPlayer:SetAttribute("AudioBus", "BedWars.Rain")
AudioPlayer.Archivable = false
NumberValue2.Changed:Connect(function(p3) -- line: 289
    -- upvalues: t3 (copy), AudioPlayer (copy)
    AudioPlayer.Volume = t3[1] * p3
end)

local Part = Instance.new("Part")

Part.Transparency = 1
Part.Anchored = true
Part.CanCollide = false
Part.Locked = false
Part.Archivable = false
Part.TopSurface = Enum.SurfaceType.Smooth
Part.BottomSurface = Enum.SurfaceType.Smooth
Part.Name = "__RainEmitter"
Part.Size = Vector3.new(0.05, 0.05, 0.05)
Part.Archivable = false

local ParticleEmitter = Instance.new("ParticleEmitter")

ParticleEmitter.Name = "RainStraight"
ParticleEmitter.LightEmission = 0.05
ParticleEmitter.LightInfluence = 0.9
ParticleEmitter.Size = v2
ParticleEmitter.Texture = "rbxassetid://1822883048"
ParticleEmitter.LockedToPart = true
ParticleEmitter.Enabled = false
ParticleEmitter.Lifetime = v3
ParticleEmitter.Rate = 600
ParticleEmitter.Speed = NumberRange.new(60)
ParticleEmitter.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter.Parent = Part

local ParticleEmitter2 = Instance.new("ParticleEmitter")

ParticleEmitter2.Name = "RainTopDown"
ParticleEmitter2.LightEmission = 0.05
ParticleEmitter2.LightInfluence = 0.9
ParticleEmitter2.Size = v5
ParticleEmitter2.Texture = "rbxassetid://1822856633"
ParticleEmitter2.LockedToPart = true
ParticleEmitter2.Enabled = false
ParticleEmitter2.Rotation = v7
ParticleEmitter2.Lifetime = v6
ParticleEmitter2.Rate = 600
ParticleEmitter2.Speed = NumberRange.new(60)
ParticleEmitter2.EmissionDirection = Enum.NormalId.Bottom
ParticleEmitter2.Parent = Part

local t9 = {}
local t10 = {}

for _ = 1, 20 do
    local Attachment = Instance.new("Attachment")

    Attachment.Name = "__RainSplashAttachment"

    local ParticleEmitter = Instance.new("ParticleEmitter")

    ParticleEmitter.LightEmission = 0.05
    ParticleEmitter.LightInfluence = 0.9
    ParticleEmitter.Size = v8
    ParticleEmitter.Texture = "rbxassetid://1822856633"
    ParticleEmitter.Rotation = v10
    ParticleEmitter.Lifetime = v9
    ParticleEmitter.Transparency = NumberSequence.new({
        v15,
        NumberSequenceKeypoint.new(0.25, 0.6, 0),
        NumberSequenceKeypoint.new(0.75, 0.6, 0),
        v16
    })
    ParticleEmitter.Enabled = false
    ParticleEmitter.Rate = 0
    ParticleEmitter.Speed = NumberRange.new(0)
    ParticleEmitter.Name = "RainSplash"
    ParticleEmitter.Parent = Attachment
    Attachment.Archivable = false
    table.insert(t9, Attachment)

    local Attachment2 = Instance.new("Attachment")

    Attachment2.Name = "__RainOccludedAttachment"

    local clone = Part.RainStraight:Clone()

    clone.Speed = NumberRange.new(70, 100)
    clone.SpreadAngle = v11
    clone.LockedToPart = false
    clone.Enabled = false
    clone.Parent = Attachment2

    local clone2 = Part.RainTopDown:Clone()

    clone2.Speed = NumberRange.new(70, 100)
    clone2.SpreadAngle = v11
    clone2.LockedToPart = false
    clone2.Enabled = false
    clone2.Parent = Attachment2
    Attachment2.Archivable = false
    table.insert(t10, Attachment2)
end

local t11 = {
    Part
}
local t12 = {
    [t5.None] = function(p4, p5) -- line: 398
        -- upvalues: Players (copy), Part (copy), t11 (copy)
        local _workspace = workspace
        local t13, v19

        if p5 then
            local t14 = {
                Part,
                Players.LocalPlayer and Players.LocalPlayer.Character
            }

            if t14 then
                t13 = t14
                v19 = true
            else
                v19 = false
            end
        else
            v19 = false
        end

        if not v19 then
            t13 = t11
        end

        return _workspace:FindPartOnRayWithIgnoreList(p4, t13)
    end,
    [t5.Blacklist] = function(p6) -- line: 401
        -- upvalues: t7 (ref)
        return workspace:FindPartOnRayWithIgnoreList(p6, t7)
    end,
    [t5.Whitelist] = function(p7) -- line: 404
        -- upvalues: t7 (ref)
        return workspace:FindPartOnRayWithWhitelist(p7, t7)
    end,
    [t5.Function] = function(p8) -- line: 407
        -- upvalues: v14 (ref), t11 (copy)
        local v21 = p8.Origin + p8.Direction
        local v22 = p8
        local v23, v24, v25, v26

        while true do
            if v22.Direction.magnitude > 0.001 then
                v23, v24, v25, v26 = workspace:FindPartOnRayWithIgnoreList(v22, t11)

                if v23 then
                    if v14(v23) then
                        break
                    end

                    local v27 = v24 + v22.Direction.Unit * 0.001

                    v22 = Ray.new(v27, v21 - v27)
                    continue
                end

                break
            end

            return
        end

        return v23, v24, v25, v26
    end
}
local v28 = t12[None]

local function connectLoop() -- line: 422
    -- upvalues: TweenService (copy), RunService (copy), t6 (ref), v12 (ref), t1 (copy), t2 (copy), n1 (ref), n2 (ref), n3 (ref), n4 (ref), t3 (copy), new3 (copy), v15 (copy), v16 (copy), t8 (copy), NumberValue2 (copy), AudioPlayer (copy), Part (copy), t9 (copy), t10 (copy), v28 (ref)
    local v29 = Random.new()
    local v30 = true
    local n5 = 6
    local t15 = t6

    table.insert(t15, RunService.RenderStepped:connect(function() -- line: 430
        -- upvalues: v30 (ref), n5 (ref), TweenService (copy), v12 (ref), t1 (copy), t2 (copy), t3 (copy), new3 (copy), NumberValue2 (copy), AudioPlayer (copy), Part (copy), v28 (ref)
        local v32 = v28(Ray.new(workspace.CurrentCamera.CFrame.p, -t1[1] * 1000), true)

        if (not t2[1] or workspace.CurrentCamera.CFrame.p.y <= t2[1]) and not v32 then
            if t3[1] < 1 and not v12 then
                t3[1] = 1
                TweenService:Create(AudioPlayer, TweenInfo.new(0.5), {
                    Volume = NumberValue2.Value
                }):Play()
            end

            n5 = 6

            local v35 = math.abs((workspace.CurrentCamera.CFrame.lookVector:Dot(t1[1])))
            local p = workspace.CurrentCamera.CFrame.p
            local v36 = workspace.CurrentCamera.CFrame.lookVector:Cross(-t1[1])
            local unit = v36.magnitude > 0.001 and v36.unit or -t1[1]
            local unit2 = t1[1]:Cross(unit).unit

            Part.Size = new3(40, 40, (1 - v35) * 60 + 40)
            Part.CFrame = CFrame.new(p.x, p.y, p.z, unit.x, -t1[1].x, unit2.x, unit.y, -t1[1].y, unit2.y, unit.z, -t1[1].z, unit2.z) + (1 - v35) * workspace.CurrentCamera.CFrame.lookVector * Part.Size.Z / 3 - v35 * t1[1] * 20
            Part.RainStraight.Enabled = true
            Part.RainTopDown.Enabled = true
            v30 = false
        else
            Part.RainStraight.Enabled = false
            Part.RainTopDown.Enabled = false
            v30 = true
        end
    end))

    local Stepped = RunService:IsRunning() and RunService.Stepped or RunService.RenderStepped
    local t16 = t6

    table.insert(t16, Stepped:connect(function() -- line: 489
        -- upvalues: v29 (copy), v30 (ref), n5 (ref), TweenService (copy), v12 (ref), t1 (copy), t2 (copy), n1 (ref), n2 (ref), n3 (ref), n4 (ref), t3 (copy), new3 (copy), v15 (copy), v16 (copy), t8 (copy), NumberValue2 (copy), AudioPlayer (copy), Part (copy), t9 (copy), t10 (copy), v28 (ref)
        n5 += 1

        if n5 >= 6 then
            local v40 = math.abs((workspace.CurrentCamera.CFrame.lookVector:Dot(t1[1])))
            local v41 = NumberSequence.new({
                v15,
                NumberSequenceKeypoint.new(0.25, (1 - v40) * n1 + v40, 0),
                NumberSequenceKeypoint.new(0.75, (1 - v40) * n1 + v40, 0),
                v16
            })
            local v42 = NumberSequence.new({
                v15,
                NumberSequenceKeypoint.new(0.25, v40 * n2 + (1 - v40), 0),
                NumberSequenceKeypoint.new(0.75, v40 * n2 + (1 - v40), 0),
                v16
            })
            local v43 = workspace.Camera.CFrame:inverse() * (workspace.Camera.CFrame.p - t1[1])
            local v46 = NumberRange.new((math.deg((math.atan2(-v43.x, v43.y)))))

            if v30 then
                for _, v47 in pairs(t10) do
                    v47.RainStraight.Transparency = v41
                    v47.RainStraight.Rotation = v46
                    v47.RainTopDown.Transparency = v42
                end

                if not v12 then
                    local v48 = t2[1]
                    local v49 = 0

                    if not v48 or workspace.CurrentCamera.CFrame.p.y <= t2[1] then
                        local v50 = -t1[1] * 1000
                        local n6 = 35

                        for i = 1, #t8 do
                            if not v28(Ray.new(workspace.CurrentCamera.CFrame * t8[i], v50), true) then
                                n6 = t8[i].magnitude
                                break
                            end
                        end

                        v49 = 1 - n6 / 35
                    end

                    if math.abs(v49 - t3[1]) > 0.01 then
                        t3[1] = v49
                        TweenService:Create(AudioPlayer, TweenInfo.new(1), {
                            Volume = t3[1] * NumberValue2.Value
                        }):Play()
                    end
                end
            else
                Part.RainStraight.Transparency = v41
                Part.RainStraight.Rotation = v46
                Part.RainTopDown.Transparency = v42
            end

            n5 = 0
        end

        local p = workspace.CurrentCamera.CFrame.p
        local v53 = workspace.CurrentCamera.CFrame.lookVector:Cross(-t1[1])
        local unit = v53.magnitude > 0.001 and v53.unit or -t1[1]
        local unit2 = t1[1]:Cross(unit).unit
        local v54 = CFrame.new(p.x, p.y, p.z, unit.x, -t1[1].x, unit2.x, unit.y, -t1[1].y, unit2.y, unit.z, -t1[1].z, unit2.z)
        local v55 = t1[1] * 550

        for i = 1, n4 do
            local v57 = t9[i]
            local v58 = t10[i]
            local v59 = v29:NextNumber(-100, 100)
            local v60 = v29:NextNumber(-100, 100)
            local v61, v62, v63 = v28(Ray.new(v54 * new3(v59, 500, v60), v55))

            if v61 then
                v57.Position = v62 + v63 * 0.5
                v57.RainSplash:Emit(1)

                if v30 then
                    local v64 = v62 - t1[1] * 50

                    if t2[1] and v64.Y > t2[1] and t1[1].Y < 0 then
                        v64 += t1[1] * (t2[1] - v64.Y) / t1[1].Y
                    end

                    v58.CFrame = v54 - v54.p + v64
                    v58.RainStraight:Emit(n3)
                    v58.RainTopDown:Emit(n3)
                end
            elseif v30 then
                local v68 = v54 * new3(v59, v29:NextNumber(20, 100), v60)

                if t2[1] and v68.Y > t2[1] and t1[1].Y < 0 then
                    v68 += t1[1] * (t2[1] - v68.Y) / t1[1].Y
                end

                v58.CFrame = v54 - v54.p + v68
                v58.RainStraight:Emit(n3)
                v58.RainTopDown:Emit(n3)
            end
        end
    end))
end

local function disconnectLoop() -- line: 634
    -- upvalues: t6 (ref)
    if not (#t6 > 0) then
        return
    end

    for _, v71 in pairs(t6) do
        v71:disconnect()
    end

    t6 = {}
end

local function disableSound(p9) -- line: 644
    -- upvalues: TweenService (copy), t3 (copy), AudioPlayer (copy)
    t3[1] = 0

    local tween = TweenService:Create(AudioPlayer, p9, {
        Volume = 0
    })

    tween.Completed:connect(function(p10) -- line: 649
        -- upvalues: tween (copy), AudioPlayer (copy)
        if p10 == Enum.PlaybackState.Completed then
            AudioPlayer:Stop()
        end

        tween:Destroy()
    end)
    tween:Play()
end

local function disable() -- line: 659
    -- upvalues: v12 (ref), Part (copy), disconnectLoop (copy), disableSound (copy)
    disconnectLoop()
    Part.RainStraight.Enabled = false
    Part.RainTopDown.Enabled = false
    Part.Size = Vector3.new(0.05, 0.05, 0.05)

    if not v12 then
        disableSound(TweenInfo.new(1))
    end
end

local function makeProperty(p11, p12, p13) -- line: 676
    local v72 = Instance.new(p11)

    if p12 then
        v72.Value = p12
    end

    v72.Changed:connect(p13)
    p13(v72.Value)

    return v72
end

local function v73(p14) -- line: 686
    -- upvalues: Part (copy), t9 (copy), t10 (copy)
    local v74 = ColorSequence.new(p14)

    Part.RainStraight.Color = v74
    Part.RainTopDown.Color = v74

    for _, v75 in pairs(t9) do
        v75.RainSplash.Color = v74
    end

    for _, v76 in pairs(t10) do
        v76.RainStraight.Color = v74
        v76.RainTopDown.Color = v74
    end
end

local Color3Value = Instance.new("Color3Value")

if v1 then
    Color3Value.Value = v1
end

Color3Value.Changed:connect(v73)
v73(Color3Value.Value)

local function updateTransparency(p15) -- line: 703
    -- upvalues: NumberValue (copy), n1 (ref), n2 (ref), v15 (copy), v16 (copy), t9 (copy)
    local v77 = (1 - p15) * (1 - NumberValue.Value)
    local v78 = 1 - v77

    n1 = 0.7 * v77 + v78
    n2 = 0.85 * v77 + v78

    local v79 = NumberSequence.new({
        v15,
        NumberSequenceKeypoint.new(0.25, v77 * 0.6 + v78, 0),
        NumberSequenceKeypoint.new(0.75, v77 * 0.6 + v78, 0),
        v16
    })

    for _, v80 in pairs(t9) do
        v80.RainSplash.Transparency = v79
    end
end

local NumberValue3 = Instance.new("NumberValue")

NumberValue3.Value = 0
NumberValue3.Changed:connect(updateTransparency)
updateTransparency(NumberValue3.Value)
NumberValue.Changed:connect(updateTransparency)

local function v81(p16) -- line: 726
    -- upvalues: Part (copy)
    Part.RainStraight.Speed = NumberRange.new(p16 * 60)
    Part.RainTopDown.Speed = NumberRange.new(p16 * 60)
end

local NumberValue4 = Instance.new("NumberValue")

NumberValue4.Value = 1
NumberValue4.Changed:connect(v81)

local Value = NumberValue4.Value

Part.RainStraight.Speed = NumberRange.new(Value * 60)
Part.RainTopDown.Speed = NumberRange.new(Value * 60)

local function v82(p17) -- line: 733
    -- upvalues: n3 (ref), n4 (ref), Part (copy)
    Part.RainStraight.Rate = 600 * p17
    Part.RainTopDown.Rate = 600 * p17
    n3 = math.ceil(2 * p17)
    n4 = 20 * p17
end

local NumberValue5 = Instance.new("NumberValue")

NumberValue5.Value = 1
NumberValue5.Changed:connect(v82)

local Value2 = NumberValue5.Value

Part.RainStraight.Rate = 600 * Value2
Part.RainTopDown.Rate = 600 * Value2
n3 = math.ceil(2 * Value2)
n4 = 20 * Value2

local function v85(p18) -- line: 743
    -- upvalues: Part (copy), t9 (copy), t10 (copy)
    Part.RainStraight.LightEmission = p18
    Part.RainTopDown.LightEmission = p18

    for _, v86 in pairs(t10) do
        v86.RainStraight.LightEmission = p18
        v86.RainTopDown.LightEmission = p18
    end

    for _, v87 in pairs(t9) do
        v87.RainSplash.LightEmission = p18
    end
end

local NumberValue6 = Instance.new("NumberValue")

NumberValue6.Value = 0.05
NumberValue6.Changed:connect(v85)
v85(NumberValue6.Value)

local function v88(p19) -- line: 758
    -- upvalues: Part (copy), t9 (copy), t10 (copy)
    Part.RainStraight.LightInfluence = p19
    Part.RainTopDown.LightInfluence = p19

    for _, v89 in pairs(t10) do
        v89.RainStraight.LightInfluence = p19
        v89.RainTopDown.LightInfluence = p19
    end

    for _, v90 in pairs(t9) do
        v90.RainSplash.LightInfluence = p19
    end
end

local NumberValue7 = Instance.new("NumberValue")

NumberValue7.Value = 0.9
NumberValue7.Changed:connect(v88)
v88(NumberValue7.Value)

local function v91(p20) -- line: 772
    -- upvalues: t1 (copy)
    if p20.magnitude > 0.001 then
        t1[1] = p20.unit
    end
end

local Vector3Value = Instance.new("Vector3Value")

Vector3Value.Value = Vector3.new(0, -1, 0)
Vector3Value.Changed:connect(v91)

local Value3 = Vector3Value.Value

if Value3.magnitude > 0.001 then
    t1[1] = Value3.unit
end

local t17 = {
    CollisionMode = t5
}

function t17.Enable(_, p22) -- line: 785
    -- upvalues: TweenService (copy), RunService (copy), NumberValue (copy), v12 (ref), AudioPlayer (copy), Part (copy), t9 (copy), t10 (copy), connectLoop (copy), disconnectLoop (copy)
    if p22 ~= nil and typeof(p22) ~= "TweenInfo" then
        error("bad argument #1 to 'Enable' (TweenInfo expected, got " .. typeof(p22) .. ")", 2)
    end

    disconnectLoop()
    Part.RainStraight.Enabled = true
    Part.RainTopDown.Enabled = true
    Part.Parent = workspace.CurrentCamera

    for i = 1, 20 do
        t9[i].Parent = workspace.Terrain
        t10[i].Parent = workspace.Terrain
    end

    if RunService:IsRunning() then
        AudioPlayer.Parent = game:GetService("SoundService")
    end

    connectLoop()

    if p22 then
        TweenService:Create(NumberValue, p22, {
            Value = 0
        }):Play()
    else
        NumberValue.Value = 0
    end

    if not AudioPlayer.IsPlaying then
        AudioPlayer:Play()
        AudioPlayer.TimePosition = math.random() * AudioPlayer.TimeLength
    end

    v12 = false
end

function t17.Disable(_, p24) -- line: 823
    -- upvalues: TweenService (copy), NumberValue (copy), v12 (ref), Part (copy), disconnectLoop (copy), disableSound (copy)
    if p24 ~= nil and typeof(p24) ~= "TweenInfo" then
        error("bad argument #1 to 'Disable' (TweenInfo expected, got " .. typeof(p24) .. ")", 2)
    end

    if p24 then
        local tween = TweenService:Create(NumberValue, p24, {
            Value = 1
        })

        tween.Completed:connect(function(p25) -- line: 831
            -- upvalues: tween (copy), v12 (ref), Part (copy), disconnectLoop (copy), disableSound (copy)
            if p25 == Enum.PlaybackState.Completed then
                disconnectLoop()
                Part.RainStraight.Enabled = false
                Part.RainTopDown.Enabled = false
                Part.Size = Vector3.new(0.05, 0.05, 0.05)

                if not v12 then
                    disableSound(TweenInfo.new(1))
                end
            end

            tween:Destroy()
        end)
        tween:Play()
        disableSound(p24)
    else
        NumberValue.Value = 1
        disconnectLoop()
        Part.RainStraight.Enabled = false
        Part.RainTopDown.Enabled = false
        Part.Size = Vector3.new(0.05, 0.05, 0.05)

        if not v12 then
            disableSound(TweenInfo.new(1))
        end
    end

    v12 = true
end

function t17.SetColor(_, p27, p28) -- line: 850
    -- upvalues: TweenService (copy), Color3Value (copy)
    if typeof(p27) == "Color3" then
        if p28 ~= nil and typeof(p28) ~= "TweenInfo" then
            error("bad argument #2 to 'SetColor' (TweenInfo expected, got " .. typeof(p28) .. ")", 2)
        end
    else
        error("bad argument #1 to 'SetColor' (Color3 expected, got " .. typeof(p27) .. ")", 2)
    end

    if p28 then
        TweenService:Create(Color3Value, p28, {
            Value = p27
        }):Play()
    else
        Color3Value.Value = p27
    end
end

local function makeRatioSetter(p29, p30) -- line: 866
    -- upvalues: TweenService (copy)
    return function(_, p32, p33) -- line: 868
        -- upvalues: p29 (copy), p30 (copy), TweenService (copy)
        if typeof(p32) == "number" then
            if p33 ~= nil and typeof(p33) ~= "TweenInfo" then
                error("bad argument #2 to '" .. p29 .. "' (TweenInfo expected, got " .. typeof(p33) .. ")", 2)
            end
        else
            error("bad argument #1 to '" .. p29 .. "' (number expected, got " .. typeof(p32) .. ")", 2)
        end

        local v92 = math.clamp(p32, 0, 1)

        if p33 then
            TweenService:Create(p30, p33, {
                Value = v92
            }):Play()
        else
            p30.Value = v92
        end
    end
end

local v93 = "SetTransparency"

t17.SetTransparency = function(_, p35, p36) -- line: 868
    -- upvalues: TweenService (copy), NumberValue3 (copy), v93 (copy)
    if typeof(p35) == "number" then
        if p36 ~= nil and typeof(p36) ~= "TweenInfo" then
            error("bad argument #2 to '" .. v93 .. "' (TweenInfo expected, got " .. typeof(p36) .. ")", 2)
        end
    else
        error("bad argument #1 to '" .. v93 .. "' (number expected, got " .. typeof(p35) .. ")", 2)
    end

    local v94 = math.clamp(p35, 0, 1)

    if p36 then
        TweenService:Create(NumberValue3, p36, {
            Value = v94
        }):Play()
    else
        NumberValue3.Value = v94
    end
end

local v95 = "SetSpeedRatio"

t17.SetSpeedRatio = function(_, p38, p39) -- line: 868
    -- upvalues: TweenService (copy), NumberValue4 (copy), v95 (copy)
    if typeof(p38) == "number" then
        if p39 ~= nil and typeof(p39) ~= "TweenInfo" then
            error("bad argument #2 to '" .. v95 .. "' (TweenInfo expected, got " .. typeof(p39) .. ")", 2)
        end
    else
        error("bad argument #1 to '" .. v95 .. "' (number expected, got " .. typeof(p38) .. ")", 2)
    end

    local v96 = math.clamp(p38, 0, 1)

    if p39 then
        TweenService:Create(NumberValue4, p39, {
            Value = v96
        }):Play()
    else
        NumberValue4.Value = v96
    end
end

local v97 = "SetIntensityRatio"

t17.SetIntensityRatio = function(_, p41, p42) -- line: 868
    -- upvalues: TweenService (copy), NumberValue5 (copy), v97 (copy)
    if typeof(p41) == "number" then
        if p42 ~= nil and typeof(p42) ~= "TweenInfo" then
            error("bad argument #2 to '" .. v97 .. "' (TweenInfo expected, got " .. typeof(p42) .. ")", 2)
        end
    else
        error("bad argument #1 to '" .. v97 .. "' (number expected, got " .. typeof(p41) .. ")", 2)
    end

    local v98 = math.clamp(p41, 0, 1)

    if p42 then
        TweenService:Create(NumberValue5, p42, {
            Value = v98
        }):Play()
    else
        NumberValue5.Value = v98
    end
end

local v99 = "SetLightEmission"

t17.SetLightEmission = function(_, p44, p45) -- line: 868
    -- upvalues: TweenService (copy), NumberValue6 (copy), v99 (copy)
    if typeof(p44) == "number" then
        if p45 ~= nil and typeof(p45) ~= "TweenInfo" then
            error("bad argument #2 to '" .. v99 .. "' (TweenInfo expected, got " .. typeof(p45) .. ")", 2)
        end
    else
        error("bad argument #1 to '" .. v99 .. "' (number expected, got " .. typeof(p44) .. ")", 2)
    end

    local v100 = math.clamp(p44, 0, 1)

    if p45 then
        TweenService:Create(NumberValue6, p45, {
            Value = v100
        }):Play()
    else
        NumberValue6.Value = v100
    end
end

local v101 = "SetLightInfluence"

t17.SetLightInfluence = function(_, p47, p48) -- line: 868
    -- upvalues: TweenService (copy), NumberValue7 (copy), v101 (copy)
    if typeof(p47) == "number" then
        if p48 ~= nil and typeof(p48) ~= "TweenInfo" then
            error("bad argument #2 to '" .. v101 .. "' (TweenInfo expected, got " .. typeof(p48) .. ")", 2)
        end
    else
        error("bad argument #1 to '" .. v101 .. "' (number expected, got " .. typeof(p47) .. ")", 2)
    end

    local v102 = math.clamp(p47, 0, 1)

    if p48 then
        TweenService:Create(NumberValue7, p48, {
            Value = v102
        }):Play()
    else
        NumberValue7.Value = v102
    end
end

function t17.SetVolume(_, p50, p51) -- line: 893
    -- upvalues: TweenService (copy), NumberValue2 (copy)
    if typeof(p50) == "number" then
        if p51 ~= nil and typeof(p51) ~= "TweenInfo" then
            error("bad argument #2 to 'SetVolume' (TweenInfo expected, got " .. typeof(p51) .. ")", 2)
        end
    else
        error("bad argument #1 to 'SetVolume' (number expected, got " .. typeof(p50) .. ")", 2)
    end

    if p51 then
        TweenService:Create(NumberValue2, p51, {
            Value = p50
        }):Play()
    else
        NumberValue2.Value = p50
    end
end

function t17.SetDirection(_, p53, p54) -- line: 909
    -- upvalues: TweenService (copy), Vector3Value (copy)
    if typeof(p53) == "Vector3" then
        if p54 ~= nil and typeof(p54) ~= "TweenInfo" then
            error("bad argument #2 to 'SetDirection' (TweenInfo expected, got " .. typeof(p54) .. ")", 2)
        end
    else
        error("bad argument #1 to 'SetDirection' (Vector3 expected, got " .. typeof(p53) .. ")", 2)
    end

    local v103

    if p53.unit.magnitude > 0 then
        v103 = p53
    else
        warn("Attempt to set rain direction to a zero-length vector, falling back on default direction = (" .. tostring((Vector3.new(0, -1, 0))) .. ")")
        v103 = Vector3.new(0, -1, 0)
    end

    if p54 then
        TweenService:Create(Vector3Value, p54, {
            Value = v103
        }):Play()
    else
        Vector3Value.Value = v103
    end
end

function t17.SetCeiling(_, p56) -- line: 930
    -- upvalues: t2 (copy)
    if p56 ~= nil and typeof(p56) ~= "number" then
        error("bad argument #1 to 'SetCeiling' (number expected, got " .. typeof(p56) .. ")", 2)
    end

    t2[1] = p56
end

function t17.SetStraightTexture(_, p58) -- line: 940
    -- upvalues: Part (copy), t10 (copy)
    if typeof(p58) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. typeof(p58) .. ")", 2)
    end

    Part.RainStraight.Texture = p58

    for _, v104 in pairs(t10) do
        v104.RainStraight.Texture = p58
    end
end

function t17.SetTopDownTexture(_, p60) -- line: 954
    -- upvalues: Part (copy), t10 (copy)
    if typeof(p60) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. typeof(p60) .. ")", 2)
    end

    Part.RainTopDown.Texture = p60

    for _, v105 in pairs(t10) do
        v105.RainTopDown.Texture = p60
    end
end

function t17.SetSplashTexture(_, p62) -- line: 968
    -- upvalues: t9 (copy)
    if typeof(p62) ~= "string" then
        error("bad argument #1 to 'SetStraightTexture' (string expected, got " .. typeof(p62) .. ")", 2)
    end

    for _, v106 in pairs(t9) do
        v106.RainSplash.Texture = p62
    end
end

function t17.SetSize(_, p64) -- line: 980
    -- upvalues: Part (copy), t10 (copy)
    Part.RainStraight.Size = NumberSequence.new(p64)

    for _, v107 in pairs(t10) do
        v107.RainStraight.Size = NumberSequence.new(p64)
    end
end

function t17.SetSoundId(_, p66) -- line: 988
    -- upvalues: AudioPlayer (copy)
    if typeof(p66) ~= "string" then
        error("bad argument #1 to 'SetSoundId' (string expected, got " .. typeof(p66) .. ")", 2)
    end

    AudioPlayer.Asset = p66
end

function t17.SetCollisionMode(_, p68, p69) -- line: 998
    -- upvalues: t5 (copy), v13 (ref), t7 (ref), v14 (ref), Part (copy), t12 (copy), v28 (ref)
    if p68 == t5.None then
        t7 = nil
        v14 = nil
    elseif p68 == t5.Blacklist then
        if typeof(p69) == "Instance" then
            t7 = { p69, Part }
        elseif typeof(p69) == "table" then
            for i = 1, #p69 do
                if typeof(p69[i]) ~= "Instance" then
                    error("bad argument #2 to 'SetCollisionMode' (blacklist contained a " .. typeof(p69[i]) .. " on index " .. tostring(i) .. " which is not an Instance)", 2)
                end
            end

            t7 = { Part }

            for i = 1, #p69 do
                local t18 = t7

                table.insert(t18, p69[i])
            end
        else
            error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. typeof(p69) .. ")'", 2)
        end

        v14 = nil
    elseif p68 == t5.Whitelist then
        if typeof(p69) == "Instance" then
            t7 = { p69 }
        elseif typeof(p69) == "table" then
            for i = 1, #p69 do
                if typeof(p69[i]) ~= "Instance" then
                    error("bad argument #2 to 'SetCollisionMode' (whitelist contained a " .. typeof(p69[i]) .. " on index " .. tostring(i) .. " which is not an Instance)", 2)
                end
            end

            t7 = {}

            for i = 1, #p69 do
                local t19 = t7

                table.insert(t19, p69[i])
            end
        else
            error("bad argument #2 to 'SetCollisionMode (Instance or array of Instance expected, got " .. typeof(p69) .. ")'", 2)
        end

        v14 = nil
    elseif p68 == t5.Function then
        if typeof(p69) ~= "function" then
            error("bad argument #2 to 'SetCollisionMode' (function expected, got " .. typeof(p69) .. ")", 2)
        end

        t7 = nil
        v14 = p69
    else
        error("bad argument #1 to 'SetCollisionMode (Rain.CollisionMode expected, got " .. typeof(p69) .. ")'", 2)
    end

    v13 = p68
    v28 = t12[p68]
end

return t17
