-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, HttpService, ReplicatedStorage, TweenService = services.Debris, services.HttpService, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ProjectileUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "projectile-util").ProjectileUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local OilClientStatusEffectHandler = RuntimeLib.import(script, script.Parent.Parent.Parent, "status-effect", "handlers", "oil-client-status-effect-handler").OilClientStatusEffectHandler
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 33
        return "OilBlobController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 39
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 43
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "OilBlobController"
    p1.spillMap = {}
    p1.effectMaidMap = {}
    p1.oilMaidMap = {}
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient2 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), BLOCK_SIZE (copy), default (copy), GameSound (copy), StatusEffectType (copy), OilClientStatusEffectHandler (copy)
    KnitController.KnitStart(p2)
    KnitClient2.Controllers.StatusEffectController:setHandler(StatusEffectType.OIL_SPILLED, OilClientStatusEffectHandler)
    default.Client:OnEvent("OilSpill", function(p3) -- line: 53
        -- upvalues: p2 (copy), AudioCategory (copy), AudioManager (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), BLOCK_SIZE (copy), GameSound (copy)
        local v3 = Random.new(p3.seed)
        local radius = p3.radius
        local v4 = Maid.new()
        local v5 = p2:createOilSplashPart(p3.position + Vector3.new(0, 0.05, 0), 4, Vector3.new(0, 1, 0), v3, p3.fromPlayer)
        local OilExplosion = ReplicatedStorage.Assets.Effects.OilExplosion
        local v6

        if p3.fromPlayer then
            local v7 = p2:getSkinMeta(p3.fromPlayer)

            if v7 ~= nil then
                v7 = v7.oilMan

                if v7 ~= nil then
                    v7 = v7.oilExplosion
                end
            end

            v6 = v7 or OilExplosion

            local v8 = p2:getSkinMeta(p3.fromPlayer)

            if v8 ~= nil then
                v8 = v8.oilMan

                if v8 ~= nil then
                    v8 = v8.splashSound
                end
            end

            if v8 == nil then
                v8 = GameSound.GOO_SPLAT
            end

            AudioManager:playAudio(v8, {
                rollOffMaxDistance = 150,
                position = p3.position,
                category = AudioCategory.EFFECTS
            })
        else
            v6 = OilExplosion
        end

        local clone = v6:Clone()

        clone.Parent = Workspace
        clone:PivotTo(CFrame.new(p3.position))

        local v9 = radius / BLOCK_SIZE / 4

        for v10, descendant in (clone:GetDescendants()) do
            local _ = v10 - 1

            if descendant:IsA("ParticleEmitter") then
                descendant.Speed = NumberRange.new(descendant.Speed.Min * v9, descendant.Speed.Max * v9)
                descendant:Emit((math.ceil(30 * v9)))
            end
        end

        task.delay(1, function() -- line: 104
            -- upvalues: clone (copy)
            clone:Destroy()
        end)
        v4:GiveTask(v5)
        v4:GiveTask(function() -- line: 109
            -- upvalues: p3 (copy), p2 (copy)
            p2.spillMap[p3.seed] = nil
        end)
        p2.spillMap[p3.seed] = v5
        p2:oilSpillInTween(v5, radius):andThen(function() -- line: 118
            -- upvalues: p3 (copy), v5 (copy), p2 (copy), Workspace (copy)
            p2:oilSpillOutTween(v5, p3.expirationTime - Workspace:GetServerTimeNow())
        end)
        p2.oilMaidMap[v5] = v4
        task.delay(p3.expirationTime - Workspace:GetServerTimeNow(), function() -- line: 124
            -- upvalues: v4 (copy), v5 (copy), p2 (copy)
            v4:DoCleaning()
            p2.oilMaidMap[v5] = nil
        end)

        local v14 = v3:NextInteger(1, (math.max(2, (math.floor(radius / 2)))))
        local v15 = false
        local n1 = 0

        while true do
            if v15 then
                n1 += 1
            else
                v15 = true
            end

            if n1 < v14 then
                local v16 = v3:NextNumber() * 3.141592653589793 * 2

                p2:launchOilSplash(p3.position + Vector3.new(0, 3, 0), Vector3.new(math.cos(v16) * v3:NextNumber(30, 60), v3:NextInteger(15, 50), math.sin(v16) * v3:NextNumber(30, 60)), 1, v3, p3.fromPlayer)
                continue
            end

            break
        end
    end)
    default.Client:Get("OilFlame"):Connect(function(p4) -- line: 149
        -- upvalues: p2 (copy), ReplicatedStorage (copy), Workspace (copy)
        local v21 = p2.spillMap[p4.seed]

        if not v21 then
            return
        end

        for _, child in ReplicatedStorage.Assets.Effects.Burn:GetChildren() do
            local clone = child:Clone()

            clone.Parent = v21

            if clone:IsA("ParticleEmitter") then
                clone.Rate = 45
            end
        end

        p2:oilSpillOutTween(v21, p4.newExpireTime - Workspace:GetServerTimeNow()).Completed:Connect(function() -- line: 162
            -- upvalues: v21 (copy), p2 (copy)
            local v22 = p2.oilMaidMap[v21]

            if v22 ~= nil then
                v22:DoCleaning()
            end

            p2.oilMaidMap[v21] = nil
        end)
    end)
    ClientSyncEvents.StatusEffectAdded:connect(function(p5) -- line: 171
        -- upvalues: p2 (copy), Maid (copy), make (copy), ReplicatedStorage (copy), StatusEffectType (copy)
        if p5.statusEffect ~= StatusEffectType.OIL_SPILLED then
            return
        end

        local v23 = Maid.new()

        p2.effectMaidMap[p5.entityInstance] = v23

        local clone = ReplicatedStorage.Assets.Effects.OilStatus:Clone()

        clone.Parent = p5.entityInstance

        if p5.entityInstance.PrimaryPart then
            clone.Position = p5.entityInstance.PrimaryPart.Position
            make("WeldConstraint", {
                Part0 = clone,
                Part1 = p5.entityInstance.PrimaryPart,
                Parent = clone
            })
        end

        v23:GiveTask(clone)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p6) -- line: 190
        -- upvalues: p2 (copy), StatusEffectType (copy)
        if p6.statusEffect ~= StatusEffectType.OIL_SPILLED then
            return
        end

        local v24 = p2.effectMaidMap[p6.entityInstance]

        if v24 ~= nil then
            v24:DoCleaning()
        end

        p2.effectMaidMap[p6.entityInstance] = nil
    end)
