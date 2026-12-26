-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local MapUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "data-structure", "out").MapUtil
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, AudioManager, WatchCharacterAnimation = out.AudioCategory, out.AnimationUtil, out.AudioManager, out.WatchCharacterAnimation
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local InOutCubic, Linear = v1.InOutCubic, v1.Linear
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Lighting, Players, ReplicatedStorage, Workspace = services.Lighting, services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local ScreenShakeUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "screen-shake", "screen-shake-util").ScreenShakeUtil
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local JuggernautUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "juggernaut-balance-file").JuggernautUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local ModelUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "model-util").ModelUtil
local t1 = {
    {
        tpAnimation = AnimationType.JUGGERNAUT_ATTACK_1,
        fpAnimation = AnimationType.JUGGERNAUT_ATTACK_1_FP,
        swingSound = GameSound.JUGGERNAUT_ATTACK_SWING_1,
        impactSound = GameSound.JUGGERNAUT_ATTACK_IMPACT_1
    },
    {
        tpAnimation = AnimationType.JUGGERNAUT_ATTACK_2,
        fpAnimation = AnimationType.JUGGERNAUT_ATTACK_2_FP,
        swingSound = GameSound.JUGGERNAUT_ATTACK_SWING_2,
        impactSound = GameSound.JUGGERNAUT_ATTACK_IMPACT_2
    },
    {
        tpAnimation = AnimationType.JUGGERNAUT_ATTACK_3,
        fpAnimation = AnimationType.JUGGERNAUT_ATTACK_3_FP,
        swingSound = GameSound.JUGGERNAUT_ATTACK_SWING_2,
        impactSound = GameSound.JUGGERNAUT_ATTACK_IMPACT_3
    }
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "JuggernautRageBladeController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 59
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 63
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "JuggernautRageBladeController"
    p1.originalEffectRotations = {}
end

function self.KnitStart(p2) -- line: 68
    -- upvalues: WatchCharacterAnimation (copy), KnitClient (copy), SyncEventPriority (copy), Players (copy), ClientSyncEvents (copy), KnitController (copy), AnimationType (copy), GameAnimationUtil (copy), JuggernautUtil (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy), t1 (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.JUGGERNAUT_RAGE_BLADE, {
        animations = {
            t1[1].tpAnimation,
            t1[2].tpAnimation,
            t1[3].tpAnimation,
            t1[1].fpAnimation,
            t1[2].fpAnimation,
            t1[3].fpAnimation
        },
        sounds = {
            t1[1].swingSound,
            t1[2].swingSound,
            t1[3].swingSound,
            t1[1].impactSound,
            t1[2].impactSound,
            t1[3].impactSound
        }
    })
    ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p3) -- line: 75
        -- upvalues: Players (copy), JuggernautUtil (copy), EntityUtil (copy), ItemType (copy)
        local Character = Players.LocalPlayer.Character

        if Character ~= nil then
            Character = Character:GetAttribute("JuggSpinning")
        end

        if Character ~= 0 and Character == Character and Character ~= "" and Character then
            p3:setCancelled(true)

            return nil
        end

        if p3.swordType ~= ItemType.JUGGERNAUT_RAGE_BLADE then
            return
        end

        local v4 = EntityUtil:getLocalPlayerEntity()

        if not v4 then
            return nil
        end

        local RageBladeCount = v4:getInstance():GetAttribute("RageBladeCount")

        if RageBladeCount == nil then
            RageBladeCount = 0
        end

        p3.attackSpeed = JuggernautUtil.JUGGERNAUT_SWORD_COOLDOWN

        if RageBladeCount == 0 and JuggernautUtil:isSwinging(v4) then
            p3.attackSpeed = 0.9
        end
    end)
    ClientSyncEvents.SwordSwing:connect(function(p4) -- line: 101
        -- upvalues: p2 (copy), Players (copy), JuggernautUtil (copy), EntityUtil (copy), InventoryUtil (copy), ItemType (copy)
        if p4:isCancelled() then
            return nil
        end

        local v5 = InventoryUtil.getHandItem(Players.LocalPlayer)

        if v5 ~= nil then
            v5 = v5.itemType
        end

        if v5 == ItemType.JUGGERNAUT_RAGE_BLADE then
            local v6 = EntityUtil:getEntity(Players.LocalPlayer)

            if v6 then
                local v7 = JuggernautUtil:updateSwingCount(v6)

                p2:playAnimation(Players.LocalPlayer, v7)
                v6:getInstance():SetAttribute("RageBladeCount", (v7 + 1) % 3)
            end
        end
    end)

    local t5 = {
        AnimationType.JUGGERNAUT_ATTACK_1,
        AnimationType.JUGGERNAUT_ATTACK_2,
        AnimationType.JUGGERNAUT_ATTACK_3
    }

    local function v8(p5) -- line: 121
        -- upvalues: GameAnimationUtil (copy)
        return GameAnimationUtil:getAssetId(p5)
    end

    local v10 = table.create(#t5)

    for v11, v12 in t5 do
        local _ = v11 - 1

        v10[v11] = GameAnimationUtil:getAssetId(v12)
    end

    WatchCharacterAnimation(v10, function(p6, p7) -- line: 131
        -- upvalues: p2 (copy), v10 (copy), Players (copy), InventoryUtil (copy), ItemType (copy)
        if p6 == Players.LocalPlayer then
            return nil
        end

        local v13 = InventoryUtil.getHandItem(p6)

        if v13 ~= nil then
            v13 = v13.itemType
        end

        if v13 ~= ItemType.JUGGERNAUT_RAGE_BLADE then
            return nil
        end

        local AnimationId = p7.Animation.AnimationId

        p2:registerAnimationEffects(p6, (table.find(v10, AnimationId) or 0) - 1, p7)
    end)
end

function self.playAnimation(p8, p9, p10) -- line: 148
    -- upvalues: AnimationUtil (copy), KnitClient (copy), Players (copy), GameAnimationUtil (copy), t1 (copy)
    local v14 = t1[p10 + 1]
    local v15 = AnimationUtil:playAnimation(p9, GameAnimationUtil:getAssetId(v14.tpAnimation))

    if p9 == Players.LocalPlayer then
        KnitClient.Controllers.ViewmodelController:playAnimation(v14.fpAnimation)
    end

    p8:registerAnimationEffects(p9, p10, v15)
end

function self.registerAnimationEffects(p11, p12, p13, p14) -- line: 156
    -- upvalues: Maid (copy), t1 (copy)
    local v16 = t1[p13 + 1]
    local Character = p12.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    if not Character then
        return nil
    end

    local swingSound = v16.swingSound

    if swingSound ~= "" and swingSound then
        p11:playAudio(p12, Character.Position, swingSound)
    end

    local v17 = Maid.new()

    v17:GiveTask(p14:GetMarkerReachedSignal("impact"):Connect(function() -- line: 174
        -- upvalues: p11 (copy), p12 (copy), p13 (copy), p14 (copy)
        p11:playEffect(p12, p13)

        local Speed = p14.Speed

        p14:AdjustSpeed(0.02)
        task.delay(0.08, function() -- line: 178
            -- upvalues: Speed (copy), p14 (copy)
            p14:AdjustSpeed(Speed)
        end)
    end))
    task.delay(4, function() -- line: 182
        -- upvalues: v17 (copy)
        v17:DoCleaning()
    end)
end

function self.playAudio(_, p16, p17, p18) -- line: 186
    -- upvalues: AudioCategory (copy), AudioManager (copy), Players (copy)
    AudioManager:playAudio(p18, {
        rollOffMaxDistance = 250,
        rollOffMinDistance = 40,
        position = if p16 == Players.LocalPlayer then nil else p17,
        category = AudioCategory.EFFECTS
    })
end

function self.playEffect(p19, p20, p21) -- line: 198
    -- upvalues: InOutCubic (copy), Linear (copy), make (copy), Lighting (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), default (copy), ScreenShakeUtil (copy), ModelUtil (copy), t1 (copy)
    local v19 = p20 == Players.LocalPlayer
    local v20 = t1[p21 + 1]
    local Character = p20.Character

    if Character ~= nil then
        Character = Character:GetPrimaryPartCFrame()
    end

    if not Character then
        return nil
    end

    local impactSound = v20.impactSound

    if impactSound ~= "" and impactSound then
        p19:playAudio(p20, Character.Position, impactSound)
    end

    if v19 then
        local v21 = ({
            Vector2.new(1, 0.2),
            Vector2.new(-1, 0.2),
            Vector2.new(-0.2, 1)
        })[p21 + 1]

        ScreenShakeUtil.shakeScreenDirection(v21, {
            duration = 0.22,
            cycles = 2,
            magnitude = p21 == 2 and 0.75 or 0.5
        })

        local v22 = make("DepthOfFieldEffect", {
            Name = "RagebladeDepthOfField",
            InFocusRadius = 20,
            FocusDistance = 0,
            FarIntensity = 0,
            Parent = Lighting
        })
        local v23 = default(0.14, Linear, function(p22) -- line: 227
            -- upvalues: v22 (copy)
            v22.FarIntensity = (math.sqrt(p22) - p22) / 1.2 * 0.8
        end)

        task.spawn(function() -- line: 231
            -- upvalues: v22 (copy), v23 (copy)
            v23:Wait()
            v22:Destroy()
        end)
    end

    local v24 = Character + Character.LookVector.Unit * 5
    local v25 = make("Part", {
        CanCollide = false,
        CanQuery = false,
        Anchored = true,
        Transparency = 1,
        CFrame = v24,
        Parent = Workspace
    })
    local v26 = make("PointLight", {
        Range = 16.1,
        Brightness = 0,
        Color = Color3.fromRGB(255, 145, 30),
        Parent = v25
    })
    local v27 = default(0.24, Linear, function(p23) -- line: 253
        -- upvalues: v26 (copy)
        v26.Brightness = (math.sqrt(p23) - p23) / 1.2 * 4 * 8
    end)

    task.spawn(function() -- line: 257
        -- upvalues: v25 (copy), v27 (copy)
        v27:Wait()
        v25:Destroy()
    end)

    local clone, clone2

    if p21 < 2 then
        local clone3 = ReplicatedStorage.Assets.Effects.JuggernautSwingEffectHorizontal:Clone()

        clone = clone3

        local v28 = if p21 == 0 then 1 else -1

        clone3:PivotTo(v24 * CFrame.Angles(0, v28 * -3.141592653589793 / 4, 0))

        local t7 = {
            clone3.Main.SlashInner,
            clone3.Main.SlashOuter
        }
        local n1 = 1

        default(0.22, InOutCubic, function(p24) -- line: 271
            -- upvalues: p19 (copy), clone3 (copy), v28 (copy), t7 (copy), n1 (ref), ModelUtil (copy)
            if not clone3.Parent then
                return nil
            end

            for v29, v30 in t7 do
                local _ = v29 - 1

                v30.Transparency = math.clamp(math.abs(p24 - 0.5) * 4 - 1, 0, 1)
            end

            local v33 = 1 + p24 * 0.8

            ModelUtil.scaleModel(clone3, v33 / n1)
            n1 = v33

            local t8 = {
                (Vector3.new(0, 1.3351768, 0)),
                (Vector3.new(0, 1.8849556, 0))
            }
            local n2 = 0

            for _, v34 in t7 do
                local WorldCFrame = clone3.Main.Center.WorldCFrame
                local v35 = n2 + 1

                p19:rotateAround(v34, WorldCFrame, p24, t8[n2 + 1] * v28)
                n2 = v35
            end
        end)
        clone2 = clone3
    else
        clone2 = ReplicatedStorage.Assets.Effects.JuggernautSwingEffectVerticle:Clone()
        clone = clone2
        clone2:PivotTo(v24)
    end

    clone2.Parent = Workspace
    task.delay(0.22, function() -- line: 305
        -- upvalues: clone (ref)
        local clone2 = clone

        if clone2 ~= nil then
            clone2:Destroy()
        end
    end)
end

function self.rotateAround(p25, p26, p27, p28, p29) -- line: 312
    -- upvalues: MapUtil (copy)
    local originalEffectRotations = p25.originalEffectRotations
    local v36 = p27:Inverse()
    local _CFrame = p26.CFrame
    local v37 = MapUtil.getOrCreate(originalEffectRotations, p26, v36 * _CFrame)
    local v38 = p27 * CFrame.Angles(p29.X * p28, p29.Y * p28, p29.Z * p28) * v37

    p26.Position = v38.Position

    local t9 = { v38:ToOrientation() }

    p26.Orientation = Vector3.new(math.deg(t9[1]), math.deg(t9[2]), (math.deg(t9[3])))
end

KnitClient.CreateController(self.new())

return nil
