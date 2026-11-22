-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local PathfindingService, TweenService = services.PathfindingService, services.TweenService
local signal = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "signal")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 26
        return "PathfindingUtil"
    end
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(_) -- line: 35
end

function self.moveTo(p2, p3, p4, p5, p6) -- line: 37
    -- upvalues: PathfindingService (copy), TweenService (copy), signal (copy)
    local v4 = PathfindingService:CreatePath((if p6 == nil then p6 else p6.agentParameters) or {})
    local v5 = p3:IsA("Model") and p3:FindFirstChild("Humanoid")

    if v5 then
        local PrimaryPart = p3.PrimaryPart

        if PrimaryPart then
            local TerrianMonster = p3:GetAttribute("TerrianMonster")

            if TerrianMonster == 0 then
                PrimaryPart.CanCollide = false
            elseif TerrianMonster ~= TerrianMonster or TerrianMonster == "" or not TerrianMonster then
                PrimaryPart.CanCollide = false
            end

            if not PrimaryPart.Anchored then
                PrimaryPart:SetNetworkOwner(nil)
            end
        end

        if p5 ~= 0 and p5 == p5 and p5 then
            v5.WalkSpeed = p5
        end
    else
        p3.CanCollide = false
    end

    local v6 = false
    local v7 = false
    local v8 = false
    local v9, t4

    t4 = {
        cancel = function() -- cancel | line: 81
            -- upvalues: p3 (copy), v5 (copy), v6 (ref), v7 (ref), v8 (ref), v9 (ref), t4 (ref)
            if v6 or v7 or v8 then
                return nil
            end

            v6 = true

            local v10 = v9

            if v10 ~= nil then
                v10:Cancel()
            end

            if v5 and p3.Parent then
                v5:MoveTo(p3:GetPivot().Position)
            end

            t4.onCanceled:Fire()
        end,
        onCanceled = signal.new(),
        onCompleted = signal.new(),
        onBlocked = signal.new()
    }

    local function v11(p7) -- line: 101
        if p7:IsA("BasePart") then
            return p7.Position
        end

        return p7:GetPivot().Position
    end

    local continuous

    if p6 ~= nil then
        continuous = p6.continuous

        if continuous ~= nil then
            continuous = continuous.completeThreshold
        end
    else
        continuous = p6
    end

    task.defer(function() -- line: 133
        -- upvalues: p2 (copy), p3 (copy), p4 (copy), p5 (copy), p6 (copy), v4 (copy), v5 (copy), v6 (ref), v7 (ref), v8 (ref), v9 (ref), t4 (ref), continuous (ref), TweenService (copy)
        local n1 = 0
        local v12 = if typeof(p4) == "Vector3" then p4 else p4.Position
        local v13 = v12
        local v14 = {}
        local v15 = v14
        local v16 = not v5
        local v17

        if v16 then
            v17 = v16
        else
            v16 = typeof(p4) == "Vector3"

            if v16 then
                v17 = v16
            else
                local v18 = p6

                if p6 ~= nil then
                    v18 = p6.continuous
                end

                v17 = v18 == nil
            end
        end

        local v19, v20, v21, Magnitude, v22

        if v17 then
            v19 = false
        else
            v20 = p4.Position
            v21 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
            v22 = v20 - v21

            if v22.Magnitude < 16 then
                Magnitude = v22.Y
                v19 = math.abs(Magnitude) < 4
            else
                v19 = false
            end
        end

        local v23

        if v19 then
            v23 = 0
        else
            v12 = if typeof(p4) == "Vector3" then p4 else p4.Position
            v13 = v12
            v22 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
            v14 = p2:computePathBetweenPoints(v4, v22, v12)
            v15 = v14

            if #v14 > 1 then
                n1 = 1
                v23 = 1
            else
                n1 = 0
                v23 = 0
            end

            if not v6 and #v14 == 0 then
                v8 = true
                t4.onBlocked:Fire()
            end
        end

        local v24 = false

        while not v6 and not v7 and not v8 do
            local v25 = not p3.Parent

            if not v25 then
                v25 = typeof(p4) ~= "Vector3" and not p4.Parent
            end

            if v25 then
                t4.cancel()
                break
            end

            v19 = continuous ~= nil

            if v19 then
                local v26 = if typeof(p4) == "Vector3" then p4 else p4.Position

                v21 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
                v19 = (v26 - v21).Magnitude < continuous
            end

            if v19 then
                v7 = true
                t4.onCompleted:Fire()
                break
            end

            local v27

            if v5 then
                v19 = not v5

                local v28

                if v19 then
                    v28 = v19
                else
                    local v29 = typeof(p4) == "Vector3"

                    if v29 then
                        v28 = v29
                    else
                        local v30 = p6

                        if p6 ~= nil then
                            v30 = p6.continuous
                        end

                        v28 = v30 == nil
                    end
                end

                if v28 then
                    v27 = false
                else
                    v22 = p4.Position - (if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position)

                    if v22.Magnitude < 16 then
                        Magnitude = v22.Y
                        v27 = math.abs(Magnitude) < 4
                    else
                        v27 = false
                    end
                end
            end

            local v31, v32, v33, v34

            if not v5 or not v27 then
                if v24 then
                    v31 = if typeof(p4) == "Vector3" then p4 else p4.Position
                    v13 = v31
                    v32 = p2:computePathBetweenPoints(v4, if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position, v31)
                    v15 = v32

                    if #v32 > 1 then
                        n1 = 1
                        v34 = 1
                    else
                        n1 = 0
                        v34 = 0
                    end

                    if not v6 and #v32 == 0 then
                        v8 = true
                        t4.onBlocked:Fire()
                    end

                    v33 = false
                else
                    if #v15 <= n1 then
                        v20 = p6

                        if p6 ~= nil then
                            v20 = p6.continuous
                        end

                        if v20 == nil then
                            v7 = true
                            t4.onCompleted:Fire()
                            break
                        end

                        task.wait(0.5)
                        v20 = if typeof(p4) == "Vector3" then p4 else p4.Position

                        if (v20 - v13).Magnitude >= 6 then
                            v31 = if typeof(p4) == "Vector3" then p4 else p4.Position
                            v13 = v31
                            Magnitude = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
                            v32 = p2:computePathBetweenPoints(v4, Magnitude, v31)
                            v15 = v32

                            if #v32 > 1 then
                                n1 = 1
                                v34 = 1
                            else
                                n1 = 0
                                v34 = 0
                            end

                            if not v6 and #v32 == 0 then
                                v8 = true
                                t4.onBlocked:Fire()
                            end
                        else
                            v32 = v14
                            v34 = v23
                            v31 = v12
                        end
                    else
                        v20 = v15[n1 + 1]
                        v21 = v15[n1 + 1 + 1]
                        v22 = v20.Position
                        Magnitude = (v22 - (if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position)).Magnitude

                        local v37, v38, Position, v39, v40, v41, X, v42, v43, v44

                        if v5 then
                            v38 = Magnitude / math.max(v5.WalkSpeed, 1)

                            local v46
                            local v45 = v5.MoveToFinished:Connect(function(p8) -- line: 298
                                -- upvalues: v46 (ref)
                                v46 = p8
                            end)

                            if v20.Action == Enum.PathWaypointAction.Jump then
                                v5.Jump = true
                            end

                            v44 = 0
                            v37 = false
                            v5:MoveTo(v20.Position)

                            local v47

                            while true do
                                if v6 then
                                    v47 = v37
                                    break
                                end

                                if v46 ~= nil or not (v44 < v38 + 2) then
                                    v47 = v37
                                    break
                                end

                                local v48 = not p3.Parent

                                if not v48 then
                                    v48 = typeof(p4) ~= "Vector3" and not p4.Parent
                                end

                                if v48 then
                                    v47 = v37
                                    break
                                end

                                local v49 = v44 + task.wait(0.1)

                                v41 = v20.Position - (if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position)
                                X = v41.X

                                if Vector3.new(X, 0, v41.Z).Magnitude < 2 then
                                    v46 = true
                                end

                                v41 = p6

                                if p6 ~= nil then
                                    v41 = p6.continuous
                                end

                                v39 = v41 ~= nil

                                local v50

                                if v39 then
                                    if v49 >= 0.5 then
                                        v41 = if typeof(p4) == "Vector3" then p4 else p4.Position
                                        v50 = (v41 - v13).Magnitude >= 6
                                    else
                                        v50 = false
                                    end
                                else
                                    v50 = v39
                                end

                                if v50 then
                                    v47 = v50
                                    break
                                end

                                v37 = v50
                                v44 = v49
                            end

                            v45:Disconnect()
                            Position = v6

                            local v51 = if not Position then not p3.Parent or typeof(p4) ~= "Vector3" and not p4.Parent else nil

                            if Position or v51 then
                                continue
                            end

                            if v47 then
                                v31 = if typeof(p4) == "Vector3" then p4 else p4.Position
                                v13 = v31
                                v40 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
                                v32 = p2:computePathBetweenPoints(v4, v40, v31)
                                v15 = v32

                                if #v32 > 1 then
                                    n1 = 1
                                    v34 = 1
                                else
                                    n1 = 0
                                    v34 = 0
                                end

                                if not v6 and #v32 == 0 then
                                    v8 = true
                                    t4.onBlocked:Fire()
                                end

                                v23 = v34
                                v12 = v31
                                v14 = v32
                                continue
                            end

                            if v46 then
                                v23 = n1 + 1
                                n1 = v23
                                Magnitude = p6

                                if p6 ~= nil then
                                    Magnitude = p6.continuous
                                end

                                v21 = Magnitude ~= nil

                                if v21 then
                                    if v23 >= 8 then
                                        Magnitude = if typeof(p4) == "Vector3" then p4 else p4.Position
                                        v42 = (Magnitude - v13).Magnitude >= 6
                                    else
                                        v42 = false
                                    end
                                else
                                    v42 = v21
                                end

                                if v42 then
                                    v43 = if typeof(p4) == "Vector3" then p4 else p4.Position
                                    v31 = v43
                                    v13 = v43
                                    v44 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
                                    v32 = p2:computePathBetweenPoints(v4, v44, v43)
                                    v15 = v32

                                    if #v32 > 1 then
                                        n1 = 1
                                        v34 = 1
                                    else
                                        n1 = 0
                                        v34 = 0
                                    end

                                    v38 = v6

                                    if not v38 then
                                        v38 = #v32

                                        if v38 == 0 then
                                            v8 = true
                                            v38 = t4
                                            v38.onBlocked:Fire()
                                        end
                                    end
                                else
                                    v32 = v14
                                    v34 = v23
                                    v31 = v12
                                end

                                v23 = v34
                                v12 = v31
                                v14 = v32
                                continue
                            end

                            v8 = true
                            t4.onBlocked:Fire()
                            break
                        end

                        local v36 = p5

                        if p5 == nil then
                            v36 = 16
                        end

                        v22 = Magnitude / v36

                        local v52 = p6

                        if p6 ~= nil then
                            v52 = p6.easingStyle
                        end

                        if v52 == nil then
                            v52 = Enum.EasingStyle.Linear
                        end

                        local v53 = p6

                        if p6 ~= nil then
                            v53 = p6.easingDirection
                        end

                        if v53 == nil then
                            v53 = Enum.EasingDirection.In
                        end

                        v41 = TweenInfo.new(v22, v52, v53)
                        v40 = {}

                        local v54 = v20.Position
                        local v55 = p3.Size.Y / 2

                        v40.Position = v54 + Vector3.new(0, v55, 0)
                        v37 = TweenService:Create(p3, v41, v40)
                        v9 = v37
                        v44 = p6

                        if p6 ~= nil then
                            v44 = p6.lookAt
                        end

                        if v44 then
                            v38 = (v21 or v20).Position
                            Position = v38.X
                            v39 = p3.Position.Y
                            v41 = v38.Z

                            local v56 = Vector3.new(Position, v39, v41)

                            if (v56 - p3.Position).Magnitude > 0.1 then
                                v56, Position = CFrame.lookAt(p3.Position, v56):ToOrientation()
                                X = TweenInfo.new(math.min(0.2, v22), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                                v54 = {}
                                v55 = math.deg(Position)
                                v54.Orientation = Vector3.new(0, v55, 0)
                                TweenService:Create(p3, X, v54):Play()
                            end
                        end

                        v37:Play()
                        v44 = n1 == #v15 - 1
                        task.wait(v22 * (v44 and 1 or 0.8))
                        v23 = n1 + 1
                        n1 = v23
                        Magnitude = p6

                        if p6 ~= nil then
                            Magnitude = p6.continuous
                        end

                        v21 = Magnitude ~= nil

                        if v21 then
                            if v23 >= 8 then
                                Magnitude = if typeof(p4) == "Vector3" then p4 else p4.Position
                                v42 = (Magnitude - v13).Magnitude >= 6
                            else
                                v42 = false
                            end
                        else
                            v42 = v21
                        end

                        if v42 then
                            v43 = if typeof(p4) == "Vector3" then p4 else p4.Position
                            v31 = v43
                            v13 = v43
                            v44 = if p3:IsA("BasePart") then p3.Position else p3:GetPivot().Position
                            v32 = p2:computePathBetweenPoints(v4, v44, v43)
                            v15 = v32

                            if #v32 > 1 then
                                n1 = 1
                                v34 = 1
                            else
                                n1 = 0
                                v34 = 0
                            end

                            v38 = v6

                            if not v38 then
                                v38 = #v32

                                if v38 == 0 then
                                    v8 = true
                                    v38 = t4
                                    v38.onBlocked:Fire()
                                end
                            end
                        else
                            v32 = v14
                            v34 = v23
                            v31 = v12
                        end
                    end

                    v33 = v24
                end
            else
                v22 = if typeof(p4) == "Vector3" then p4 else p4.Position
                v5:MoveTo(v22)
                task.wait(0.1)
                v34 = v23
                v31 = v12
                v32 = v14
                v33 = true
            end

            v24 = v33
            v23 = v34
            v12 = v31
            v14 = v32
        end

        v24 = v9

        if v24 ~= nil then
            v24:Cancel()
        end

        v4:Destroy()
    end)

    return t4
end

function self.computePathBetweenPoints(_, p10, p11, p12) -- line: 364
    local function v57() -- line: 365
        -- upvalues: p10 (copy), p11 (copy), p12 (copy)
        return p10:ComputeAsync(p11, p12)
    end

    if not pcall(v57) or p10.Status ~= Enum.PathStatus.Success then
        return {}
    end

    return p10:GetWaypoints()
end

return {
    PathfindingUtil = self
}
