-- https://lua.expert

local Workspace = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib")).import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 7
        return "QuickCastBulletPool"
    end
})

self.__index = self

function self.new(...) -- line: 12
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, p2, p3) -- line: 16
    -- upvalues: Workspace (copy)
    local v3 = if p3 == nil then 50 else p3

    p1.available = {}
    p1.template = p2
    p1.folder = Instance.new("Folder")
    p1.folder.Name = "ModelPool_" .. p2.Name
    p1.folder.Parent = Workspace

    local n1 = 0
    local v4 = false

    while true do
        if v4 then
            n1 += 1
        else
            v4 = true
        end

        if n1 < v3 then
            p1:createModel()
            continue
        end

        break
    end
end

function self.createModel(p4) -- line: 42
    local clone = p4.template:Clone()

    clone:PivotTo(CFrame.new(0, -2000, 0))
    clone.Parent = p4.folder
    table.insert(p4.available, clone)

    if not clone.PrimaryPart then
        assert(clone.PrimaryPart, "Primary part missing on projectile " .. clone.Name)
    end

    clone.PrimaryPart.Anchored = true

    local PrimaryPart = clone.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChildOfClass("Trail")
    end

    if PrimaryPart then
        PrimaryPart.Enabled = false
    end

    return clone
end

function self.getModel(p5) -- line: 64
    local available = p5.available
    local v6 = #available
    local v7 = available[v6]

    available[v6] = nil

    if v7 == nil then
        v7 = p5:createModel()
    end

    local PrimaryPart = v7.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChildOfClass("Trail")
    end

    if PrimaryPart then
        PrimaryPart.Enabled = true
    end

    return v7
end

function self.returnModel(p6, p7) -- line: 86
    p7:PivotTo(CFrame.new(0, -2000, 0))
    p7.Parent = p6.folder

    local PrimaryPart = p7.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart:FindFirstChildOfClass("Trail")
    end

    if PrimaryPart then
        PrimaryPart.Enabled = false
    end

    table.insert(p6.available, p7)
end

return {
    QuickCastBulletPool = self
}
