-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, GameQueryUtil, WatchCharacterAnimation = out.AudioManager, out.GameQueryUtil, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, ReplicatedStorage, Workspace = services.Debris, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local JadeBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "jade-balance").JadeBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil

local function setTrailsEnabled(p1, p2) -- line: 24
    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("Trail") then
            descendant.Enabled = p2
        end
    end
end

local t1 = {
    GameSound.JADE_HAMMER_SLAM_TIER_1,
    GameSound.JADE_HAMMER_SLAM_TIER_2,
    GameSound.JADE_HAMMER_SLAM_TIER_3
}
local t2 = {
    GameSound.JADE_JUMP
}
local v1 = #t2
local v2 = #t1

table.move(t1, 1, v2, v1 + 1, t2)

local v3 = v1 + v2

t2[v3 + 1] = GameSound.FALLEN_JADE_JUMP
t2[v3 + 2] = GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_1
t2[v3 + 3] = GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_2
t2[v3 + 4] = GameSound.FALLEN_JADE_HAMMER_SLAM_TIER_3

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 50
        return "JadeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 56
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p3, ...) -- line: 60
    -- upvalues: KnitController (copy)
    KnitController.constructor(p3, ...)
    p3.Name = "JadeController"
    p3.slamMaids = {}
end

function self.KnitStart(p4) -- line: 65
    -- upvalues: RuntimeLib (copy), AudioManager (copy), WatchCharacterAnimation (copy), KnitClient (copy), Maid (copy), ReplicatedStorage (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), JadeBalance (copy), EntityUtil (copy), default (copy), GameSound (copy), setTrailsEnabled (copy), t2 (copy)
    KnitClient.Controllers.PreloadController:runPreload({
        instances = {
            ReplicatedStorage.Assets.Effects.normal_jade_slam,
            ReplicatedStorage.Assets.Effects.chroma_jade_slam,
            ReplicatedStorage.Assets.Effects.fallen_jade_slam
        },
        sounds = t2
    })

    for _, v6 in JadeBalance.HAMMER_ITEM_TYPES do
        KnitClient.Controllers.PreloadController:preloadForItemType(v6, {
            animations = {
                AnimationType.JADE_HAMMER_IDLE,
                AnimationType.JADE_HAMMER_SLAM
            }
        })
    end

    default.Client:Get("JadeHammerSlamEffect"):Connect(function(p5) -- line: 75
        -- upvalues: p4 (copy)
        local Character = p5.player.Character

        if Character then
            local v7 = p4.slamMaids[Character]

            if v7 ~= nil then
                v7:DoCleaning()
            end
        end

        local v8 = p4:getGroundImpact(p5.player, p5.strikePosition)
        local v9 = v8[1]
        local v10 = v8[2]

        p4:playSlamVfx(p5.player, v9)
        p4:playSlamSound(p5.player, p5.itemType, v9)
        p4:playBlockDebris(v9, v10)
    end)

    local t6 = {}

    WatchCharacterAnimation({ GameAnimationUtil:getAssetId(AnimationType.JADE_HAMMER_SLAM) }, function(p6, p7) -- line: 91
        -- upvalues: p4 (copy), t6 (copy), RuntimeLib (copy), AudioManager (copy), KnitClient (copy), Maid (copy), Workspace (copy), ClientSyncEvents (copy), JadeBalance (copy), EntityUtil (copy), GameSound (copy), setTrailsEnabled (copy)
        local Character = p6.Character

        if not Character then
            return nil
        end

        local elapsed = os.clock()
        local HAMMER_COOLDOWN = JadeBalance.HAMMER_COOLDOWN
        local cooldown = ClientSyncEvents.ItemCooldownModifierCheck:fire(HAMMER_COOLDOWN).cooldown
        local v11 = t6[Character]

        if v11 == nil then
            v11 = 0
        end

        if elapsed - v11 < cooldown * 0.95 then
            return nil
        end

        local v12 = EntityUtil:getEntity(p6)
        local v13 = if v12 == nil then v12 else v12:getItemTypeInHand()

        if not JadeBalance.isJadeHammer(v13) then
            return nil
        end

        if v12 ~= nil then
            v12 = v12:getHandItemInstanceFromCharacter()
        end

        t6[Character] = elapsed

        local v14 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p6)

        if v14 ~= nil then
            v14 = v14.jade

            if v14 ~= nil then
                v14 = v14.jumpSound
            end
        end

        if v14 == nil then
            v14 = GameSound.JADE_JUMP
        end

        local PrimaryPart = Character.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        AudioManager:playAudio(v14, {
            position = PrimaryPart
        })

        local v15 = Maid.new()
        local v16 = p4.slamMaids[Character]

        if v16 ~= nil then
            v16:DoCleaning()
        end

        p4.slamMaids[Character] = v15
        v15:GiveTask(function() -- line: 148
            -- upvalues: p7 (copy), Character (copy), v15 (copy), p4 (copy)
            if p4.slamMaids[Character] == v15 then
                p4.slamMaids[Character] = nil
            end

            p7:Stop()
        end)
        p7.Looped = false
        v15:GiveTask(p7:GetMarkerReachedSignal("pause"):Once(function() -- line: 155
            -- upvalues: p7 (copy)
            return p7:AdjustSpeed(0)
        end))

        if v12 then
            setTrailsEnabled(v12, true)
        end

        setTrailsEnabled(Character, true)
        v15:GiveTask(function() -- line: 162
            -- upvalues: Character (copy), v12 (ref), setTrailsEnabled (copy)
            if v12 then
                setTrailsEnabled(v12, false)
            end

            setTrailsEnabled(Character, false)
        end)
        v15:GiveTask(Character.AncestryChanged:Connect(function() -- line: 168
            -- upvalues: Character (copy), v15 (copy), t6 (copy), Workspace (copy)
            if not Character:IsDescendantOf(Workspace) then
                t6[Character] = nil
                v15:DoCleaning()
            end
        end))
        v15:GiveTask(p7.Stopped:Once(function() -- line: 174
            -- upvalues: v15 (copy)
            return v15:DoCleaning()
        end))

        local v17 = RuntimeLib.Promise.delay(JadeBalance.getMaximumSlamDuration(cooldown)):andThen(function() -- line: 177
            -- upvalues: v15 (copy)
            return v15:DoCleaning()
        end)

        v15:GiveTask(function() -- line: 180
            -- upvalues: v17 (copy)
            return v17:cancel()
        end)
    end)
