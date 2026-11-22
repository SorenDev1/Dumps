-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local StatusEffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-util").StatusEffectUtil
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "SnowConeStatusEffectController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SnowConeStatusEffectController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: BlockEngine (copy), AudioManager (copy), SyncEventPriority (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), BalanceFile (copy), ItemType (copy), GameSound (copy), StatusEffectType (copy), StatusEffectUtil (copy), EffectUtil (copy)
    KnitController.KnitStart(p2)
    ClientSyncEvents.ProjectileLaunched:connect(function(p3) -- line: 40
        -- upvalues: make (copy), ReplicatedStorage (copy), Workspace (copy), BalanceFile (copy), StatusEffectType (copy), StatusEffectUtil (copy)
        if not p3.shooter or StatusEffectUtil:getStacks(p3.shooter, StatusEffectType.SNOW_CONE) < BalanceFile.SNOW_CONE_ARROW_COST then
            return nil
        end

        local Handle = p3.projectile:FindFirstChild("Handle")
        local v3 = if Handle == nil then Handle else Handle:FindFirstChild("Trail")

        if v3 ~= nil then
            v3:Destroy()
        end

        local v6 = make("Trail", {
            FaceCamera = true,
            LightInfluence = 0,
            Lifetime = 0.35,
            Brightness = 5,
            Attachment0 = make("Attachment", {
                Position = Vector3.new(0, 0, 0),
                Parent = Handle
            }),
            Attachment1 = make("Attachment", {
                Position = Vector3.new(0, 0.2, 0),
                Parent = Handle
            }),
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(108, 168, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(108, 168, 255))
            }),
            WidthScale = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0),
                NumberSequenceKeypoint.new(0.5, 1),
                NumberSequenceKeypoint.new(1, 0)
            }),
            Transparency = NumberSequence.new(0.5),
            Parent = Workspace
        })
        local clone = ReplicatedStorage.Assets.Effects.Snowflake:Clone()

        clone.Parent = Handle
        clone.Enabled = true
        clone.Rate = 10

        if Handle ~= nil then
            Handle.Destroying:Connect(function() -- line: 83
                -- upvalues: v6 (copy), clone (copy)
                clone.Enabled = false
                task.delay(3, function() -- line: 85
                    -- upvalues: v6 (copy), clone (copy)
                    v6:Destroy()
                    clone:Destroy()
                end)
            end)
        end
    end)
    ClientSyncEvents.DamageBlock:setPriority(SyncEventPriority.MONITOR):connect(function(p4) -- line: 92
        -- upvalues: BlockEngine (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), BalanceFile (copy), StatusEffectType (copy), StatusEffectUtil (copy), EffectUtil (copy)
        if p4:isCancelled() then
            return nil
        end

        local Character = Players.LocalPlayer.Character

        if not Character then
            return nil
        end

        if StatusEffectUtil:getStacks(Character, StatusEffectType.SNOW_CONE) >= BalanceFile.SNOW_CONE_BLOCK_COST then
            task.spawn(function() -- line: 101
                -- upvalues: p4 (copy), BlockEngine (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
                local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

                clone.Parent = Workspace
                clone.Position = BlockEngine:getWorldPosition(p4.blockPosition)
                EffectUtil:playEffects({
                    clone
                }, nil, {
                    destroyAfterSec = 2,
                    particleMultiplier = 0.5,
                    sizeMultiplier = 0.7
                })
            end)
        end
    end)
    ClientSyncEvents.LocalProjectileImpact:connect(function(p5) -- line: 113
        -- upvalues: Players (copy), ReplicatedStorage (copy), Workspace (copy), StatusEffectType (copy), StatusEffectUtil (copy), EffectUtil (copy)
        if p5.projectile.Name ~= "arrow" then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId((p5.projectile:GetAttribute("ProjectileShooter")))

        if not PlayerByUserId then
            return nil
        end

        local v7 = StatusEffectUtil:getActive(PlayerByUserId.Character, StatusEffectType.SNOW_CONE)

        if v7 ~= nil then
            v7 = v7.stacks
        end

        if v7 == nil then
            v7 = false
        end

        if v7 == 0 or v7 ~= v7 or not v7 then
            return
        end

        p5.projectile:SetAttribute("IgnoreDefaultImpactEffect", true)

        local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()

        clone.Position = p5.hitPosition
        clone.Parent = Workspace
        task.spawn(function() -- line: 136
            -- upvalues: clone (copy), EffectUtil (copy)
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                sizeMultiplier = 0.5,
                destroyAfterSec = 1.5
            })
        end)
    end)
    ClientSyncEvents.ItemConsumed:connect(function(p6) -- line: 144
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
        local t4 = {
            ItemType.SNOW_CONE,
            ItemType.LUCKY_SNOW_CONE
        }
        local itemType = p6.itemType

        if table.find(t4, itemType) == nil then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.SnowBlast:Clone()
        local PrimaryPart = p6.entity:getInstance().PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        if not PrimaryPart then
            return nil
        end

        clone.Position = PrimaryPart
        clone.Parent = p6.entity:getInstance().PrimaryPart
        task.spawn(function() -- line: 161
            -- upvalues: clone (copy), PrimaryPart (ref), AudioManager (copy), GameSound (copy), EffectUtil (copy)
            AudioManager:playAudio(GameSound.SNOW_CONE_MACHINE_MAKING_FINISH, {
                position = PrimaryPart
            })
            EffectUtil:playEffects(clone:GetChildren(), nil, {
                destroyAfterSec = 1.5
            })
            task.delay(1.5, function() -- line: 168
                -- upvalues: clone (copy)
                clone:Destroy()
            end)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
