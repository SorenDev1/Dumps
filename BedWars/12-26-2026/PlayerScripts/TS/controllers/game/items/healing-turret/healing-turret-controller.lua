-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, TweenService = services.CollectionService, services.ReplicatedStorage, services.TweenService
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local ConquerorBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "conqueror-balance").ConquerorBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)
local v2 = TweenInfo.new(0.75, Enum.EasingStyle.Cubic, Enum.EasingDirection.InOut)

TweenInfo.new(1, Enum.EasingStyle.Bounce, Enum.EasingDirection.InOut)

local _, _ = ReplicatedStorage.Assets.Effects.BannerPoint, ReplicatedStorage.Assets.Effects.BannerConnection
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 30
        return "HealingTurretController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 36
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 40
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "HealingTurretController"
end

function self.KnitStart(p2) -- line: 44
    -- upvalues: CollectionService (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    CollectionService:GetInstanceAddedSignal("HealingTurret"):Connect(function(p3) -- line: 46
        -- upvalues: p2 (copy)
        p2:createRadius(p3)
    end)
end

function self.createRadius(_, p5) -- line: 50
    -- upvalues: make (copy), TweenService (copy), ConquerorBalance (copy), BLOCK_SIZE (copy), v1 (copy), v2 (copy)
    local v5 = Color3.fromRGB(112, 189, 92)
    local t4 = {
        Size = Vector3.new(0.2, 0, 0),
        Parent = p5
    }

    t4.CFrame = CFrame.new(p5.Position) - Vector3.new(0, BLOCK_SIZE / 2, 0)
    t4.Orientation = Vector3.new(0, 0, 90)
    t4.Shape = Enum.PartType.Cylinder
    t4.Color = v5
    t4.Transparency = 0
    t4.CastShadow = false
    t4.Material = Enum.Material.ForceField
    t4.Reflectance = 0
    t4.Anchored = true
    t4.CanCollide = false
    t4.CanTouch = false
    t4.CanQuery = false

    local v8 = make("Part", t4)
    local v9 = TweenService:Create(v8, v1, {
        Size = Vector3.new(0.2, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS)
    })

    v9:Play()

    local connection

    connection = v9.Completed:Connect(function() -- line: 77
        -- upvalues: v8 (copy), connection (ref), TweenService (copy), ConquerorBalance (copy), v2 (copy)
        TweenService:Create(v8, v2, {
            Size = Vector3.new(0.5, ConquerorBalance.CONQUEROR_FLAG_RADIUS, ConquerorBalance.CONQUEROR_FLAG_RADIUS),
            Position = Vector3.new(v8.Position.X, v8.Position.Y + 0.25 + 0.1, v8.Position.Z)
        }):Play()
        connection:Disconnect()
    end)

    return v8
end

KnitClient.CreateController(self.new())

return nil
