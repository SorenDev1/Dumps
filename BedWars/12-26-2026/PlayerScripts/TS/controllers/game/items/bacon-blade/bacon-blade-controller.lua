-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, HttpService, ReplicatedStorage, TweenService = services.Debris, services.HttpService, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BaconBladeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "bacon-blade-balance").BaconBladeBalance
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local t1 = {
    GameSound.BACON_BLADE_DRIP_1,
    GameSound.BACON_BLADE_DRIP_2,
    GameSound.BACON_BLADE_DRIP_3,
    GameSound.BACON_BLADE_DRIP_4,
    GameSound.BACON_BLADE_DRIP_5,
    GameSound.BACON_BLADE_DRIP_6
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 29
        return "BaconBladeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 35
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 39
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "BaconBladeController"
end

function self.KnitStart(p2) -- line: 43
    -- upvalues: KnitClient (copy), Workspace (copy), KnitController (copy), BaconBladeBalance (copy), ItemType (copy), default (copy), GameSound (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.BACON_BLADE, {
        sounds = {
            GameSound.BACON_BLADE_SWING_1,
            GameSound.BACON_BLADE_SWING_2,
            GameSound.BACON_BLADE_SWING_3,
            GameSound.BACON_BLADE_SWING_4,
            GameSound.BACON_BLADE_DRIP_1,
            GameSound.BACON_BLADE_DRIP_2,
            GameSound.BACON_BLADE_DRIP_3,
            GameSound.BACON_BLADE_DRIP_4,
            GameSound.BACON_BLADE_DRIP_5,
            GameSound.BACON_BLADE_DRIP_6,
            GameSound.BACON_BLADE_HIT_1,
            GameSound.BACON_BLADE_HIT_2,
            GameSound.BACON_BLADE_HIT_3,
            GameSound.BACON_BLADE_HIT_4
        }
    })
    default.Client:OnEvent("GreaseSpill", function(p3) -- line: 48
        -- upvalues: p2 (copy), Workspace (copy), BaconBladeBalance (copy)
        local v3 = Random.new(p3.seed)

        if p3.isDripping then
            local v4 = v3:NextNumber() * 3.141592653589793 * 2

            p2:launchGreaseSplash(p3.position, Vector3.new(math.cos(v4) * v3:NextNumber(10, 30), 0, math.sin(v4) * v3:NextNumber(10, 30)), BaconBladeBalance.GREASE_DURATION, v3, p3.playerHit, nil)
        else
            local v7 = v3:NextInteger(BaconBladeBalance.MIN_GREASE_ZONE_AMOUNT, BaconBladeBalance.MAX_GREASE_ZONE_AMOUNT)
            local n1 = 0
            local v8 = false

            while true do
                if v8 then
                    n1 += 1
                else
                    v8 = true
                end

                if n1 < v7 then
                    local v9 = v3:NextNumber() * 3.141592653589793 * 2

                    p2:launchGreaseSplash(p3.position + Vector3.new(0, 3, 0), Vector3.new(math.cos(v9) * v3:NextNumber(10, 30), v3:NextInteger(5, 20), math.sin(v9) * v3:NextNumber(10, 30)), p3.expirationTime - Workspace:GetServerTimeNow(), v3, p3.playerHit, nil)
                    continue
                end

                break
            end
        end
    end)
    default.Client:OnEvent("GreaseSpillEntity", function(p4) -- line: 78
        -- upvalues: p2 (copy), Workspace (copy), BaconBladeBalance (copy)
        local v14 = Random.new(p4.seed)
        local v15 = v14:NextInteger(BaconBladeBalance.MIN_GREASE_ZONE_AMOUNT, BaconBladeBalance.MAX_GREASE_ZONE_AMOUNT)
        local n2 = 0
        local v16 = false

        while true do
            if v16 then
                n2 += 1
            else
                v16 = true
            end

            if n2 < v15 then
                local v17 = v14:NextNumber() * 3.141592653589793 * 2

                p2:launchGreaseSplash(p4.position + Vector3.new(0, 3, 0), Vector3.new(math.cos(v17) * v14:NextNumber(10, 30), v14:NextInteger(5, 20), math.sin(v17) * v14:NextNumber(10, 30)), p4.expirationTime - Workspace:GetServerTimeNow(), v14, nil, p4.entityHit)
                continue
            end

            break
        end
    end)
end

self.greaseSpillInTween = RuntimeLib.async(function(_, p6, p7) -- line: 102
    -- upvalues: TweenService (copy)
    local v24 = TweenService:Create(p6, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = Vector3.new(p7, p6.Size.Y, p7)
    })

    v24:Play()
    v24.Completed:Wait()
end)
self.greaseSpillOutTween = RuntimeLib.async(function(_, p9, p10) -- line: 109
    -- upvalues: TweenService (copy)
    local v26 = TweenService:Create(p9, TweenInfo.new(p10, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
        Size = Vector3.new(0, 0, 0)
    })

    v26:Play()
    v26.Completed:Wait()
end)

