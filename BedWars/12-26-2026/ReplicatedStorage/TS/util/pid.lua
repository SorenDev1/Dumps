-- https://lua.expert

local CollectionService = game:GetService("CollectionService")
local RunService = game:GetService("RunService")
local t1 = {}

t1.__index = t1

function t1.new(p1, p2, p3, p4, p5) -- line: 29
    -- upvalues: t1 (copy)
    local self = setmetatable({}, t1)

    self._min = p1
    self._max = p2
    self._kp = p3
    self._kd = p4
    self._ki = p5
    self._preError = 0
    self._integral = 0

    return self
end

function t1:Reset() -- line: 42
    self._preError = 0
    self._integral = 0
end

function t1:Calculate(p8, p9, p10) -- line: 48
    local v2 = p9 - p10
    local v3 = self._kp * v2

    self._integral += v2 * p8

    local v4 = self._ki * self._integral
    local v5 = (v2 - self._preError) / p8
    local v6 = self._kd * v5
    local v8 = math.clamp(v3 + v4 + v6, self._min, self._max)

    self._preError = v2

    if self._out then
        self._out.Value = v8
    end

    return v8
end

function t1:SetMinMax(p12, p13) -- line: 66
    self._min = p12
    self._max = p13
end

function t1:Debug(p15, p16) -- line: 71
    -- upvalues: CollectionService (copy), RunService (copy)
    if not self._debug and RunService:IsStudio() then
        local Folder = Instance.new("Folder")

        Folder.Name = p15

        local function createDebug(p17, p18) -- line: 77
            -- upvalues: self (copy), Folder (copy)
            local NumberValue = Instance.new("NumberValue")

            NumberValue.Name = p18
            NumberValue.Value = self[p17]
            NumberValue.Parent = Folder
            NumberValue.Changed:Connect(function() -- line: 82
                -- upvalues: p17 (copy), NumberValue (copy), self (copy)
                self[p17] = NumberValue.Value
                self:Reset()
            end)
        end

        local NumberValue = Instance.new("NumberValue")

        NumberValue.Name = "Min"
        NumberValue.Value = self._min
        NumberValue.Parent = Folder

        local Changed = NumberValue.Changed
        local v9 = "_min"

        Changed:Connect(function() -- line: 82
            -- upvalues: self (copy), NumberValue (copy), v9 (copy)
            self[v9] = NumberValue.Value
            self:Reset()
        end)

        local NumberValue2 = Instance.new("NumberValue")

        NumberValue2.Name = "Max"
        NumberValue2.Value = self._max
        NumberValue2.Parent = Folder

        local Changed2 = NumberValue2.Changed
        local v10 = "_max"

        Changed2:Connect(function() -- line: 82
            -- upvalues: self (copy), NumberValue2 (copy), v10 (copy)
            self[v10] = NumberValue2.Value
            self:Reset()
        end)

        local NumberValue3 = Instance.new("NumberValue")

        NumberValue3.Name = "KP"
        NumberValue3.Value = self._kp
        NumberValue3.Parent = Folder

        local Changed3 = NumberValue3.Changed
        local v11 = "_kp"

        Changed3:Connect(function() -- line: 82
            -- upvalues: self (copy), NumberValue3 (copy), v11 (copy)
            self[v11] = NumberValue3.Value
            self:Reset()
        end)

        local NumberValue4 = Instance.new("NumberValue")

        NumberValue4.Name = "KI"
        NumberValue4.Value = self._ki
        NumberValue4.Parent = Folder

        local Changed4 = NumberValue4.Changed
        local v12 = "_ki"

        Changed4:Connect(function() -- line: 82
            -- upvalues: self (copy), NumberValue4 (copy), v12 (copy)
            self[v12] = NumberValue4.Value
            self:Reset()
        end)

        local NumberValue5 = Instance.new("NumberValue")

        NumberValue5.Name = "KD"
        NumberValue5.Value = self._kd
        NumberValue5.Parent = Folder

        local Changed5 = NumberValue5.Changed
        local v13 = "_kd"

        Changed5:Connect(function() -- line: 82
            -- upvalues: self (copy), NumberValue5 (copy), v13 (copy)
            self[v13] = NumberValue5.Value
            self:Reset()
        end)

        local NumberValue6 = Instance.new("NumberValue")

        NumberValue6.Name = "Output"
        NumberValue6.Value = 0
        NumberValue6.Parent = Folder
        self._out = NumberValue6
        self._debug = Folder
        CollectionService:AddTag(Folder, "__pidebug__")
        Folder.Parent = p16
    end
end

function t1:Destroy() -- line: 109
    if self._debug then
        self._debug:Destroy()
    end
end

return t1
