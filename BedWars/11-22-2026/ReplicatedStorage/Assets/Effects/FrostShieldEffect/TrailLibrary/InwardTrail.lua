-- https://lua.expert

local RunService = game:GetService("RunService")
local Bezier = require(script.Bezier)
local t1 = {}

local function RandomNumber(p1, p2) -- line: 7
    return Random.new():NextNumber(p1, p2)
end

local t2 = {
    easeOutQuint = function(p3) -- easeOutQuint | line: 14
        return 1 - math.pow(1 - p3, 5)
    end,
    easeOutCubic = function(p4) -- easeOutCubic | line: 18
        return 1 - math.pow(1 - p4, 3)
    end,
    Linear = function(p5) -- Linear | line: 22
        return p5
    end
}

function t1.Init(_, p7, p8) -- line: 27
    -- upvalues: RunService (copy), Bezier (copy), RandomNumber (copy), t2 (copy)
    local StartPoint, EndPoint = p7.StartPoint, p7.EndPoint
    local v3 = p8.Duration or 0.3
    local _ = p8.Radius or 15
    local v4 = p8.Offset or 15
    local v5 = p8.Interval or 0.1
    local v6 = p8.Count or 1
    local v7 = p8.CurveOffset or 14
    local v8 = p8.BaseProjectile or script.BaseProjectile
    local v9 = p8.Easing or "Linear"

    for _ = 1, v6 do
        local connection = nil
        local elapsed = os.clock()
        local v10 = -v7
        local v11 = Random.new():NextNumber(v10, v7)
        local v12 = -v7
        local v15 = Vector3.new(v11, Random.new():NextNumber(v12, v7), RandomNumber(-v7, v7))

        if not v15 then
            v15 = Vector3.new(Random.new():NextNumber(-15, 15), Random.new():NextNumber(-5, 10), RandomNumber(-15, 15))
        end

        local v18 = -v4
        local v19 = Random.new():NextNumber(v18, v4)
        local v20 = -v4
        local v23 = Vector3.new(v19, Random.new():NextNumber(v20, v4), RandomNumber(-v4, v4))
        local v24 = if typeof(EndPoint) == "Vector3" then EndPoint elseif EndPoint:IsA("BasePart") then EndPoint.Position else nil
        local v25 = StartPoint or v24 + v23
        local clone = v8:Clone()

        clone.Position = v25
        clone.Trail.Enabled = true
        clone.Parent = workspace
        connection = RunService.RenderStepped:Connect(function(_) -- line: 63
            -- upvalues: EndPoint (copy), v3 (copy), v9 (copy), connection (ref), elapsed (copy), v15 (ref), clone (copy), v25 (copy), Bezier (copy), t2 (copy)
            local v26 = (os.clock() - elapsed) / v3

            if t2[v9] then
                v26 = t2[v9](v26)
            end

            local v27 = if typeof(EndPoint) == "Vector3" then EndPoint elseif EndPoint:IsA("BasePart") then EndPoint.Position else nil
            local v28 = v25:Lerp(v27, 0.45) + v15
            local v29 = Bezier.QuadBezier(v26, v25, v28, v27)

            if not (v26 >= 1) then
                clone.Position = v29

                return
            end

            clone.Position = v27
            task.delay(clone.Trail.Lifetime, function() -- line: 80
                -- upvalues: clone (copy)
                clone.Trail.Enabled = false
                clone:Destroy()
            end)
            connection:Disconnect()
        end)
        task.wait(v5)
    end
end

return t1
