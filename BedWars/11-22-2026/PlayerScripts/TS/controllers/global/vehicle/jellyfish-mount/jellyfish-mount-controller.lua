-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players = services.CollectionService, services.Players
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local VehicleType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "vehicle", "vehicle-type").VehicleType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 17
        return "JellyfishMountController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 23
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 27
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JellyfishMountController"
end

function self.KnitStart(p2) -- line: 31
    -- upvalues: CollectionService (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), VehicleType (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.StartConsuming:connect(function(p3) -- line: 33
        -- upvalues: Players (copy), ItemType (copy)
        if p3.itemType ~= ItemType.JELLYFISH_MOUNT_DEPLOY or p3:isCancelled() then
            return nil
        end

        if Players.LocalPlayer:GetAttribute("IsInVehicle") == true then
            p3:setCancelled(true)
        end
    end)
    CollectionService:GetInstanceAddedSignal(VehicleType.JELLYFISH_MOUNT):Connect(function(p4) -- line: 44
        -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
        local v3 = p4:FindFirstChild("AnimationController") or Instance.new("AnimationController")

        v3.Parent = p4

        local Animator = Instance.new("Animator")

        Animator.Parent = v3

        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.JELLYFISH_MOUNT_IDLE))

        track:Play()
        p4.Destroying:Connect(function() -- line: 53
            -- upvalues: track (copy)
            track:Destroy()
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
