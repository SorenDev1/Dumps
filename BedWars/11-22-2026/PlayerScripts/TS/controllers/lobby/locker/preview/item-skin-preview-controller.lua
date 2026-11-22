-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local scaleModel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "scale-model", "out").scaleModel
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, Workspace = services.ReplicatedStorage, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 15
        return "ItemSkinPreviewController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 21
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 25
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "ItemSkinPreviewController"
end

function self.KnitStart(p2) -- line: 29
    -- upvalues: KnitController (copy)
    KnitController.KnitStart(p2)
end

function self.previewItemSkin(_, p4) -- line: 32
    -- upvalues: KnitClient (copy), Maid (copy), make (copy), scaleModel (copy), ReplicatedStorage (copy), Workspace (copy)
    local v3 = Maid.new()

    KnitClient.Controllers.LockerPreviewController:setPreviewAngle(CFrame.Angles(0, 0.6108652381980153, 0))

    local Items = ReplicatedStorage:FindFirstChild("Items")

    if Items ~= nil then
        Items = Items:FindFirstChild(p4)
    end

    if Items then
        local clone = Items:Clone()
        local Handle = clone:FindFirstChild("Handle")

        if Handle then
            local v4 = make("Model", {
                Children = { clone }
            })
            local v5 = Vector3.new(0, select(2, v4:GetBoundingBox()).Y, 0)
            local v6 = make("Part", {
                Name = "ItemSkinPivot",
                Anchored = true,
                Transparency = 1,
                Parent = Workspace,
                CFrame = CFrame.new(Handle:GetPivot() * v5)
            })

            v4.Parent = v6
            v4:PivotTo(CFrame.new(Handle:GetPivot() * v5) * CFrame.Angles(0.6981317007977318, 0, 0))
            scaleModel(v4, 1.5)
            v3:GiveTask(v6)
            v3:GiveTask(clone)
        end
    end

    return v3
end

KnitClient.CreateController(self.new())

return nil
