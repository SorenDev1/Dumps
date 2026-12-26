-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local Settings = require(script.Settings)
local Octree = require(script.Octree)
local v1 = Settings.new(script, {
    WindDirection = Vector3.new(0.5, 0, 0.5),
    WindSpeed = 20,
    WindPower = 0.5
})
local BindableEvent = Instance.new("BindableEvent")
local BindableEvent2 = Instance.new("BindableEvent")
local BindableEvent3 = Instance.new("BindableEvent")
local BindableEvent4 = Instance.new("BindableEvent")
local BindableEvent5 = Instance.new("BindableEvent")
local t1 = {
    Handled = 0,
    Active = 0,
    ObjectMetadata = {},
    Octree = Octree.new(),
    LastUpdate = os.clock(),
    ObjectShakeAdded = BindableEvent.Event,
    ObjectShakeRemoved = BindableEvent2.Event,
    ObjectShakeUpdated = BindableEvent3.Event,
    Paused = BindableEvent4.Event,
    Resumed = BindableEvent5.Event,
    Connect = function(p1, p2, p3) -- Connect | line: 56
        local v2 = p1[p2]

        assert(typeof(v2) == "function", "Unknown function: " .. p2)

        return p3:Connect(function(...) -- line: 60
            -- upvalues: p1 (copy), v2 (copy)
            return v2(p1, ...)
        end)
    end,
    AddObjectShake = function(p4, p5, p6) -- AddObjectShake | line: 65
        -- upvalues: Settings (copy), v1 (copy), BindableEvent (copy)
        if typeof(p5) ~= "Instance" or not p5:IsA("BasePart") then
            return
        end

        local ObjectMetadata = p4.ObjectMetadata

        if not ObjectMetadata[p5] then
            p4.Handled += 1
            ObjectMetadata[p5] = {
                Node = p4.Octree:CreateNode(p5.Position, p5),
                Settings = Settings.new(p5, v1),
                Seed = math.random(1000) * 0.1,
                Origin = p5.CFrame
            }
            p4:UpdateObjectSettings(p5, p6)
            BindableEvent:Fire(p5)
        end
    end,
    RemoveObjectShake = function(p7, p8) -- RemoveObjectShake | line: 95
        -- upvalues: BindableEvent2 (copy)
        if typeof(p8) ~= "Instance" then
            return
        end

        local ObjectMetadata = p7.ObjectMetadata
        local v5 = ObjectMetadata[p8]

        if v5 then
            p7.Handled -= 1
            ObjectMetadata[p8] = nil
            v5.Settings:Destroy()
            v5.Node:Destroy()

            if p8:IsA("BasePart") then
                p8.CFrame = v5.Origin
            end
        end

        BindableEvent2:Fire(p8)
    end,
    Update = function(p9) -- Update | line: 117
        local elapsed = os.clock()
        local v6 = elapsed - p9.LastUpdate

        if v6 < 0.022222222222222223 then
            return
        end

        p9.LastUpdate = elapsed
        debug.profilebegin("WindShake")

        local CurrentCamera = workspace.CurrentCamera
        local v7 = CurrentCamera and CurrentCamera.CFrame

        debug.profilebegin("Octree Search")

        local v8 = p9.Octree:RadiusSearch(v7.Position + v7.LookVector * 115, 120)

        debug.profileend()

        local v9 = #v8

        p9.Active = v9

        if v9 < 1 then
            return
        end

        local v11 = math.min(1, v6 * 8)
        local v12 = table.create(v9)
        local ObjectMetadata = p9.ObjectMetadata

        debug.profilebegin("Calc")

        for v13, v14 in ipairs(v8) do
            local v15 = ObjectMetadata[v14]
            local v16 = v15.LastCompute or 0
            local Origin = v15.Origin
            local v17 = v15.CFrame or Origin

            if elapsed - v16 > 0.03333333333333333 then
                local Settings, Seed = v15.Settings, v15.Seed
                local v18 = Settings.WindPower * 0.1
                local v19 = elapsed * (Settings.WindSpeed * 0.08)
                local v20 = math.noise(v19, 0, Seed) * v18
                local v21 = math.noise(v19, 0, -Seed) * v18
                local v22 = math.noise(v19, 0, Seed + Seed) * v18
                local PivotOffset = v14.PivotOffset

                v15.Target = (Origin * PivotOffset * CFrame.Angles(v20, v21, v22) + Settings.WindDirection * ((0.5 + math.noise(v19, Seed, Seed)) * v18)) * PivotOffset:Inverse()
                v15.LastCompute = elapsed
            end

            local v23 = v17:Lerp(v15.Target, v11)

            v15.CFrame = v23
            v12[v13] = v23
        end

        debug.profileend()
        workspace:BulkMoveTo(v8, v12, Enum.BulkMoveMode.FireCFrameChanged)
        debug.profileend()
    end,
    Pause = function(p10) -- Pause | line: 184
        -- upvalues: BindableEvent4 (copy)
        if p10.UpdateConnection then
            p10.UpdateConnection:Disconnect()
            p10.UpdateConnection = nil
        end

        p10.Active = 0
        p10.Running = false
        BindableEvent4:Fire()
    end,
    Resume = function(p11) -- Resume | line: 196
        -- upvalues: RunService (copy), BindableEvent5 (copy)
        if p11.Running then
            return
        end

        p11.Running = true
        p11.UpdateConnection = p11:Connect("Update", RunService.Heartbeat)
        BindableEvent5:Fire()
    end
}

