-- https://lua.expert

local t1 = {}

t1.__index = t1

function B(p1, p2, p3) -- line: 20
    local function fact(p4) -- line: 23
        -- upvalues: fact (copy)
        if p4 == 0 then
            return 1
        end

        return p4 * fact(p4 - 1)
    end

    local v1 = if p1 == 0 then 1 else p1 * fact(p1 - 1)
    local v2 = if p2 == 0 then 1 else p2 * fact(p2 - 1)
    local v3 = p1 - p2

    return v1 / (v2 * (if v3 == 0 then 1 else v3 * fact(v3 - 1))) * p3 ^ p2 * (1 - p3) ^ (p1 - p2)
end

function t1.new(...) -- line: 38
    -- upvalues: t1 (copy)
    local self = setmetatable({}, t1)
    local t3 = { ... }

    self.Points = {}
    self.LengthIterations = 1000
    self.LengthIndeces = {}
    self.Length = 0
    self._connections = {}

    for _, v5 in pairs(t3) do
        if typeof(v5) == "Vector3" or typeof(v5) == "Instance" and v5:IsA("BasePart") then
            self:AddBezierPoint(v5)
        else
            error("The Bezier.new() constructor only takes in Vector3s and BaseParts as inputs!")
        end
    end

    return self
end

function t1:AddBezierPoint(p6, p7) -- line: 70
    if p6 and typeof(p6) == "Instance" and p6:IsA("BasePart") then
        local t4 = {
            Type = typeof(p6) == "Vector3" and "StaicPoint" or "BasePartPoint",
            Point = p6
        }

        if t4.Type == "BasePartPoint" then
            local connection = p6.Changed:Connect(function(p8) -- line: 84
                -- upvalues: self (copy)
                if p8 == "Position" then
                    self:UpdateLength()
                end
            end)
            local connection2 = p6.AncestryChanged:Connect(function(_, p10) -- line: 91
                -- upvalues: self (copy), t4 (copy), connection (copy)
                if p10 ~= nil then
                    return
                end

                local v6 = table.find(self.Points, t4)

                if v6 then
                    table.remove(self.Points, v6)
                end

                connection:Disconnect()
                connection:Disconnect()
            end)

            if not self._connections[p6] then
                self._connections[p6] = {}
            end

            table.insert(self._connections[p6], connection)
            table.insert(self._connections[p6], connection2)
        end

        local v9 = if p7 then type(p7) == "number" else nil

        if not p7 or not v9 then
            if p7 then
                if type(p7) ~= "number" then
                    error("Bezier:AddBezierPoint() only accepts an integer as the second argument!")
                end
            else
                table.insert(self.Points, t4)
            end
        else
            table.insert(self.Points, p7, t4)
        end

        self:UpdateLength()
    elseif typeof(p6) == "Vector3" then
        local t5 = {
            Type = typeof(p6) == "Vector3" and "StaicPoint" or "BasePartPoint",
            Point = p6
        }

        if t5.Type == "BasePartPoint" then
            local connection = p6.Changed:Connect(function(p11) -- line: 84
                -- upvalues: self (copy)
                if p11 == "Position" then
                    self:UpdateLength()
                end
            end)
            local connection2 = p6.AncestryChanged:Connect(function(_, p13) -- line: 91
                -- upvalues: self (copy), t5 (copy), connection (copy)
                if p13 ~= nil then
                    return
                end

                local v10 = table.find(self.Points, t5)

                if v10 then
                    table.remove(self.Points, v10)
                end

                connection:Disconnect()
                connection:Disconnect()
            end)

            if not self._connections[p6] then
                self._connections[p6] = {}
            end

            table.insert(self._connections[p6], connection)
            table.insert(self._connections[p6], connection2)
        end

        if p7 then
            if type(p7) == "number" then
                table.insert(self.Points, p7, t5)
            elseif type(p7) ~= "number" then
                error("Bezier:AddBezierPoint() only accepts an integer as the second argument!")
            end
        else
            table.insert(self.Points, t5)
        end

        self:UpdateLength()
    else
        error("Bezier:AddBezierPoint() only accepts a Vector3 or BasePart as the first argument!")
    end
end

function t1:ChangeBezierPoint(p15, p16) -- line: 137
    if type(p15) ~= "number" then
        error("Bezier:ChangeBezierPoint() only accepts a number index as the first argument!")
    end

    if (not p16 or typeof(p16) ~= "Instance" or not p16:IsA("BasePart")) and typeof(p16) ~= "Vector3" then
        error("Bezier:ChangeBezierPoint() only accepts a Vector3 or BasePart as the second argument!")

        return
    end

    local v13 = self.Points[p15]

    if v13 then
        v13.Type = typeof(p16) == "Vector3" and "StaicPoint" or "BasePartPoint"
        v13.Point = p16
        self:UpdateLength()

        return
    end

    error("Did not find BezierPoint at index " .. tostring(p15))
end

function t1:GetAllPoints() -- line: 171
    local v14 = #self.Points
    local t6 = {}

    for i = 1, v14 do
        table.insert(t6, self:GetPoint(i))
    end

    return t6
end

function t1:GetPoint(p19) -- line: 189
    local Points = self.Points

    if Points[p19] then
        return typeof(Points[p19].Point) == "Vector3" and Points[p19].Point or Points[p19].Point.Position
    end

    error("Did not find a BezierPoint at index " .. tostring(p19) .. "!")