end

self.oilSpillInTween = RuntimeLib.async(function(_, p8, p9) -- line: 204
    -- upvalues: TweenService (copy)
    local v27 = TweenService:Create(p8, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
        Size = Vector3.new(p9, p8.Size.Y, p9)
    })

    v27:Play()
    v27.Completed:Wait()
end)

function self.oilSpillOutTween(_, p11, p12) -- line: 211
    -- upvalues: TweenService (copy)
    local v28 = TweenService:Create(p11, TweenInfo.new(p12, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
        Size = Vector3.new(0, 0, 0)
    })

    v28:Play()

    return v28
end

function self.makeOilSlippery(_, p14, p15) -- line: 218
    p14.AssemblyLinearVelocity = Vector3.new(p15:NextNumber(-1, 1), p15:NextNumber(-1, 1), p15:NextNumber(-1, 1)) * 20
    p14.CustomPhysicalProperties = PhysicalProperties.new(0.01, 0, 0, 100, 0)
end

function self.launchOilSplash(p16, p17, p18, p19, p20, p21) -- line: 224
    -- upvalues: BlockEngine (copy), GameQueryUtil (copy), make (copy), Debris (copy), HttpService (copy), ReplicatedStorage (copy), ProjectileUtil (copy), EntityUtil (copy)
    local v31 = p20
    local v32 = p20

    if p20 == nil then
        v32 = Random.new()
        v31 = v32
    end

    local v33 = v32:NextNumber(0.5, 2)
    local OilPart = ReplicatedStorage.Assets.Effects.OilPart

    if p21 then
        local v34 = p16:getSkinMeta(p21)

        if v34 ~= nil then
            v34 = v34.oilMan

            if v34 ~= nil then
                v34 = v34.oilPart
            end
        end

        OilPart = v34 or OilPart
    end

    local clone = OilPart:Clone()

    clone.Anchored = false
    clone.Size = Vector3.new(v33, v33, v33)
    GameQueryUtil:setQueryIgnored(clone, true)

    local v35 = make("Model", {
        Children = { clone }
    })

    v35.PrimaryPart = clone
    ProjectileUtil.fireProjectile(EntityUtil:getLocalPlayerEntity(), v35, "oil:" .. HttpService:GenerateGUID(false), p17, p18, 196.2, function(p22, p23) -- line: 251
        -- upvalues: v31 (ref), p16 (copy), p17 (copy), p19 (copy), p21 (copy), v33 (copy), v35 (copy), BlockEngine (copy)
        local v38 = BlockEngine:getHandlerRegistry():getHandler(p23.Name)

        if v38 then
            local v39

            for v40, v41 in (v38:getContainedPositions(p23)) do
                local _ = v40 - 1

                if (BlockEngine:getWorldPosition(v41) - p22).Magnitude <= 3.1 == true then
                    v39 = v41
                    break
                end

                v39 = nil
            end

            if v39 then
                local t5, t6

                for _, v42 in Enum.NormalId:GetEnumItems() do
                    if BlockEngine:getStore():getBlockAt(v39 + Vector3.FromNormalId(v42)) == nil then
                        local v43 = BlockEngine:getWorldPosition(v39) + Vector3.FromNormalId(v42) * 1.5
                        local Magnitude = (v43 - (p22 + (p17 - p22).Unit)).Magnitude

                        if t6 == nil or Magnitude < t6.distance then
                            t6 = {
                                surface = v42,
                                distance = Magnitude,
                                surfacePosition = v43
                            }
                            t5 = t6
                        end
                    end
                end

                task.spawn(function() -- line: 294
                    -- upvalues: p22 (copy), t5 (ref), v31 (ref), p16 (copy), p19 (copy), p21 (copy), v33 (copy)
                    if not t5 then
                        return
                    end

                    local v44 = Vector3.FromNormalId(t5.surface)
                    local v45 = p16:createOilSplashPart(Vector3.new(if math.abs(v44.X) == 1 then t5.surfacePosition.X else p22.X, if math.abs(v44.Y) == 1 then t5.surfacePosition.Y else p22.Y, if math.abs(v44.Z) == 1 then t5.surfacePosition.Z else p22.Z), v33, v44, v31, p21)

                    p16:oilSpillInTween(v45, v33 * 2):andThen(function() -- line: 303
                        -- upvalues: v45 (copy), p16 (copy), p19 (copy)
                        p16:oilSpillOutTween(v45, p19)
                        task.delay(p19, function() -- line: 305
                            -- upvalues: v45 (copy)
                            v45:Destroy()
                        end)
                    end)
                end)
            end
        end

        v35:Destroy()
    end)
    Debris:AddItem(v35, 10)
