-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, TweenService, Workspace = services.ReplicatedStorage, services.TweenService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 16
        return "NewYearsLuckyBlockController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 22
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 26
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "NewYearsLuckyBlockController"
end

function self.KnitStart(p2) -- line: 30
    -- upvalues: WatchCollectionTag (copy), KnitClient (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), KnitController (copy), FireworkType (copy), default (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("NewYearsLuckyBlockSpawn", function(p3) -- line: 32
        -- upvalues: KnitClient (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), FireworkType (copy)
        local clone = ReplicatedStorage.Assets.Effects.NewYearsFireworkRocket:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(p3.blockPosition))
        TweenService:Create(clone, TweenInfo.new(1, Enum.EasingStyle.Exponential), {
            Transparency = 1,
            CFrame = CFrame.new(p3.fireworkPosition)
        }):Play()
        task.delay(1.5, function() -- line: 40
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        KnitClient.Controllers.FireworkController:playFireworkEffect(p3.fireworkPosition, FireworkType.NEW_YEARS, {
            sizeMultiplier = 0.7,
            volumeMultiplier = 0.25
        })
    end)
    WatchCollectionTag("NewYearsLuckyBlock", function(p4) -- line: 48
        -- upvalues: ReplicatedStorage (copy)
        for _, child in ReplicatedStorage.Assets.Effects.NewYearsLuckyBlockParticles:Clone():GetChildren() do
            if child:IsA("ParticleEmitter") then
                child.Parent = p4
                child.Enabled = true
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