function t1.Init(p12) -- line: 209
    -- upvalues: CollectionService (copy), v1 (copy)
    if p12.Initialized then
        return
    end

    p12.Initialized = true

    local WindPower = script:GetAttribute("WindPower")
    local WindSpeed = script:GetAttribute("WindSpeed")
    local WindDirection = script:GetAttribute("WindDirection")

    if typeof(WindPower) ~= "number" then
        script:SetAttribute("WindPower", v1.WindPower)
    end

    if typeof(WindSpeed) ~= "number" then
        script:SetAttribute("WindSpeed", v1.WindSpeed)
    end

    if typeof(WindDirection) ~= "Vector3" then
        script:SetAttribute("WindDirection", v1.WindDirection)
    end

    p12:Cleanup()
    p12.AddedConnection = p12:Connect("AddObjectShake", (CollectionService:GetInstanceAddedSignal("WindShake")))
    p12.RemovedConnection = p12:Connect("RemoveObjectShake", (CollectionService:GetInstanceRemovedSignal("WindShake")))

    for _, v24 in pairs(CollectionService:GetTagged("WindShake")) do
        p12:AddObjectShake(v24)
    end

    p12:Resume()
end

function t1.Cleanup(p13) -- line: 251
    if p13.Initialized then
        p13:Pause()

        if p13.AddedConnection then
            p13.AddedConnection:Disconnect()
            p13.AddedConnection = nil
        end

        if p13.RemovedConnection then
            p13.RemovedConnection:Disconnect()
            p13.RemovedConnection = nil
        end

        table.clear(p13.ObjectMetadata)
        p13.Octree:ClearNodes()
        p13.Handled = 0
        p13.Active = 0
        p13.Initialized = false
    end
end

function t1.UpdateObjectSettings(p14, p15, p16) -- line: 276
    -- upvalues: BindableEvent3 (copy)
    if typeof(p15) == "Instance" and typeof(p16) == "table" and (p14.ObjectMetadata[p15] or p15 == script) then
        for v25, v26 in pairs(p16) do
            p15:SetAttribute(v25, v26)
        end

        BindableEvent3:Fire(p15)
    end
end

function t1.UpdateAllObjectSettings(p17, p18) -- line: 296
    -- upvalues: BindableEvent3 (copy)
    if typeof(p18) ~= "table" then
        return
    end

    for v27, _ in pairs(p17.ObjectMetadata) do
        for v28, v29 in pairs(p18) do
            v27:SetAttribute(v28, v29)
        end

        BindableEvent3:Fire(v27)
    end
end

function t1.SetDefaultSettings(p19, p20) -- line: 309
    p19:UpdateObjectSettings(script, p20)
end

return t1