end

function self.playSlamVfx(_, p9, p10) -- line: 185
    -- upvalues: KnitClient (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy)
    local v18 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p9)

    if v18 ~= nil then
        v18 = v18.jade

        if v18 ~= nil then
            v18 = v18.slamEffect
        end
    end

    if v18 == nil then
        v18 = ReplicatedStorage.Assets.Effects.normal_jade_slam
    end

    local clone = v18:Clone()

    clone.Position = p10 + Vector3.new(0, 0.05, 0)
    clone.Parent = Workspace
    EffectUtil:playEffects({
        clone
    }, nil, {
        destroyAfterSec = 5
    })
end

function self.playSlamSound(_, p12, p13, p14) -- line: 207
    -- upvalues: AudioManager (copy), KnitClient (copy), JadeBalance (copy), t1 (copy)
    local v19 = JadeBalance.getHammerDefinition(p13)

    if not v19 then
        return nil
    end

    local v20 = KnitClient.Controllers.KitSkinController:getPlayerKitSkinMeta(p12)

    if v20 ~= nil then
        v20 = v20.jade

        if v20 ~= nil then
            v20 = v20.slamSounds
        end
    end

    if v20 == nil then
        v20 = t1
    end

    local v21 = v20[v19.tier - 1 + 1]

    if v21 ~= "" and v21 then
        AudioManager:playAudio(v21, {
            position = p14
        })
    end
end