end

function self.createOilSplashPart(p24, p25, p26, p27, p28, p29) -- line: 318
    -- upvalues: AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GameSound (copy)
    local v46 = if p28 == nil then Random.new() else p28
    local OilPart = ReplicatedStorage.Assets.Effects.OilPart

    if p29 then
        local v47 = p24:getSkinMeta(p29)

        if v47 ~= nil then
            v47 = v47.oilMan

            if v47 ~= nil then
                v47 = v47.oilPart
            end
        end

        OilPart = v47 or OilPart
    end

    local clone = OilPart:Clone()

    GameQueryUtil:setQueryIgnored(clone, true)
    AudioManager:playAudio(GameSound.GOO_SPLAT, {
        rollOffMaxDistance = 150,
        position = p25,
        playbackSpeedMultiplier = v46:NextNumber(1, 1.5),
        category = AudioCategory.EFFECTS
    })
    clone.Size = Vector3.new(p26, v46:NextNumber(0.1, 0.5), p26)
    clone.CFrame = CFrame.lookAt(p25, p25 + p27) * CFrame.Angles(-1.5707963267948966, 0, 0)
    clone.Parent = Workspace

    return clone
end

function self.getSkin(_, p31) -- line: 355
    -- upvalues: KnitClient (copy)
    return if p31.Character then KnitClient.Controllers.KitSkinController:getKitSkin(p31.Character) else nil
end

function self.getSkinMeta(p32, p33) -- line: 362
    -- upvalues: BedwarsKitSkinMeta (copy)
    local v49 = p32:getSkin(p33)

    return if v49 then BedwarsKitSkinMeta[v49] else nil
end

KnitClient.CreateController(self.new())

return nil