end

function t1:RemoveBezierPoint(p21) -- line: 202
    if self.Points[p21] then
        local v15 = table.remove(self.Points, p21)

        if typeof(v15.Point) == "Instance" and v15.Point:IsA("BasePart") then
            for _, v16 in pairs(self._connections[v15.Point]) do
                if v16.Connected then
                    v16:Disconnect()
                end
            end

            self._connections[v15.Point] = nil
        end

        self:UpdateLength()
    end
end

function t1:UpdateLength() -- line: 225
    local AllPoints = self:GetAllPoints()
    local LengthIterations = self.LengthIterations

    if #AllPoints < 2 then
        return 0, {
            { 0, 0, 0 },
            { 0, 0, 0 }
        }
    end

    local t7 = {}
    local n1 = 0

    for i = 1, LengthIterations do
        local v17 = self:CalculateDerivativeAt((i - 1) / (LengthIterations - 1))

        n1 += v17.Magnitude * (1 / LengthIterations)
        table.insert(t7, {
            (i - 1) / (LengthIterations - 1),
            n1,
            v17
        })
    end

    self.Length = n1
    self.LengthIndeces = t7
end

function t1:CalculatePositionAt(p24) -- line: 251
    if type(p24) ~= "number" then
        error("Bezier:CalculatePositionAt() only accepts a number, got " .. tostring(p24) .. "!")
    end

    if #self.Points > 0 then
        local AllPoints = self:GetAllPoints()
        local v18 = #AllPoints
        local v19 = Vector3.new()

        for i = 1, v18 do
            local v20 = AllPoints[i]

            v19 += B(v18 - 1, i - 1, p24) * v20
        end

        return v19
    end

    error("Bezier:CalculatePositionAt() only works if there is at least 1 BezierPoint!")
end

function t1:CalculatePositionRelativeToLength(p26) -- line: 291
    if type(p26) ~= "number" then
        error("Bezier:CalculatePositionRelativeToLength() only accepts a number, got " .. tostring(p26) .. "!")
    end

    if #self.Points > 0 then
        local Length, LengthIndeces, _ = self.Length, self.LengthIndeces, self.LengthIterations

        if not (#self:GetAllPoints() > 1) then
            return self:CalculatePositionAt(0)
        end

        local v21 = Length * p26
        local v22, v23

        for v24, v25 in ipairs(LengthIndeces) do
            if v21 - v25[2] <= 0 or v24 == #LengthIndeces then
                v22 = v24
                v23 = v25
                break
            end

            v22 = nil
            v23 = nil
        end

        local v26, v27

        if LengthIndeces[v22 - 1] then
            v27 = self:CalculatePositionAt(LengthIndeces[v22 - 1][1])
            v26 = self:CalculatePositionAt(v23[1])
        else
            v27 = self:CalculatePositionAt(v23[1])
            v26 = self:CalculatePositionAt(LengthIndeces[v22 + 1][1])
        end

        local v28 = (v23[2] - v21) / (v26 - v27).Magnitude

        return v27 + (v26 - v27) * (1 - v28)
    end

    error("Bezier:CalculatePositionRelativeToLength() only works if there is at least 1 BezierPoint!")
end

function t1:CalculateDerivativeAt(p28) -- line: 357
    if type(p28) ~= "number" then
        error("Bezier:CalculateDerivativeAt() only accepts a number, got " .. tostring(p28) .. "!")
    end

    if #self.Points > 1 then
        local AllPoints = self:GetAllPoints()
        local v29 = #AllPoints
        local _ = v29 - 1
        local v30 = Vector3.new()

        for i = 1, v29 - 1 do
            local v31 = AllPoints[i + 1]
            local v32 = AllPoints[i]
            local v33 = (v29 - 1) * (v31 - v32)

            v30 += B(v29 - 2, i - 1, p28) * v33
        end

        return v30
    end

    error("Bezier:CalculateDerivativeAt() only works if there are at least 2 BezierPoints!")
end

function t1:CalculateDerivativeRelativeToLength(p30) -- line: 400
    if type(p30) ~= "number" then
        error("Bezier:CalculateDerivativeRelativeToLength() only accepts a number, got " .. tostring(p30) .. "!")
    end

    if #self.Points > 1 then
        local Length, LengthIndeces, _ = self.Length, self.LengthIndeces, self.LengthIterations

        self:GetAllPoints()

        local v34 = Length * p30
        local v35, v36

        for v37, v38 in ipairs(LengthIndeces) do
            if v34 - v38[2] <= 0 or v37 == #LengthIndeces then
                v35 = v37
                v36 = v38
                break
            end

            v35 = nil
            v36 = nil
        end

        local v39, v40

        if LengthIndeces[v35 - 1] then
            v40 = self:CalculateDerivativeAt(LengthIndeces[v35 - 1][1])
            v39 = self:CalculateDerivativeAt(v36[1])
        else
            v40 = self:CalculateDerivativeAt(v36[1])
            v39 = self:CalculateDerivativeAt(LengthIndeces[v35 + 1][1])
        end

        local v41 = (v36[2] - v34) / (v39 - v40).Magnitude

        return v40 + (v39 - v40) * (1 - v41)
    end

    error("Bezier:CalculateDerivativeRelativeToLength() only works if there are at least 2 BezierPoints!")
end

return t1
