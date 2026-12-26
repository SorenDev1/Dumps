-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Lighting, Players, RunService = services.CollectionService, services.Lighting, services.Players, services.RunService
local Workspace = services.Workspace
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "WorldModelHandler"
    end
})

self.__index = self

function self.new(...) -- line: 19
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 23
    -- upvalues: make (copy)
    p1.trackedDeepModels = {}
    p1.trackedShallowModels = {}
    p1.worldModel = make("WorldModel", {})
end

function self.cloneObjectDescendants(_, p3) -- line: 28
    local Descendants = p3:GetDescendants()
    local t4 = {}

    for v3, v4 in pairs(Descendants) do
        v4:SetAttribute("_cloneMatch", v3)
    end

    p3.Archivable = true

    local clone = p3:Clone()

    for _, descendant in ipairs(clone:GetDescendants()) do
        local _cloneMatch = descendant:GetAttribute("_cloneMatch")

        if _cloneMatch ~= 0 and _cloneMatch == _cloneMatch and _cloneMatch then
            local v5 = Descendants[_cloneMatch]

            if v5 then
                t4[v5] = descendant
                Descendants[_cloneMatch] = nil
                v5:SetAttribute("_cloneMatch", nil)
            end

            descendant:SetAttribute("_cloneMatch", nil)
        end
    end

    return {
        copy = clone,
        matches = t4
    }
end

function self.trackCharacter(p4, p5) -- line: 55
    -- upvalues: CollectionService (copy), Workspace (copy)
    local v6 = p4:cloneObjectDescendants(p5)
    local copy, matches = v6.copy, v6.matches

    CollectionService:RemoveTag(copy, "inventory-entity")

    for _, descendant in copy:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0
        end
    end

    local Animate = copy:FindFirstChild("Animate")

    if Animate then
        Animate:Destroy()
    end

    copy.Parent = p4.worldModel

    local t5 = {}

    for v7, v8 in matches do
        if v7:IsA("BasePart") and v8:IsA("BasePart") then
            v8.Anchored = true
            t5[v7] = v8
        end
    end

    p4.trackedDeepModels[copy] = t5
    p5.AncestryChanged:Connect(function() -- line: 78
        -- upvalues: p4 (copy), p5 (copy), copy (copy), Workspace (copy)
        if not p5:IsDescendantOf(Workspace) then
            copy:Destroy()
            p4.trackedDeepModels[copy] = nil
        end
    end)

    return copy
end

function self.addShallowModel(p6, p7) -- line: 86
    local clone = p7:Clone()

    p6.trackedShallowModels[p7] = clone
    clone.Parent = p6.worldModel
end

function self.updateWorldModel(p8, p9) -- line: 93
    local v9 = if p9 == nil then Vector3.new() else p9

    for _, v10 in p8.trackedDeepModels do
        for v11, v12 in v10 do
            v12.CFrame = v11.CFrame + v9
        end
    end

    for v13, v14 in p8.trackedShallowModels do
        v14:PivotTo(v13:GetPivot())
    end
end

local self2 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 114
        return "ModelSkybox"
    end,
    __index = self
})

self2.__index = self2

function self2.new(...) -- line: 120
    -- upvalues: self2 (copy)
    local self = setmetatable({}, self2)

    return self:constructor(...) or self
end

function self2.constructor(p10, p11, p12) -- line: 124
    -- upvalues: Maid (copy), make (copy), Lighting (copy), Players (copy), RunService (copy), Workspace (copy), self (copy)
    local v17 = p12 == nil or p12

    self.constructor(p10)
    p10.origin = p11
    p10.maid = Maid.new()
    p10.scale = 500
    p10.distance = 500
    p10.pos = Vector3.new()
    p10.pos = p11
    p10.currentCamera = Workspace.CurrentCamera
    p10.attachment = make("Attachment", {
        Parent = Workspace.Terrain
    })
    p10.billboardGui = make("BillboardGui", {
        ResetOnSpawn = false,
        Parent = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui"),
        Adornee = p10.attachment
    })
    p10.camera = make("Camera", {
        Parent = p10.billboardGui
    })
    p10.viewportFrame = make("ViewportFrame", {
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(200, 200, 200),
        LightColor = Color3.fromRGB(140, 140, 140),
        LightDirection = Lighting:GetSunDirection(),
        Size = UDim2.fromScale(1, 1),
        CurrentCamera = p10.camera,
        Parent = p10.billboardGui
    })
    p10.worldModel.Parent = p10.viewportFrame

    if v17 then
        p10.maid:GiveTask(p10.currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(function() -- line: 158
            -- upvalues: p10 (copy)
            p10:updateBillboardSize()
        end))
        p10:updateBillboardSize()
        p10.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 162
            -- upvalues: p10 (copy)
            p10:update()
        end))
    end

    p10.maid:GiveTask(function() -- line: 166
        -- upvalues: p10 (copy)
        p10.attachment:Destroy()
        p10.billboardGui:Destroy()
        p10.camera:Destroy()
        p10.viewportFrame:Destroy()
        p10.worldModel:Destroy()
    end)
end

function self2.update(p13) -- line: 174
    local v18 = p13.pos - p13.origin
    local v19 = p13.pos + p13.currentCamera.CFrame.Position / p13.scale
    local _CFrame = p13.currentCamera.CFrame
    local v20 = CFrame.new(0, 0, -p13.distance)

    p13.attachment.WorldCFrame = _CFrame * v20
    p13.camera.CFrame = CFrame.fromMatrix(v19, p13.currentCamera.CFrame.RightVector, p13.currentCamera.CFrame.UpVector)
    p13.camera.FieldOfView = p13.currentCamera.FieldOfView
    p13:updateWorldModel(v18)
end

function self2.updateBillboardSize(p14) -- line: 190
    p14.billboardGui.Size = UDim2.fromOffset(p14.currentCamera.ViewportSize.X, p14.currentCamera.ViewportSize.Y)
end

function self2.destroy(p15) -- line: 193
    p15.maid:Destroy()
end

local self3 = setmetatable({}, {
    __tostring = function() -- __tostring | line: 201
        return "ModelBillboard"
    end,
    __index = self2
})

self3.__index = self3

function self3.new(...) -- line: 207
    -- upvalues: self3 (copy)
    local self = setmetatable({}, self3)

    return self:constructor(...) or self
end

function self3.constructor(p16, p17, p18, p19) -- line: 211
    -- upvalues: RunService (copy), self2 (copy)
    self2.constructor(p16, Vector3.new(), false)
    p16:trackCharacter(p17)
    p16.billboardGui.Size = UDim2.new(0.4, 0, 0.4, 0)
    p16.billboardGui.SizeOffset = Vector2.new(0, 0.4)
    p16.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 216
        -- upvalues: p16 (copy), p17 (copy), p18 (copy), p19 (copy)
        local v24 = p18 + (p17:GetPivot().Position - p19) * 0.01
        local v25 = p16.currentCamera.CFrame.LookVector * -1

        p16.attachment.CFrame = CFrame.new(v24 + Vector3.new(0, 0, 0))

        local _CFrame = CFrame
        local v26 = v25 * 10

        p16.camera.CFrame = _CFrame.lookAt(v24 + v26, v24)
        p16.camera.FieldOfView = p16.currentCamera.FieldOfView
        p16:updateWorldModel(v24 - p17:GetPivot().Position)
    end))
end

return {
    WorldModelHandler = self,
    ModelSkybox = self2,
    ModelBillboard = self3
}
