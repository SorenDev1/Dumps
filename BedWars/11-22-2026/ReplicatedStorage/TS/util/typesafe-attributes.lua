-- https://lua.expert

local function getAttributeValueBase(p1, p2) -- line: 2
    local Attributes = p1:FindFirstChild("Attributes")

    if Attributes ~= nil then
        Attributes = Attributes:FindFirstChild(p2.Name)
    end

    return if Attributes and Attributes:IsA("ValueBase") then Attributes else nil
end

local function GetAttribute(p3, p4) -- line: 13
    local Attribute = p3:GetAttribute(p4.Name)
    local v1, v2

    if Attribute == 0 then
        v2 = false
    elseif Attribute ~= Attribute or Attribute == "" then
        v2 = false
    elseif Attribute then
        v1 = Attribute
        v2 = true
    else
        v2 = false
    end

    if not v2 then
        local Attributes = p3:FindFirstChild("Attributes")

        if Attributes ~= nil then
            Attributes = Attributes:FindFirstChild(p4.Name)
        end

        if not (Attributes and Attributes:IsA("ValueBase")) then
            Attributes = nil
        end

        v1 = if Attributes then Attributes.Value else Attribute
    end

    if not p4.Guard(v1) then
        error("Invalid type (" .. typeof(v1) .. ") for attribute " .. p4.Name)
    end

    return v1
end

local function SetAttribute(p5, p6, p7) -- line: 29
    if not p6.Guard(p7) then
        error(tostring(p7) .. " (" .. typeof(p7) .. ") for attribute " .. p6.Name .. " is incorrect type")
    end

    p5:SetAttribute(p6.Name, p7)
end

local function GetAttributeChangedSignal(p8, p9, p10) -- line: 37
    -- upvalues: GetAttribute (copy)
    local function handleNewValue(p11) -- line: 38
        -- upvalues: p9 (copy), p10 (copy)
        if not p9.Guard(p11) then
            error("Invalid type (" .. typeof(p11) .. ") for attribute " .. p9.Name)
        end

        p10(p11)
    end

    local Attributes = p8:FindFirstChild("Attributes")

    if Attributes ~= nil then
        Attributes = Attributes:FindFirstChild(p9.Name)
    end

    if not (Attributes and Attributes:IsA("ValueBase")) then
        Attributes = nil
    end

    if Attributes then
        return Attributes.Changed:Connect(handleNewValue)
    end

    return p8:GetAttributeChangedSignal(p9.Name):Connect(function() -- line: 49
        -- upvalues: p8 (copy), p9 (copy), p10 (copy), GetAttribute (copy)
        local v3 = GetAttribute(p8, p9)

        if not p9.Guard(v3) then
            error("Invalid type (" .. typeof(v3) .. ") for attribute " .. p9.Name)
        end

        p10(v3)
    end)
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 58
        return "Attribute"
    end
})

self.__index = self

function self.new(...) -- line: 63
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p12, p13, p14) -- line: 67
    p12.Name = p13
    p12.Guard = p14
end

return {
    GetAttribute = GetAttribute,
    SetAttribute = SetAttribute,
    GetAttributeChangedSignal = GetAttributeChangedSignal,
    Attribute = self
}