function self.getGroundImpact(_, p16, p17) -- line: 231
    -- upvalues: GameQueryUtil (copy), EntityUtil (copy)
    local v22 = RaycastParams.new()

    v22.CollisionGroup = "Players"
    v22.FilterType = Enum.RaycastFilterType.Exclude
    v22.FilterDescendantsInstances = if p16.Character then { p16.Character } else {}

    local function v23(p18) -- line: 236
        -- upvalues: v22 (copy), GameQueryUtil (copy), EntityUtil (copy)
        return GameQueryUtil:raycast(p18 + Vector3.new(0, 2, 0), Vector3.new(-0, -20, -0, -0), v22, {
            ignorePart = function(p19) -- ignorePart | line: 244
                -- upvalues: EntityUtil (copy)
                return not p19.CanCollide or EntityUtil:getEntityFromDescendant(p19) ~= nil
            end
        })
    end

    local v24 = v23(p17)

    if v24 then
        return {
            v24.Position,
            v24.Instance
        }
    end

    local Character = p16.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if Character then
        local v25 = v23(Character.Position)

        if v25 then
            return {
                v25.Position,
                v25.Instance
            }
        end
    end

    return { p17, nil }
end

function self.playBlockDebris(_, p21, p22) -- line: 266
    -- upvalues: BlockEngine (copy), KnitClient (copy), make (copy), Debris (copy), Workspace (copy)
    local v26 = false
    local n1 = -1
    local v27 = false

    while true do
        if v27 then
            n1 += 1
        else
            v27 = true
        end

        if n1 <= 1 then
            local n2 = -1
            local v28 = false

            while true do
                if v28 then
                    n2 += 1
                else
                    v28 = true
                end

                if n2 <= 1 then
                    local v31 = p21 + Vector3.new(n1 * 3, 0, n2 * 3)
                    local n3 = 0
                    local v32 = false
                    local v33, v34

                    while true do
                        if v32 then
                            n3 += 1
                        else
                            v32 = true
                        end

                        if n3 < 4 then
                            v33 = BlockEngine:getBlockPosition(v31 - Vector3.new(0, n3 * 3, 0))

                            local v36 = BlockEngine:getStore():getBlockAt(v33)
                            local v37 = if v36 then BlockEngine:getHandlerRegistry():getHandler(v36.Name) else nil

                            if not v36 or not v37 then
                                continue
                            end

                            v34 = v37
                        else
                            v33 = nil
                            v34 = nil
                        end

                        break
                    end

                    if v33 and v34 then
                        local v38 = v34:place(v33 + Vector3.new(0, 1, 0), 0)

                        v38.CanCollide = false
                        v38.CanQuery = false
                        v38.Anchored = false

                        for _, descendant in v38:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.CanCollide = false
                                descendant.CanQuery = false
                                descendant.Anchored = false
                                make("WeldConstraint", {
                                    Part0 = descendant,
                                    Part1 = v38,
                                    Parent = descendant
                                })
                            end
                        end

                        local v39 = (v38.Position - p21) * Vector3.new(1, 0, 1)
                        local v40 = math.random() * 3.141592653589793 * 2
                        local v41 = if v39.Magnitude > 0.01 then v39.Unit else Vector3.new(math.cos(v40), 0, (math.sin(v40)))
                        local Unit = Vector3.new(v41.X, 0.8, v41.Z).Unit

                        v38.Parent = Workspace
                        v38.AssemblyLinearVelocity = Unit * 100
                        v26 = true
                        Debris:AddItem(v38, 3)
                    end

                    continue
                end

                break
            end

            continue
        end

        break
    end

    if v26 or not p22 then
        return nil
    end

    local n4 = 0
    local v44 = false

    while true do
        if v44 then
            n4 += 1
        else
            v44 = true
        end

        if n4 < 8 then
            local v45 = n4 / 8 * 3.141592653589793 * 2 + (math.random() - 0.5) * 0.5
            local Unit = Vector3.new(math.cos(v45), 0.8, (math.sin(v45))).Unit

            KnitClient.Controllers.BlockDebrisController:createDebris(p21 + Vector3.new(0, 0.25, 0), p22.Color, Unit, {
                material = p22.Material,
                transparency = math.min(p22.Transparency, 0.35)
            })
            continue
        end

        break
    end
end

KnitClient.CreateController(self.new())

return nil