function self.makeGreaseSlippery(_, p12, p13) -- line: 116
    p12.CanCollide = true
    p12.AssemblyLinearVelocity = Vector3.new(p13:NextNumber(-1, 1), p13:NextNumber(-1, 1), p13:NextNumber(-1, 1)) * 20
    p12.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 100, 0)
end

function self.launchGreaseSplash(p14, p15, p16, p17, p18, p19, p20) -- line: 121
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), Maid (copy), make (copy), Debris (copy), HttpService (copy), ReplicatedStorage (copy), BaconBladeBalance (copy), ProjectileUtil (copy), EntityUtil (copy)
    local v29 = p18
    local v30 = p18

    if p18 == nil then
        v30 = Random.new()
        v29 = v30
    end

    local v31 = v30:NextNumber(BaconBladeBalance.MIN_SPLASH_SIZE, BaconBladeBalance.MAX_SPLASH_SIZE)
    local v32 = p20 ~= nil
    local clone = ReplicatedStorage.Assets.Effects.GreasePart:Clone()

    clone.Anchored = false
    clone.Size = Vector3.new(v31, v31, v31)
    GameQueryUtil:setQueryIgnored(clone, true)

    local v33 = make("Model", {
        Children = { clone }
    })

    v33.PrimaryPart = clone

    local v34 = if p19 then EntityUtil:getEntity(p19) else nil

    ProjectileUtil.fireProjectile(v34, v33, "grease:" .. HttpService:GenerateGUID(false), p15, p16, 196.2, function(p21, p22) -- line: 140
        -- upvalues: v29 (ref), p14 (copy), p15 (copy), p17 (copy), v31 (copy), v33 (copy), BlockEngine (copy), Maid (copy)
        local v36 = BlockEngine:getHandlerRegistry():getHandler(p22.Name)

        if v36 then
            local v37

            for v38, v39 in (v36:getContainedPositions(p22)) do
                local _ = v38 - 1

                if (BlockEngine:getWorldPosition(v39) - p21).Magnitude <= 3.1 == true then
                    v37 = v39
                    break
                end

                v37 = nil
            end

            if v37 then
                local t6, t7

                for _, v40 in Enum.NormalId:GetEnumItems() do
                    if BlockEngine:getStore():getBlockAt(v37 + Vector3.FromNormalId(v40)) == nil then
                        local v41 = BlockEngine:getWorldPosition(v37) + Vector3.FromNormalId(v40) * 1.5
                        local Magnitude = (v41 - (p21 + (p15 - p21).Unit)).Magnitude

                        if t7 == nil or Magnitude < t7.distance then
                            t7 = {
                                surface = v40,
                                distance = Magnitude,
                                surfacePosition = v41
                            }
                            t6 = t7
                        end
                    end
                end

                task.spawn(function() -- line: 183
                    -- upvalues: p21 (copy), t6 (ref), v29 (ref), p14 (copy), p17 (copy), v31 (copy), Maid (copy)
                    if not t6 then
                        return
                    end

                    local v42 = Vector3.FromNormalId(t6.surface)
                    local X2 = if math.abs(v42.X) == 1 then t6.surfacePosition.X else p21.X
                    local Y2 = if math.abs(v42.Y) == 1 then t6.surfacePosition.Y else p21.Y
                    local Z2 = if math.abs(v42.Z) == 1 then t6.surfacePosition.Z else p21.Z
                    local v43 = Maid.new()
                    local v44 = p14:createGreaseSplashPart(Vector3.new(X2, Y2, Z2), v31, v42, v29)

                    v43:GiveTask(v44)
                    p14:makeGreaseSlippery(v44, v29)
                    p14:greaseSpillInTween(v44, v31 * 2):andThen(function() -- line: 194
                        -- upvalues: v43 (copy), v44 (copy), p14 (copy), p17 (copy)
                        p14:greaseSpillOutTween(v44, p17):expect()
                        v43:DoCleaning()
                    end)
                end)
            end
        end

        v33:Destroy()
    end, nil, nil, {
        playerCollisionDisabled = true,
        detectHitTerrain = true,
        collisionDisabled = v32
    })
    Debris:AddItem(v33, 10)
end

function self.createGreaseSplashPart(_, p24, p25, p26, p27) -- line: 211
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), t1 (copy)
    local v46 = if p27 == nil then Random.new() else p27
    local clone = ReplicatedStorage.Assets.Effects.GreasePart:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    AudioManager:playAudio(t1[v46:NextInteger(0, #t1 - 1) + 1], {
        rollOffMaxDistance = 150,
        position = p24,
        playbackSpeedMultiplier = v46:NextNumber(1, 1.5),
        category = AudioCategory.EFFECTS
    })
    clone.Size = Vector3.new(p25, v46:NextNumber(0.1, 1), p25)
    clone.CFrame = CFrame.lookAt(p24, p24 + p26) * CFrame.Angles(1.5707963267948966, 0, 0)
    clone.Parent = Workspace

    return clone
end

KnitClient.CreateController(self.new())

return nil
