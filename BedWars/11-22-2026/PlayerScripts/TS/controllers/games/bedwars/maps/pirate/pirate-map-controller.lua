-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local DeviceUtil, WatchCollectionTag = out.DeviceUtil, out.WatchCollectionTag
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local PirateMap = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "maps", "pirate", "pirate-map").PirateMap
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local MapKnitController = RuntimeLib.import(script, script.Parent.Parent, "map-knit-controller").MapKnitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 23
        return "PirateMapController"
    end,
    __index = MapKnitController
})

self.__index = self

function self.new(...) -- line: 29
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 33
    -- upvalues: PirateMap (copy), MapKnitController (copy)
    MapKnitController.constructor(p1, PirateMap.MAPS)
    p1.Name = "PirateMapController"
end

function self.onMapInit(p2) -- line: 37
    p2:decorateNpcs()
end

function self.onMatchStart(p3) -- line: 40
    -- upvalues: KnitClient2 (copy)
    KnitClient2.Controllers.PirateTreasureController:preloadAssets()
    p3:setupBarrels()
end

function self.setupBarrels(_) -- line: 44
    -- upvalues: DeviceUtil (copy), WatchCollectionTag (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), PirateMap (copy), default (copy)
    WatchCollectionTag("ExplosiveBarrel", function(p5) -- line: 45
        -- upvalues: DeviceUtil (copy), KnitClient2 (copy), Maid (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), PirateMap (copy), default (copy)
        local v3 = KnitClient2.Controllers.ProximityPromptController:createProximityPrompt({
            ActionText = "Pick Up",
            ObjectText = "Explosive Barrel",
            RequiresLineOfSight = false,
            HoldDuration = 1,
            Parent = p5,
            MaxActivationDistance = PirateMap.BarrelPromptMaxDistance,
            ClickablePrompt = DeviceUtil.isMobileControls()
        })
        local v4 = Maid.new()

        v3.PromptButtonHoldBegan:Connect(function(p6) -- line: 57
            -- upvalues: v4 (copy), KnitClient2 (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
            if p6 ~= Players.LocalPlayer or not p6.Character then
                return nil
            end

            local v5 = GameAnimationUtil:playAnimation(p6, AnimationType.OPEN_CRATE, {
                looped = true
            })
            local v6 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.OPEN_CRATE, {
                looped = true
            })

            v4:GiveTask(function() -- line: 71
                -- upvalues: v5 (copy), v6 (copy)
                if v5 ~= nil then
                    v5:Stop()
                end

                if v5 ~= nil then
                    v5:Destroy()
                end

                if v6 ~= nil then
                    v6:Stop()
                end

                if v6 ~= nil then
                    v6:Destroy()
                end
            end)
        end)
        v3.PromptButtonHoldEnded:Connect(function(p7) -- line: 90
            -- upvalues: v4 (copy), Players (copy)
            if p7 ~= Players.LocalPlayer then
                return nil
            end

            v4:DoCleaning()
        end)
        v3.Triggered:Connect(function(p8) -- line: 96
            -- upvalues: p5 (copy), AnimationType (copy), GameAnimationUtil (copy), default (copy)
            GameAnimationUtil:playAnimation(p8, AnimationType.TENNIS_RACKET_HIT)
            default.Client:Get("CollectGunpowderBarrel"):CallServer({
                barrelPos = p5.Position
            })
        end)
    end)
end

function self.decorateNpcs(_) -- line: 104
    -- upvalues: WatchCollectionTag (copy), ReplicatedStorage (copy), WeldUtil (copy)
    WatchCollectionTag("NpcModel", function(p10) -- line: 105
        -- upvalues: ReplicatedStorage (copy), WeldUtil (copy)
        task.delay(1, function() -- line: 107
            -- upvalues: p10 (copy), ReplicatedStorage (copy), WeldUtil (copy)
            local Humanoid = p10:FindFirstChildOfClass("Humanoid")

            if not Humanoid then
                return nil
            end

            Humanoid:AddAccessory((ReplicatedStorage.Assets.Misc.Parrot:Clone()))
            WeldUtil:weldCharacterAccessories(p10)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
