-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local v1

local function getHeliMissilesFolder() -- line: 16
    -- upvalues: make (copy), Workspace (copy), v1 (ref)
    v1 = v1 or make("Folder", {
        Name = "HeliMissiles",
        Parent = Workspace
    })

    return v1
end

local function buildRaycastParams(p1, p2) -- line: 25
    local v2 = RaycastParams.new()

    v2.FilterType = Enum.RaycastFilterType.Blacklist

    local t1 = {}

    if p2 then
        table.insert(t1, p2)
    end

    if p1.Character then
        table.insert(t1, p1.Character)

        local Humanoid = p1.Character:FindFirstChildOfClass("Humanoid")

        if Humanoid and Humanoid.SeatPart then
            local SeatPartParent = Humanoid.SeatPart.Parent

            if SeatPartParent and SeatPartParent:IsA("Model") then
                table.insert(t1, SeatPartParent)

                for _, descendant in SeatPartParent:GetDescendants() do
                    if descendant:IsA("Seat") then
                        local Occupant = descendant.Occupant

                        if Occupant then
                            table.insert(t1, Occupant.Parent)
                        end
                    end
                end
            end
        end
    end

    v2.FilterDescendantsInstances = t1

    return v2
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 59
        return "HelicopterMissile"
    end
})

self.__index = self

function self.new(...) -- line: 64
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, p4, p5, p6) -- line: 68
    p3.startPosition = p4
    p3.direction = p5
    p3.owner = p6
end

function self.fire(p7, p8, p9) -- line: 73
    -- upvalues: AudioManager (copy), make (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), GameSound (copy), v1 (ref), buildRaycastParams (copy)
    local direction, startPosition = p7.direction, p7.startPosition
    local v5 = time() - p8
    local v6 = RunService:IsClient()
    local v7 = startPosition
    local v8 = math.random() * 6.283185307179586
    local clone, v9, clone2

    if v6 then
        clone2 = ReplicatedStorage.Assets.Misc.HeliMissile:Clone()
        clone = clone2
        v1 = v1 or make("Folder", {
            Name = "HeliMissiles",
            Parent = Workspace
        })
        clone2.Parent = v1
        AudioManager:playAudio(GameSound.GUIDED_MISSILE_FIRE, {
            position = startPosition
        })
        v9 = AudioManager:playAudio(GameSound.GUIDED_MISSILE_LOOP, {
            looped = true,
            rollOffMaxDistance = 100,
            parent = clone2
        })
    end

    local v10 = buildRaycastParams(p7.owner, clone2)
    local connection

    local function v11(p10) -- line: 96
        -- upvalues: p9 (copy), clone (ref), v9 (ref), connection (ref)
        connection:Disconnect()
        p9(p10)

        if clone then
            clone.Transparency = 1
            v9:Stop()

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("Beam") or descendant:IsA("Trail") or descendant:IsA("ParticleEmitter") then
                    descendant.Enabled = false
                end
            end

            task.delay(4, function() -- line: 107
                -- upvalues: clone (ref)
                local v12 = clone

                if v12 ~= nil then
                    v12 = v12:Destroy()
                end

                return v12
            end)
        end

        task.spawn(p9, p10)
    end

    local v13

    v13 = function(p11, p12) -- line: 124
        -- upvalues: v13 (ref), direction (copy), startPosition (copy), v6 (copy), v7 (ref), v8 (ref), clone (ref), v10 (copy), v11 (copy), Workspace (copy)
        local v15 = direction * (100 * p11)
        local v16 = Workspace:Raycast(v7, v15, v10)

        if v16 ~= nil then
            if not v16.Instance.CanCollide then
                local FilterDescendantsInstances = v10.FilterDescendantsInstances

                table.insert(FilterDescendantsInstances, v16.Instance)
                v10.FilterDescendantsInstances = FilterDescendantsInstances
                v13(p11, p12)

                return nil
            end

            v7 = v16.Position
            v11(v16)
        else
            v7 = startPosition + direction * (100 * p12)
        end

        if not v6 then
            return
        end

        v8 = (v8 + 12.566370614359172 * p11) % 6.283185307179586

        local v20 = CFrame.lookAt(v7, v7 + direction)
        local v21 = CFrame.Angles(0, 0, v8)

        clone.CFrame = v20 * v21
    end

    local function v22(p13) -- line: 150
        -- upvalues: v13 (ref), v5 (copy), v11 (copy)
        debug.profilebegin("HelicopterMissileUpdate")

        local v23 = time() - v5

        if v23 > 3 then
            v11()
            debug.profileend()

            return nil
        end

        v13(p13, v23)
        debug.profileend()
    end

    connection = RunService.Heartbeat:Connect(v22)
    v13(p8, p8)
end

return {
    MISSILE_FIRE_RATE = 0.75,
    HelicopterMissile = self
}
