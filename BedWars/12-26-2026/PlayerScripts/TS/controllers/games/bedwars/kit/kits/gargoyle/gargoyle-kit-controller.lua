-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityDisabled, GamepadAction, AudioManager, MathExtras = out.AbilityDisabled, out.GamepadAction, out.AudioManager, out.MathExtras
local RandomUtil = out.RandomUtil
local BlockEngine = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out").BlockEngine
local SyncEventPriority = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "sync-event", "out").SyncEventPriority
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ContextActionService, Players, ReplicatedStorage = services.CollectionService, services.ContextActionService, services.Players, services.ReplicatedStorage
local RunService, TweenService, UserInputService, Workspace = services.RunService, services.TweenService, services.UserInputService, services.Workspace
local BlockEngineClientEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "block-engine", "out", "client", "block-engine-client-events").BlockEngineClientEvents
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AppConfiguration = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "apps").AppConfiguration
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local v2 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "player-control-module")
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AbilityMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-meta").AbilityMeta
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EmoteDisplayMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-display-meta").EmoteDisplayMeta
local EmoteMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "locker", "emote", "emote-meta").EmoteMeta
local GargoyleBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "gargoyle-balance").GargoyleBalance
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local BlockEngineCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-engine-character").BlockEngineCharacter
local CombatConstant = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "combat", "combat-constant").CombatConstant
local DamageType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "damage-type").DamageType
local KnockbackUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "damage", "knockback-util").KnockbackUtil
local InventoryEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "inventory-entity").InventoryEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedPlatingUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bed-plating", "bed-plating-util").BedPlatingUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local GargoyleLineOfSight = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-line-of-sight").GargoyleLineOfSight
local GargoyleItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-item-util").GargoyleItemUtil
local GargoyleStatueFootprint = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-statue-footprint").GargoyleStatueFootprint
local GargoyleStatueUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-statue-util").GargoyleStatueUtil
local v3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "gargoyle", "gargoyle-type")
local BODY_STATUE_FIGURE_OWNER_ATTRIBUTE, BODY_STATUE_OWNER_ATTRIBUTE, GARGOYLE_RIG_TAG, GARGOYLE_STATUE_FIGURE_TAG = v3.BODY_STATUE_FIGURE_OWNER_ATTRIBUTE, v3.BODY_STATUE_OWNER_ATTRIBUTE, v3.GARGOYLE_RIG_TAG, v3.GARGOYLE_STATUE_FIGURE_TAG
local GARGOYLE_STATUE_VISUAL_NAME, GargoyleType, GargoyleTypeUtil, GARGOYLE_NO_SPACE_MESSAGE = v3.GARGOYLE_STATUE_VISUAL_NAME, v3.GargoyleType, v3.GargoyleTypeUtil, v3.GARGOYLE_NO_SPACE_MESSAGE
local GARGOYLE_PLACE_STATUE_MESSAGE, getStatueLimitMessage, AWAKEN_START_ATTRIBUTE, PETRIFY_START_ATTRIBUTE = v3.GARGOYLE_PLACE_STATUE_MESSAGE, v3.getStatueLimitMessage, v3.AWAKEN_START_ATTRIBUTE, v3.PETRIFY_START_ATTRIBUTE
local STATUE_POSE_LIFT_ATTRIBUTE, STATUE_FALL_FROM_ATTRIBUTE = v3.STATUE_POSE_LIFT_ATTRIBUTE, v3.STATUE_FALL_FROM_ATTRIBUTE
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local ItemUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-util").ItemUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local GamePlayerUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "player", "player-util").GamePlayerUtil
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local GameWorldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "game-world-util").GameWorldUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local AccessoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "accessory-util").AccessoryUtil
local ArmorItemSkinUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "item-skin", "armor-item-skin-util").ArmorItemSkinUtil
local ArmorSlot = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "armor-slot").ArmorSlot
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local GargoyleStatueSelector = RuntimeLib.import(script, script.Parent, "gargoyle-statue-selector").GargoyleStatueSelector
local GargoyleCapacityUi = RuntimeLib.import(script, script.Parent, "ui", "gargoyle-capacity-ui").GargoyleCapacityUi
local GargoyleControlFilter = RuntimeLib.import(script, script.Parent, "ui", "gargoyle-control-filter").GargoyleControlFilter
local v4 = RuntimeLib.import(script, script.Parent, "ui", "gargoyle-hotbar-app")
local GargoyleHotbarApp, getUsableHotbarSlots = v4.GargoyleHotbarApp, v4.getUsableHotbarSlots
local GargoyleStatueDamageFlash = RuntimeLib.import(script, script.Parent, "ui", "gargoyle-statue-damage-flash").GargoyleStatueDamageFlash
local GargoyleStatueResourcesBillboard = RuntimeLib.import(script, script.Parent, "ui", "gargoyle-statue-resources-billboard").GargoyleStatueResourcesBillboard
local v5 = NumberRange.new(4, 10)
local v6 = NumberRange.new(4, 10)
local v7 = Random.new()
local t1 = {
    volume = 0.5,
    walk = {
        GameSound.GARGOYLE_FOOTSTEP_1,
        GameSound.GARGOYLE_FOOTSTEP_2,
        GameSound.GARGOYLE_FOOTSTEP_3
    },
    run = {
        GameSound.GARGOYLE_FOOTSTEP_1,
        GameSound.GARGOYLE_FOOTSTEP_2,
        GameSound.GARGOYLE_FOOTSTEP_3
    }
}
local t2 = {
    constantSpeedMultiplier = 0,
    blockSprint = true
}
local t3 = {
    constantSpeedMultiplier = 0,
    blockSprint = true
}
local t4 = {
    "HotbarSlot1",
    "HotbarSlot2",
    "HotbarSlot3",
    "HotbarSlot4",
    "HotbarSlot5",
    "HotbarSlot6",
    "HotbarSlot7",
    "HotbarSlot8",
    "HotbarSlot9"
}
local t5 = {
    [AbilityId.GARGOYLE_SWAP_TARGET] = true,
    [AbilityId.GARGOYLE_RETURN] = true
}
local v8 = Color3.fromRGB(225, 225, 230)
local v9 = Color3.fromRGB(120, 120, 125)
local getJointKey

local function readPose(p1) -- line: 158
    -- upvalues: getJointKey (ref)
    local t6 = {}

    for _, descendant in p1:GetDescendants() do
        if descendant:IsA("Motor6D") then
            t6[getJointKey(descendant)] = descendant.Transform
        end
    end

    return t6
end

function getJointKey(p2) -- line: 170
    local Parent = p2.Parent

    if Parent ~= nil then
        Parent = Parent.Name
    end

    return tostring(Parent) .. "/" .. p2.Name
end

local t7

local function isEmoteAnimation(p3) -- line: 179
    -- upvalues: GameAnimationUtil (copy), EmoteDisplayMeta (copy), EmoteMeta (copy), t7 (ref)
    if t7 then
        return t7[p3] ~= nil
    end

    local t8 = {}

    for _, v10 in pairs(EmoteMeta) do
        if v10.animation then
            t8[GameAnimationUtil:getAssetId(v10.animation.type)] = true
        end
    end

    for _, v11 in pairs(EmoteDisplayMeta) do
        if v11.animation then
            t8[GameAnimationUtil:getAssetId(v11.animation.type)] = true
        end
    end

    t7 = t8

    return t7[p3] ~= nil
end

local t9 = {
    WalkAnim = true,
    RunAnim = true,
    JumpAnim = true,
    FallAnim = true,
    ClimbAnim = true,
    SwimAnim = true,
    SwimIdle = true,
    Animation1 = true,
    Animation2 = true
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 216
        return "GargoyleKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 222
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p4) -- line: 226
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy), GargoyleStatueSelector (copy)
    BaseKitController.constructor(p4, BedwarsKit.GARGOYLE)
    p4.Name = "GargoyleKitController"
    p4.controlMaid = Maid.new()
    p4.statueFigures = {}
    p4.retiredStatueFigures = {}
    p4.bodyReturnMaid = Maid.new()
    p4.bodyStatueHighlights = {}
    p4.swapCameraMaid = Maid.new()
    p4.isSwapping = false
    p4.statueSelector = GargoyleStatueSelector.new()
    p4.gargoyleByUserId = {}
    p4.lastGargoyleSwing = (-1e999)
end

function self.KnitStart(p5) -- line: 240
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p5)
end

function self.watchReturnToBody(p6, p7, p8) -- line: 245
    -- upvalues: BlockEngineCharacter (copy)
    local function v14(p9) -- line: 246
        -- upvalues: p6 (copy), p7 (copy), p8 (copy), BlockEngineCharacter (copy)
        if p9.Name ~= BlockEngineCharacter.OVERRIDE_VALUE_NAME or not p9:IsA("ObjectValue") then
            return nil
        end

        local v15 = p9.Value ~= nil

        p8:GiveTask(p9.Changed:Connect(function() -- line: 251
            -- upvalues: p9 (copy), v15 (ref), p6 (copy), p7 (copy)
            local v16 = p9.Value ~= nil

            if v15 and not v16 then
                local Character = p7.Character

                if Character then
                    p6:playStatueBreakoutEffect(Character:GetPivot())
                end
            end

            v15 = v16
        end))
    end

    local Children = p7:GetChildren()

    for v17, v18 in Children do
        v14(v18, v17 - 1, Children)
    end

    p8:GiveTask(p7.ChildAdded:Connect(v14))
end

function self.petrify(p10, p11, p12) -- line: 268
    -- upvalues: RunService (copy), Workspace (copy), GargoyleBalance (copy)
    local _ = GargoyleBalance.PETRIFY_DURATION
    local elapsed = os.clock()

    while not p11:FindFirstChildWhichIsA("BasePart") and p11.Parent and os.clock() - elapsed < 3 do
        RunService.Heartbeat:Wait()
    end

    local t13 = {}

    for _, descendant in p11:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
            table.insert(t13, {
                part = descendant,
                height = descendant.Position.Y
            })
        end
    end

    if #t13 == 0 then
        return nil
    end

    local n1 = 1e999
    local n2 = (-1e999)

    for _, v19 in t13 do
        local height = v19.height

        n1 = math.min(n1, height)
        n2 = math.max(n2, height)
    end

    local v21 = math.max(n2 - n1, 0.01)
    local t15 = {}

    for _, v22 in t13 do
        local part, height = v22.part, v22.height

        if not (part.Transparency >= 1) then
            local v23 = p10:createStoneShell(part)

            if v23 then
                table.insert(t15, {
                    shell = v23,
                    heightFraction = math.clamp((height - n1) / v21, 0, 1)
                })
            end
        end
    end

    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 317
        -- upvalues: p10 (copy), p11 (copy), p12 (copy), t15 (copy), connection (ref), Workspace (copy), GargoyleBalance (copy)
        if not p11.Parent then
            connection:Disconnect()

            return nil
        end

        local v25 = (Workspace:GetServerTimeNow() - p12) / GargoyleBalance.PETRIFY_DURATION

        for _, v26 in t15 do
            local shell = v26.shell
            local v27 = v26.heightFraction * 0.5
            local v29 = math.clamp((v25 - v27) / (1 - v27), 0, 1)

            shell.Transparency = 1 - v29 * v29 * (3 - v29 * 2)
        end

        if v25 < 1 then
            return nil
        end

        connection:Disconnect()
        p10:applyStoneMaterial(p11)

        for _, v30 in t15 do
            v30.shell:Destroy()
        end
    end)
end

function self.holdStatuePose(_, p14, p15) -- line: 343
    -- upvalues: Maid (copy), RunService (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v31 = p14:WaitForChild("Humanoid", 3)

    if not (v31 and p14.Parent) then
        return nil
    end

    local v32 = v31:FindFirstChildOfClass("Animator") or v31:WaitForChild("Animator", 2)

    if not (v32 and p14.Parent) then
        return nil
    end

    if p15 then
        local track = v32:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.STATUE_POSE))

        track.Priority = Enum.AnimationPriority.Action
        track.Looped = true
        track:Play(0)

        return nil
    end

    local track = v32:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.TRANSFORM_INTO_STATUE))

    track.Priority = Enum.AnimationPriority.Action
    track.Looped = false

    local v33 = Maid.new()
    local v34 = false

    local function v35() -- line: 369
        -- upvalues: p14 (copy), v32 (copy), track (copy), v33 (copy), v34 (ref), AnimationType (copy), GameAnimationUtil (copy)
        v33:DoCleaning()

        if v34 or not p14.Parent then
            return nil
        end

        v34 = true

        local track2 = v32:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.STATUE_POSE))

        track2.Priority = Enum.AnimationPriority.Action
        track2.Looped = true
        track2:Play(0.05)
        track:Stop(0.05)
    end

    v33:GiveTask(track:GetMarkerReachedSignal("End"):Connect(v35))
    v33:GiveTask(track.KeyframeReached:Connect(function(p16) -- line: 380
        -- upvalues: p14 (copy), v32 (copy), track (copy), v33 (copy), v34 (ref), AnimationType (copy), GameAnimationUtil (copy)
        if p16 ~= "End" then
            return
        end

        v33:DoCleaning()

        if not v34 then
            if not p14.Parent then
                return
            end

            v34 = true

            local track2 = v32:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.STATUE_POSE))

            track2.Priority = Enum.AnimationPriority.Action
            track2.Looped = true
            track2:Play(0.05)
            track:Stop(0.05)
        end
    end))
    v33:GiveTask(RunService.Heartbeat:Connect(function() -- line: 387
        -- upvalues: p14 (copy), v32 (copy), track (copy), v33 (copy), v34 (ref), AnimationType (copy), GameAnimationUtil (copy)
        if not p14.Parent then
            v33:DoCleaning()

            return nil
        end

        local Length = track.Length

        if not (Length > 0) then
            return
        end

        if track.TimePosition >= math.max(Length - 0.05, 0) then
            v33:DoCleaning()

            if not v34 then
                if not p14.Parent then
                    return
                end

                v34 = true

                local track2 = v32:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.STATUE_POSE))

                track2.Priority = Enum.AnimationPriority.Action
                track2.Looped = true
                track2:Play(0.05)
                track:Stop(0.05)
            end
        end
    end))
    v33:GiveTask(track.Stopped:Connect(v35))
    track:Play(0.1, 1, 1)
end

function self.watchStatueBlocks(p17, p18) -- line: 401
    -- upvalues: Maid (copy), CollectionService (copy), Workspace (copy), GargoyleTypeUtil (copy), AWAKEN_START_ATTRIBUTE (copy)
    local t17 = {}

    local function v37(p19) -- line: 403
        -- upvalues: t17 (copy)
        local v38 = t17[p19]

        if v38 ~= nil then
            v38:DoCleaning()
        end

        t17[p19] = nil
    end

    local function v39(p20) -- line: 412
        -- upvalues: p17 (copy), t17 (copy), Maid (copy), Workspace (copy), GargoyleTypeUtil (copy), AWAKEN_START_ATTRIBUTE (copy)
        if not p20:IsA("BasePart") or t17[p20] ~= nil then
            return nil
        end

        local v40 = GargoyleTypeUtil.getTypeFromStatue(p20.Name)

        if v40 == nil then
            return nil
        end

        local v41 = Maid.new()

        t17[p20] = v41

        local function v42() -- line: 429
            -- upvalues: p20 (copy), v40 (copy), v41 (copy), p17 (copy), Workspace (copy), AWAKEN_START_ATTRIBUTE (copy)
            local GargoyleId = p20:GetAttribute("GargoyleId")

            if GargoyleId == nil or p17.statueFigures[GargoyleId] ~= nil or not p20:IsDescendantOf(Workspace) then
                return nil
            end

            local v43 = p17:buildStatueFigure(p20, v40, v41)

            if not v43 then
                return nil
            end

            p17.statueFigures[GargoyleId] = v43
            v41:GiveTask(function() -- line: 442
                -- upvalues: GargoyleId (copy), v43 (copy), p20 (copy), p17 (copy), AWAKEN_START_ATTRIBUTE (copy)
                if p17.statueFigures[GargoyleId] == v43 then
                    p17.statueFigures[GargoyleId] = nil
                end

                if p20:GetAttribute(AWAKEN_START_ATTRIBUTE) ~= nil then
                    v43:Destroy()
                else
                    p17:retireStatueFigure(GargoyleId, v43)
                end
            end)
            p17:watchFigureAwakening(p20, v43)
        end

        v42()
        v41:GiveTask(p20:GetAttributeChangedSignal("GargoyleId"):Connect(v42))
        v41:GiveTask(p20.AncestryChanged:Connect(function() -- line: 461
            -- upvalues: p20 (copy), t17 (copy), Workspace (copy)
            if p20:IsDescendantOf(Workspace) then
                return
            end

            local v44 = t17[p20]

            if v44 ~= nil then
                v44:DoCleaning()
            end

            t17[p20] = nil
        end))
    end

    local gargoyle_statue = CollectionService:GetTagged("gargoyle_statue")

    for v45, v46 in gargoyle_statue do
        v39(v46, v45 - 1, gargoyle_statue)
    end

    p18:GiveTask(CollectionService:GetInstanceAddedSignal("gargoyle_statue"):Connect(v39))
    p18:GiveTask(CollectionService:GetInstanceRemovedSignal("gargoyle_statue"):Connect(v37))
    p18:GiveTask(function() -- line: 473
        -- upvalues: t17 (copy)
        for _, v47 in t17 do
            v47:DoCleaning()
        end

        table.clear(t17)
    end)
end

function self.retireStatueFigure(p21, p22, p23) -- line: 480
    for _, descendant in p23:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 1
        end
    end

    p21.retiredStatueFigures[p22] = p23
    task.delay(1, function() -- line: 490
        -- upvalues: p21 (copy), p22 (copy), p23 (copy)
        if p21.retiredStatueFigures[p22] == p23 then
            p21.retiredStatueFigures[p22] = nil
        end

        p23:Destroy()
    end)
end

function self.buildStatueFigure(p24, p25, p26, p27) -- line: 501
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), GargoyleBalance (copy), GargoyleStatueUtil (copy), GARGOYLE_STATUE_VISUAL_NAME (copy), PETRIFY_START_ATTRIBUTE (copy), STATUE_POSE_LIFT_ATTRIBUTE (copy), STATUE_FALL_FROM_ATTRIBUTE (copy)
    local gargoyle_minion = ReplicatedStorage.Assets.Misc:FindFirstChild("gargoyle_minion")

    if not (if gargoyle_minion == nil then gargoyle_minion else gargoyle_minion:IsA("Model")) then
        return nil
    end

    local v48 = GargoyleBalance.TYPE_STATS[p26]
    local clone = gargoyle_minion:Clone()

    clone.Name = GARGOYLE_STATUE_VISUAL_NAME

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BaseScript") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = descendant.Name == "HumanoidRootPart"
            descendant.Massless = true
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local Humanoid = clone:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.AutomaticScalingEnabled = false
        Humanoid.EvaluateStateMachine = false
        Humanoid.BreakJointsOnDeath = false
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

        if not Humanoid:FindFirstChildOfClass("Animator") then
            Instance.new("Animator").Parent = Humanoid
        end
    end

    if v48.modelScale ~= 1 then
        clone:ScaleTo(v48.modelScale)
    end

    GargoyleStatueUtil.placeOnStatueBlock(clone, p25)

    local Pivot = clone:GetPivot()

    clone:SetAttribute(STATUE_POSE_LIFT_ATTRIBUTE, v48.statuePoseLift)

    local Attribute = p25:GetAttribute(PETRIFY_START_ATTRIBUTE)
    local v49 = Attribute ~= nil and Workspace:GetServerTimeNow() - Attribute < GargoyleBalance.PETRIFY_DURATION + 1
    local Attribute2 = p25:GetAttribute(STATUE_FALL_FROM_ATTRIBUTE)
    local v50 = if Attribute2 then Attribute2 - GargoyleStatueUtil.getFeetPosition(p25) else Vector3.new(0, 0, 0)
    local v51 = Attribute ~= nil and Workspace:GetServerTimeNow() - Attribute < GargoyleStatueUtil.getFallDuration(v50.Y)

    if v49 or v51 then
        local function v52() -- line: 559
            -- upvalues: v48 (copy), clone (copy), Pivot (copy), Attribute (copy), v50 (copy), Workspace (copy), GargoyleBalance (copy), GargoyleStatueUtil (copy)
            local v53 = Workspace:GetServerTimeNow() - Attribute
            local v55 = math.clamp(v53 / GargoyleBalance.PETRIFY_DURATION, 0, 1)

            clone:PivotTo(Pivot + Vector3.new(0, v48.statuePoseLift * v55, 0) + GargoyleStatueUtil.getFallOffset(v50, v53))
        end

        local v58 = Workspace:GetServerTimeNow() - Attribute
        local v60 = math.clamp(v58 / GargoyleBalance.PETRIFY_DURATION, 0, 1)

        clone:PivotTo(Pivot + Vector3.new(0, v48.statuePoseLift * v60, 0) + GargoyleStatueUtil.getFallOffset(v50, v58))
        p27:GiveTask(RunService.RenderStepped:Connect(v52))
    else
        clone:PivotTo(Pivot + Vector3.new(0, v48.statuePoseLift, 0))
    end

    if not v49 then
        p24:applyStoneMaterial(clone)
    end

    clone.Parent = Workspace
    task.spawn(function() -- line: 579
        -- upvalues: p24 (copy), clone (copy), v49 (copy)
        return p24:holdStatuePose(clone, not v49)
    end)

    if v49 then
        task.spawn(function() -- line: 583
            -- upvalues: p24 (copy), clone (copy), Attribute (copy)
            return p24:petrify(clone, Attribute)
        end)
    end

    return clone
end

function self.watchFigureAwakening(p28, p29, p30) -- line: 589
    -- upvalues: Maid (copy), AWAKEN_START_ATTRIBUTE (copy)
    local v62

    local function v63() -- line: 591
        -- upvalues: p28 (copy), p29 (copy), p30 (copy), v62 (ref), Maid (copy), AWAKEN_START_ATTRIBUTE (copy)
        local Attribute = p29:GetAttribute(AWAKEN_START_ATTRIBUTE)

        if Attribute == nil or not p30.Parent then
            local v64 = v62

            if v64 ~= nil then
                v64:DoCleaning()
            end

            v62 = nil

            return nil
        end

        if v62 then
            return nil
        end

        local v65 = Maid.new()

        v62 = v65
        task.spawn(function() -- line: 606
            -- upvalues: Attribute (copy), v65 (copy), p28 (copy), p30 (copy)
            return p28:playFigureAwakening(p30, Attribute, v65)
        end)
    end

    v63()

    local connection = p29:GetAttributeChangedSignal(AWAKEN_START_ATTRIBUTE):Connect(v63)

    p30.Destroying:Once(function() -- line: 612
        -- upvalues: v62 (ref), connection (copy)
        connection:Disconnect()

        local v66 = v62

        if v66 ~= nil then
            v66:DoCleaning()
        end
    end)
end

function self.playFigureAwakening(p31, p32, p33, p34) -- line: 620
    -- upvalues: RunService (copy), Workspace (copy), GargoyleBalance (copy), STATUE_POSE_LIFT_ATTRIBUTE (copy)
    local v67 = p33 + GargoyleBalance.SWAP_DELAY

    if v67 <= Workspace:GetServerTimeNow() then
        return nil
    end

    local v68 = p31:createAwakeningCopy(p32)

    if not v68 then
        return nil
    end

    p34:GiveTask(v68)

    local function v69(p35) -- line: 631
        -- upvalues: p32 (copy)
        for _, descendant in p32:GetDescendants() do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = p35 and 1 or 0
            end
        end
    end

    v69(true)
    p34:GiveTask(function() -- line: 639
        -- upvalues: p32 (copy), v69 (copy)
        if p32.Parent then
            v69(false)
        end
    end)

    local Attribute = p32:GetAttribute(STATUE_POSE_LIFT_ATTRIBUTE)

    if Attribute == nil then
        Attribute = 0
    end

    local Pivot = p32:GetPivot()
    local v70 = v67 - p33

    p31:coverWithFadingStone(v68, p33, v70, p34)

    local v71 = Pivot - Vector3.new(0, Attribute, 0)
    local v72 = p33 + 0.2 - Workspace:GetServerTimeNow()

    if v72 > 0 then
        p34:GiveTask(task.delay(v72, function() -- line: 658
            -- upvalues: p31 (copy), v71 (copy)
            return p31:playStatueBreakoutEffect(v71)
        end))
    elseif v72 > -0.2 then
        p31:playStatueBreakoutEffect(v71)
    end

    task.spawn(function() -- line: 664
        -- upvalues: p31 (copy), p33 (copy), p34 (copy), v68 (copy), v70 (copy)
        return p31:playReverseStatueAnimation(v68, p33, v70, p34)
    end)
    p34:GiveTask(RunService.RenderStepped:Connect(function() -- line: 667
        -- upvalues: p33 (copy), v68 (copy), Attribute (ref), Pivot (copy), v70 (copy), Workspace (copy)
        local v74 = math.clamp((Workspace:GetServerTimeNow() - p33) / v70, 0, 1)

        if not (Attribute > 0) then
            return
        end

        v68:PivotTo(Pivot - Vector3.new(0, Attribute * v74, 0))
    end))
end

function self.createAwakeningCopy(_, p37) -- line: 676
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local gargoyle_minion = ReplicatedStorage.Assets.Misc:FindFirstChild("gargoyle_minion")

    if not (if gargoyle_minion == nil then gargoyle_minion else gargoyle_minion:IsA("Model")) then
        return nil
    end

    local clone = gargoyle_minion:Clone()

    clone.Name = "GargoyleAwakening"

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("BaseScript") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = descendant.Name == "HumanoidRootPart"
            descendant.CanCollide = false
            descendant.CanQuery = false
            descendant.CanTouch = false
        end
    end

    local Humanoid = clone:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        Humanoid.AutomaticScalingEnabled = false
        Humanoid.EvaluateStateMachine = false
        Humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
        Humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff

        if not Humanoid:FindFirstChildOfClass("Animator") then
            Instance.new("Animator").Parent = Humanoid
        end
    end

    local Scale = p37:GetScale()

    if Scale ~= 1 then
        clone:ScaleTo(Scale)
    end

    clone:PivotTo(p37:GetPivot())
    clone.Parent = Workspace

    return clone
end

function self.coverWithFadingStone(p38, p39, p40, p41, p42) -- line: 716
    -- upvalues: RunService (copy), Workspace (copy)
    local t18 = {}

    for _, descendant in p39:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" and not (descendant.Transparency >= 1) then
            table.insert(t18, {
                part = descendant,
                height = descendant.Position.Y
            })
        end
    end

    if #t18 == 0 then
        return nil
    end

    local n3 = 1e999
    local n4 = (-1e999)

    for _, v77 in t18 do
        local height = v77.height

        n3 = math.min(n3, height)
        n4 = math.max(n4, height)
    end

    local v79 = math.max(n4 - n3, 0.01)
    local t20 = {}

    for _, v80 in t18 do
        local part, height = v80.part, v80.height
        local v81 = p38:createStoneShell(part)

        if v81 then
            v81.Transparency = 0
            table.insert(t20, {
                shell = v81,
                depthFraction = math.clamp((n4 - height) / v79, 0, 1)
            })
        end
    end

    local connection

    connection = RunService.RenderStepped:Connect(function() -- line: 759
        -- upvalues: p40 (copy), p41 (copy), t20 (copy), connection (ref), Workspace (copy)
        local v83 = (Workspace:GetServerTimeNow() - p40) / p41

        for _, v84 in t20 do
            local shell = v84.shell
            local v85 = v84.depthFraction * 0.5
            local v87 = math.clamp((v83 - v85) / (1 - v85), 0, 1)

            shell.Transparency = v87 * v87 * (3 - v87 * 2)
        end

        if v83 >= 1 then
            connection:Disconnect()
        end
    end)
    p42:GiveTask(connection)
end

function self.playReverseStatueAnimation(_, p44, p45, p46, p47) -- line: 774
    -- upvalues: RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy)
    local Humanoid = p44:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildOfClass("Animator")
    end

    if not Humanoid then
        return nil
    end

    local track = Humanoid:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.TRANSFORM_INTO_STATUE))

    track.Priority = Enum.AnimationPriority.Action
    track.Looped = false
    p47:GiveTask(function() -- line: 787
        -- upvalues: track (copy)
        track:Stop(0)
        track:Destroy()
    end)
    track:Play(0, 1, 0)

    local elapsed = os.clock()

    while track.Length <= 0 and p44.Parent and os.clock() - elapsed < 2 do
        RunService.Heartbeat:Wait()
    end

    if not p44.Parent or track.Length <= 0 then
        return nil
    end

    local v89 = math.max(track.Length - 0.05, 0)
    local v90 = v89 / p46

    track.TimePosition = math.clamp(v89 - (Workspace:GetServerTimeNow() - p45) * v90, 0, v89)
    track:AdjustSpeed(-v90)

    local connection

    connection = RunService.Heartbeat:Connect(function() -- line: 807
        -- upvalues: track (copy), connection (ref)
        if track.TimePosition > 0.05 then
            return nil
        end

        connection:Disconnect()
        track:AdjustSpeed(0)
    end)
    p47:GiveTask(connection)
end

function self.createStoneShell(_, p49) -- line: 816
    -- upvalues: v9 (copy)
    local Archivable = p49.Archivable

    p49.Archivable = true

    local SpecialMesh = p49:FindFirstChildOfClass("SpecialMesh")
    local v92 = if SpecialMesh == nil then SpecialMesh else SpecialMesh.Archivable

    if SpecialMesh then
        SpecialMesh.Archivable = true
    end

    local clone = p49:Clone()

    p49.Archivable = Archivable

    if SpecialMesh and v92 ~= nil then
        SpecialMesh.Archivable = v92
    end

    if clone then
        local SpecialMesh2 = if SpecialMesh then clone:FindFirstChildOfClass("SpecialMesh") else nil

        if not SpecialMesh or SpecialMesh2 then
            for _, child in clone:GetChildren() do
                if not child:IsA("SpecialMesh") then
                    child:Destroy()
                end
            end

            local SpecialMesh = clone:FindFirstChildOfClass("SpecialMesh")

            if SpecialMesh then
                SpecialMesh.TextureId = ""
                SpecialMesh.Scale *= 1.04
                SpecialMesh.VertexColor = Vector3.new(1, 1, 1)
            end

            if clone:IsA("MeshPart") then
                clone.TextureID = ""
            end

            clone.Name = "PetrifyShell"
            clone.Size = p49.Size * 1.04
            clone.Material = Enum.Material.Slate
            clone.Color = v9
            clone.Transparency = 1
            clone.Anchored = false
            clone.Massless = true
            clone.CanCollide = false
            clone.CanQuery = false
            clone.CanTouch = false
            clone.CastShadow = false
            clone.CFrame = p49.CFrame

            local Weld = Instance.new("Weld")

            Weld.Part0 = p49
            Weld.Part1 = clone
            Weld.Parent = clone
            clone.Parent = p49

            return clone
        end

        clone:Destroy()
    end

    return nil
end

function self.applyStoneMaterial(_, p51) -- line: 877
    -- upvalues: v9 (copy)
    for _, descendant in p51:GetDescendants() do
        if descendant:IsA("Clothing") or descendant:IsA("ShirtGraphic") or descendant:IsA("Decal") or descendant:IsA("SurfaceAppearance") then
            descendant:Destroy()
        elseif descendant:IsA("BasePart") and descendant.Name ~= "HumanoidRootPart" then
            descendant.Material = Enum.Material.Slate
            descendant.Color = v9

            if descendant:IsA("MeshPart") then
                descendant.TextureID = ""
            end
        end
    end
end

function self.updateBodyStatueHighlights(p52) -- line: 890
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), ClientStore (copy), BedPlatingUtil (copy), BODY_STATUE_FIGURE_OWNER_ATTRIBUTE (copy), BODY_STATUE_OWNER_ATTRIBUTE (copy), GARGOYLE_STATUE_FIGURE_TAG (copy)
    local Team = Players.LocalPlayer:GetAttribute("Team")
    local teamBedStatus = ClientStore:getState().Bedwars.teamBedStatus
    local t22 = {}

    for _, v93 in CollectionService:GetTagged("gargoyle_statue") do
        if v93:IsDescendantOf(Workspace) then
            local Attribute = v93:GetAttribute(BODY_STATUE_OWNER_ATTRIBUTE)

            if Attribute ~= nil then
                local PlayerByUserId = Players:GetPlayerByUserId(Attribute)
                local v94 = if PlayerByUserId == nil then PlayerByUserId else PlayerByUserId:GetAttribute("Team")

                if PlayerByUserId and PlayerByUserId ~= Players.LocalPlayer and v94 ~= nil and v94 ~= Team and teamBedStatus[tostring(v94)] == BedPlatingUtil.BedStatus.BED_BROKEN then
                    local t23 = if v93:IsA("BasePart") then { v93 } else {}

                    for _, descendant in v93:GetDescendants() do
                        if descendant:IsA("BasePart") then
                            table.insert(t23, descendant)
                        end
                    end

                    for _, v95 in t23 do
                        if v95.Transparency < 1 then
                            t22[v95] = true
                        end
                    end
                end
            end
        end
    end

    for _, v96 in CollectionService:GetTagged(GARGOYLE_STATUE_FIGURE_TAG) do
        if v96:IsDescendantOf(Workspace) then
            local Attribute = v96:GetAttribute(BODY_STATUE_FIGURE_OWNER_ATTRIBUTE)

            if Attribute ~= nil then
                local PlayerByUserId = Players:GetPlayerByUserId(Attribute)
                local v97 = if PlayerByUserId == nil then PlayerByUserId else PlayerByUserId:GetAttribute("Team")

                if PlayerByUserId and PlayerByUserId ~= Players.LocalPlayer and v97 ~= nil and v97 ~= Team and teamBedStatus[tostring(v97)] == BedPlatingUtil.BedStatus.BED_BROKEN then
                    t22[v96] = true
                end
            end
        end
    end

    for v98, v99 in p52.bodyStatueHighlights do
        if t22[v98] == nil or not v99.Parent then
            v99:Destroy()
            p52.bodyStatueHighlights[v98] = nil
        end
    end

    for v100 in t22 do
        if p52.bodyStatueHighlights[v100] == nil then
            local Highlight = Instance.new("Highlight")

            Highlight.OutlineColor = Color3.fromRGB(255, 120, 120)
            Highlight.FillTransparency = 1
            Highlight.OutlineTransparency = 0
            Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            Highlight.Adornee = v100
            Highlight.Parent = v100
            p52.bodyStatueHighlights[v100] = Highlight
        end
    end
end

function self.crumble(p53, p54, p55) -- line: 972
    -- upvalues: AudioManager (copy), RunService (copy), TweenService (copy), Workspace (copy), GameSound (copy), v5 (copy), v6 (copy), v7 (copy), getJointKey (ref), readPose (copy)
    local v101 = readPose(p54)
    local Archivable = p54.Archivable

    p54.Archivable = true

    local clone = p54:Clone()

    p54.Archivable = Archivable

    if clone then
        clone.Name = "GargoyleCrumble"

        for v102 in clone:GetAttributes() do
            clone:SetAttribute(v102, nil)
        end

        for _, v103 in clone:GetTags() do
            clone:RemoveTag(v103)
        end

        local t24 = {}
        local t25 = {}

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("Humanoid") or descendant:IsA("BaseScript") or descendant:IsA("LayerCollector") or descendant:IsA("Highlight") then
                descendant:Destroy()
            elseif descendant:IsA("Motor6D") then
                local v104 = v101[getJointKey(descendant)]

                if v104 then
                    descendant.C0 *= v104
                end
            elseif descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = 0
                descendant.CanQuery = false
                descendant.CanTouch = false

                if descendant.Transparency >= 1 then
                    table.insert(t25, descendant)
                else
                    table.insert(t24, descendant)
                end

                descendant.Anchored = descendant.Name == "HumanoidRootPart"
                descendant.CanCollide = false
            end
        end

        clone.Parent = Workspace

        local function v105() -- line: 1017
            -- upvalues: p53 (copy), clone (copy), t24 (copy), t25 (copy), AudioManager (copy), TweenService (copy), GameSound (copy), v5 (copy), v6 (copy), v7 (copy)
            if not clone.Parent then
                return nil
            end

            p53:applyStoneMaterial(clone)

            local Position = clone:GetPivot().Position

            for _, descendant in clone:GetDescendants() do
                if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
                    descendant:Destroy()
                end
            end

            for _, v106 in t25 do
                v106.Anchored = true
            end

            for _, v107 in t24 do
                v107.Anchored = false
                v107.Massless = false
                v107.CanCollide = true
                v107.CollisionGroup = "Players"

                local v108 = v107.Position - Position
                local v109 = Vector3.new(v108.X, 0, v108.Z)

                v107.AssemblyLinearVelocity = (if v109.Magnitude > 0.01 then v109.Unit else Vector3.new(math.random() - 0.5, 0, math.random() - 0.5).Unit) * v7:NextNumber(v5.Min, v5.Max) + Vector3.new(0, v7:NextNumber(v6.Min, v6.Max), 0)
                v107.AssemblyAngularVelocity = Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * 12
            end

            p53:playStatueBreakoutEffect(clone:GetPivot())
            AudioManager:playAudio(GameSound.GARGOYLE_STATUE_BREAK, {
                position = Position
            })
            task.delay(1.5, function() -- line: 1051
                -- upvalues: t24 (copy), TweenService (copy)
                for _, v117 in t24 do
                    if v117.Parent then
                        TweenService:Create(v117, TweenInfo.new(0.6), {
                            Transparency = 1
                        }):Play()
                    end
                end
            end)
            task.delay(2.1, function() -- line: 1060
                -- upvalues: clone (copy)
                return clone:Destroy()
            end)
        end

        if p55 then
            local t26 = {}
            local n5 = 1e999
            local n6 = (-1e999)

            for _, v118 in t24 do
                n5 = math.min(n5, v118.Position.Y)
                n6 = math.max(n6, v118.Position.Y)
            end

            local v120 = math.max(n6 - n5, 0.01)

            for _, v121 in t24 do
                local v122 = p53:createStoneShell(v121)

                if v122 then
                    table.insert(t26, {
                        shell = v122,
                        heightFraction = math.clamp((v121.Position.Y - n5) / v120, 0, 1)
                    })
                end
            end

            AudioManager:playAudio(GameSound.GARGOYLE_TURN_TO_STONE, {
                position = clone:GetPivot().Position
            })

            local elapsed = os.clock()
            local connection

            connection = RunService.RenderStepped:Connect(function() -- line: 1093
                -- upvalues: clone (copy), v105 (copy), t26 (copy), elapsed (copy), connection (ref)
                if not clone.Parent then
                    connection:Disconnect()

                    return nil
                end

                local v124 = (os.clock() - elapsed) / 0.4

                for _, v125 in t26 do
                    local shell = v125.shell
                    local v126 = v125.heightFraction * 0.5
                    local v128 = math.clamp((v124 - v126) / (1 - v126), 0, 1)

                    shell.Transparency = 1 - v128 * v128 * (3 - v128 * 2)
                end

                if v124 < 1 then
                    return nil
                end

                connection:Disconnect()

                for _, v129 in t26 do
                    v129.shell:Destroy()
                end

                task.delay(0.15, v105)
            end)

            return
        end

        v105()
    end

    return nil
end

function self.playStatueBreakoutEffect(_, p57) -- line: 1118
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.FallingRockEffect:Clone()

    clone:PivotTo(p57)
    clone.Parent = Workspace

    for _, child in clone:GetChildren() do
        if child:IsA("Part") or child:IsA("WedgePart") then
            child.Anchored = false
        end
    end

    task.delay(2, function() -- line: 1127
        -- upvalues: clone (copy)
        return clone:Destroy()
    end)
end

function self.trackGargoyle(p58, p59) -- line: 1131
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), Workspace (copy), InventoryEntity (copy), GargoyleType (copy), t1 (copy)
    if not p59:IsA("Model") or p59:GetAttribute("GargoyleId") == nil then
        return nil
    end

    local PlayerUserId = p59:GetAttribute("PlayerUserId")

    if PlayerUserId == nil then
        return nil
    end

    local v130 = Maid.new()

    p58.gargoyleByUserId[PlayerUserId] = p59
    v130:GiveTask(function() -- line: 1143
        -- upvalues: p58 (copy), p59 (copy), PlayerUserId (copy)
        if p58.gargoyleByUserId[PlayerUserId] == p59 then
            p58.gargoyleByUserId[PlayerUserId] = nil
        end
    end)
    v130:GiveTask(p59.AncestryChanged:Connect(function(_, p61) -- line: 1148
        -- upvalues: v130 (copy)
        if p61 ~= nil then
            return nil
        end

        v130:DoCleaning()
    end))
    p58:setupAnimations(p59, v130)

    if not p59:IsDescendantOf(Workspace) then
        return nil
    end

    p58:setupAnimationMirror(p59, PlayerUserId, v130)

    if p58:getType(p59) == GargoyleType.GIANT then
        task.spawn(function() -- line: 1163
            -- upvalues: p59 (copy), v130 (copy), KnitClient (copy), Workspace (copy), t1 (copy)
            local v131 = KnitClient.Controllers.FootstepsController:hookCharacter(nil, p59, t1)

            if p59:IsDescendantOf(Workspace) then
                v130:GiveTask(v131)
            else
                v131:DoCleaning()
            end
        end)
    end

    p58:setupNametag(p59, PlayerUserId, v130)

    local PlayerByUserId = Players:GetPlayerByUserId(PlayerUserId)

    if PlayerByUserId then
        p58:mirrorOwnerArmor(p59, PlayerByUserId, v130)
    end

    local PlayerByUserId2 = Players:GetPlayerByUserId(PlayerUserId)

    if PlayerByUserId2 ~= nil then
        PlayerByUserId2 = PlayerByUserId2.Character
    end

    local v132 = PlayerByUserId2 and InventoryEntity:findEquippedValue(PlayerByUserId2, "HandInvItem")

    if not (if v132 == nil then v132 else v132:IsA("ObjectValue")) then
        return nil
    end

    local Value = v132.Value

    if Value ~= nil then
        Value = Value.Name
    end

    p58:setGargoyleHeldItem(p59, Value)
    v130:GiveTask(v132.Changed:Connect(function(p62) -- line: 1199
        -- upvalues: p58 (copy), p59 (copy)
        if p62 == nil then
            p58:setGargoyleHeldItem(p59, nil)
        end
    end))
end

function self.mirrorOwnerArmor(_, p64, p65, p66) -- line: 1205
    -- upvalues: ReplicatedStorage (copy), InventoryEntity (copy), WeldUtil (copy), AccessoryUtil (copy), ArmorItemSkinUtil (copy), ArmorSlot (copy)
    local Character = p65.Character

    if not Character then
        return nil
    end

    for _, v133 in {
            ArmorSlot.HELMET,
            ArmorSlot.CHESTPLATE,
            ArmorSlot.BOOTS
        } do
        local v134 = InventoryEntity:findEquippedValue(Character, "ArmorInvItem_" .. tostring(v133))

        if if v134 == nil then v134 else v134:IsA("ObjectValue") then
            local t28 = {}

            local function v135() -- line: 1220
                -- upvalues: p64 (copy), p65 (copy), v133 (copy), v134 (copy), t28 (ref), ReplicatedStorage (copy), WeldUtil (copy), AccessoryUtil (copy), ArmorItemSkinUtil (copy)
                for _, v136 in t28 do
                    v136:Destroy()
                end

                t28 = {}

                local Value = v134.Value

                if not (Value and p64.Parent) then
                    return nil
                end

                local v138 = ArmorItemSkinUtil.getArmorFolderName(Value.Name, Value:GetAttribute("ItemSkin"), v133, p65:GetAttribute("HasArmorEnchant") == true)
                local Assets = ReplicatedStorage:FindFirstChild("Assets")

                if Assets ~= nil then
                    Assets = Assets:FindFirstChild("Armor")
                end

                if Assets ~= nil then
                    Assets = Assets:FindFirstChild(v138)
                end

                if not Assets then
                    return nil
                end

                for _, child in Assets:GetChildren() do
                    if child:IsA("Accessory") then
                        local clone = child:Clone()

                        for _, descendant in clone:GetDescendants() do
                            if descendant:IsA("BasePart") then
                                descendant.Massless = true
                                descendant.CanCollide = false
                                descendant.CanQuery = false
                                descendant.CanTouch = false
                            end
                        end

                        AccessoryUtil:addAccessory(p64, clone)
                        table.insert(t28, clone)
                    end
                end

                WeldUtil:weldCharacterAccessories(p64)
            end

            v135()
            p66:GiveTask(v134.Changed:Connect(v135))
            p66:GiveTask(function() -- line: 1265
                -- upvalues: t28 (ref)
                for _, v139 in t28 do
                    v139:Destroy()
                end
            end)
        end
    end
end

function self.setupNametag(_, p68, p69, p70) -- line: 1272
    -- upvalues: Players (copy), GargoyleType (copy), GargoyleTypeUtil (copy), GamePlayerUtil (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p69)

    if not PlayerByUserId then
        return nil
    end

    local v140 = GargoyleTypeUtil.getDisplayName(GargoyleTypeUtil.getTypeOf(p68) or GargoyleType.REGULAR)

    local function v141() -- line: 1278
        -- upvalues: p68 (copy), PlayerByUserId (copy), v140 (copy), GamePlayerUtil (copy)
        p68:SetAttribute("CustomEntityName", v140 .. " Gargoyle (" .. GamePlayerUtil.getGamePlayer(PlayerByUserId):getDisplayName() .. ")")
    end

    p68:SetAttribute("CustomEntityName", v140 .. " Gargoyle (" .. GamePlayerUtil.getGamePlayer(PlayerByUserId):getDisplayName() .. ")")
    p70:GiveTask(PlayerByUserId:GetAttributeChangedSignal("DisguiseDisplayName"):Connect(v141))
end

function self.setupAnimationMirror(p71, p72, p73, p74) -- line: 1285
    -- upvalues: Players (copy), RunService (copy), InventoryEntity (copy), GargoyleItemUtil (copy), isEmoteAnimation (copy), t9 (copy)
    local PlayerByUserId = Players:GetPlayerByUserId(p73)
    local Character

    if PlayerByUserId ~= nil then
        Character = PlayerByUserId.Character

        if Character ~= nil then
            Character = Character:FindFirstChildOfClass("Humanoid")

            if Character ~= nil then
                Character = Character:FindFirstChildOfClass("Animator")
            end
        end
    else
        Character = PlayerByUserId
    end

    local Humanoid = p72:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid:FindFirstChildOfClass("Animator")
    end

    if not (Character and Humanoid) then
        return nil
    end

    local t30 = {}

    local function v142(p75) -- line: 1307
        -- upvalues: p71 (copy), p72 (copy), PlayerByUserId (copy), Humanoid (ref), t30 (copy), InventoryEntity (copy), GargoyleItemUtil (copy), isEmoteAnimation (copy), t9 (copy)
        local Animation = p75.Animation

        if not Animation or t30[p75] ~= nil or p75.Priority == Enum.AnimationPriority.Core then
            return nil
        end

        local v143 = PlayerByUserId

        if PlayerByUserId ~= nil then
            v143 = PlayerByUserId.Character
        end

        local v144 = v143 and InventoryEntity:findEquippedValue(v143, "HandInvItem")
        local v145 = if v144 == nil then v144 else v144:IsA("ObjectValue")
        local Value

        if v145 then
            Value = v144.Value

            if Value ~= nil then
                Value = Value.Name
            end
        end

        if not GargoyleItemUtil.canUseItem(p71:getType(p72), Value) or t9[Animation.Name] ~= nil or isEmoteAnimation(Animation.AnimationId) then
            return nil
        end

        local track = Humanoid:LoadAnimation(Animation)

        track.Priority = p75.Priority
        track.Looped = p75.Looped
        track:Play(0.1, p75.WeightTarget, p75.Speed)
        track.TimePosition = p75.TimePosition
        t30[p75] = track
        p75.Stopped:Once(function() -- line: 1362
            -- upvalues: p75 (copy), track (copy), t30 (copy)
            t30[p75] = nil
            track:Stop(0.1)
            track:Destroy()
        end)
    end

    local PlayingAnimationTracks = Character:GetPlayingAnimationTracks()

    for v146, v147 in PlayingAnimationTracks do
        v142(v147, v146 - 1, PlayingAnimationTracks)
    end

    p74:GiveTask(Character.AnimationPlayed:Connect(v142))
    p74:GiveTask(RunService.RenderStepped:Connect(function() -- line: 1375
        -- upvalues: t30 (copy)
        for v148, v149 in t30 do
            if v148.IsPlaying then
                if math.abs(v149.WeightTarget - v148.WeightTarget) > 0.001 then
                    v149:AdjustWeight(v148.WeightTarget, 0.1)
                end

                if math.abs(v149.Speed - v148.Speed) > 0.01 then
                    v149:AdjustSpeed(v148.Speed)
                end

                if math.abs(v149.TimePosition - v148.TimePosition) > 0.1 then
                    v149.TimePosition = v148.TimePosition
                end
            else
                t30[v148] = nil
                v149:Stop(0.1)
                v149:Destroy()
            end
        end
    end))
    p74:GiveTask(function() -- line: 1397
        -- upvalues: t30 (copy)
        for _, v153 in t30 do
            v153:Stop(0)
            v153:Destroy()
        end

        table.clear(t30)
    end)
end

function self.setupAnimations(_, p77, p78) -- line: 1405
    -- upvalues: RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GargoyleBalance (copy)
    local v154 = p77:WaitForChild("Humanoid", 2)
    local v155 = if v154 == nil then v154 else v154:WaitForChild("Animator", 2)
    local v156 = p77:WaitForChild("HumanoidRootPart", 2)

    if not p77:IsDescendantOf(Workspace) or not (v154 and v155 and v156) then
        return nil
    end

    local t31 = {
        idle = v155:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKELETON_IDLE)),
        run = v155:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SKELETON_WALK)),
        jump = v155:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.ROBLOX_DEFAULT_FREEFALL))
    }

    for _, v157 in pairs(t31) do
        v157.Priority = Enum.AnimationPriority.Movement
        p78:GiveTask(function() -- line: 1429
            -- upvalues: v157 (copy)
            v157:Stop(0)
            v157:Destroy()
        end)
    end

    local idle

    p78:GiveTask(RunService.Heartbeat:Connect(function() -- line: 1435
        -- upvalues: v156 (copy), t31 (copy), idle (ref), GargoyleBalance (copy)
        local AssemblyLinearVelocity = v156.AssemblyLinearVelocity
        local Magnitude = Vector3.new(AssemblyLinearVelocity.X, 0, AssemblyLinearVelocity.Z).Magnitude
        local idle2 = t31.idle

        if math.abs(AssemblyLinearVelocity.Y) > GargoyleBalance.AIRBORNE_VERTICAL_SPEED then
            idle2 = t31.jump
        elseif GargoyleBalance.RUNNING_SPEED < Magnitude then
            idle2 = t31.run
        end

        if idle2 == idle then
            return nil
        end

        local idle3 = idle

        if idle3 ~= nil then
            idle3:Stop(0.15)
        end

        idle2:Play(0.15)
        idle = idle2
    end))
end

function self.setGargoyleHeldItem(p79, p80, p81) -- line: 1455
    -- upvalues: GargoyleItemUtil (copy), ItemUtil (copy), WeldUtil (copy)
    for _, child in p80:GetChildren() do
        if child:GetAttribute("GargoyleHeldItem") == true then
            child:Destroy()
        end
    end

    if p81 == nil or not GargoyleItemUtil.canUseItem(p79:getType(p80), p81) then
        return nil
    end

    local v158 = ItemUtil.createItemInstance(p81)

    v158:SetAttribute("GargoyleHeldItem", true)

    local Scale = p80:GetScale()

    if Scale ~= 1 then
        local Model = Instance.new("Model")

        v158.Parent = Model
        Model:ScaleTo(Scale)
        v158.Parent = p80
        Model:Destroy()
    end

    v158.Parent = p80
    WeldUtil:weldAccessory(p80, v158)
end

function self.startControlling(p82, p83) -- line: 1483
    -- upvalues: Flamework (copy), SyncEventPriority (copy), KnitClient (copy), RunService (copy), UserInputService (copy), Workspace (copy), BlockEngineClientEvents (copy), ClientSyncEvents (copy), v2 (copy), GargoyleItemUtil (copy), GARGOYLE_PLACE_STATUE_MESSAGE (copy), ItemType (copy), t2 (copy)
    p82.controlMaid:DoCleaning()
    p82:mountReturnAbility()
    p82:mountControlFilter()

    local Humanoid = p83:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return nil
    end

    p82.controlMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(t2))
    p82.controlMaid:GiveTask(p82:followMovementModifiers(Humanoid))
    Workspace.CurrentCamera.CameraSubject = Humanoid
    p82:hidePlayerHotbar()
    p82.controlMaid:GiveTask(p82:mountGargoyleHotbar(p83))
    p82.controlMaid:GiveTask(p82:mountStatueDamageFlash())
    KnitClient.Controllers.EmoteController:setCanEmote(false)
    p82.controlMaid:GiveTask(function() -- line: 1505
        -- upvalues: KnitClient (copy)
        return KnitClient.Controllers.EmoteController:setCanEmote(true)
    end)

    local v159 = KnitClient.Controllers.MatchController:getQueueMeta()

    if v159 ~= nil then
        v159 = v159.allowMultipleKits
    end

    if v159 == true then
        p82.controlMaid:GiveTask(p82:blockOtherAbilities())
    end

    p82.controlMaid:GiveTask(RunService.RenderStepped:Connect(function() -- line: 1517
        -- upvalues: p82 (copy), Humanoid (copy), v2 (copy)
        Humanoid:Move(if p82.isSwapping then Vector3.new(0, 0, 0) else v2:GetMoveVector(), true)
    end))
    p82.controlMaid:GiveTask(p82:setupFirstPerson(p83, Humanoid))
    p82.controlMaid:GiveTask(p82:setupKnockback(p83))
    p82.controlMaid:GiveTask(BlockEngineClientEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p84) -- line: 1524
        -- upvalues: p82 (copy), p83 (copy), Flamework (copy), GargoyleItemUtil (copy), GARGOYLE_PLACE_STATUE_MESSAGE (copy), ItemType (copy)
        if p84.blockType == ItemType.TNT and not p82:getStats(p83).canPlaceTnt then
            p84:setCancelled(true)
        end

        if not p84:isCancelled() and GargoyleItemUtil.isStatueItem(p84.blockType) then
            p84:setCancelled(true)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = GARGOYLE_PLACE_STATUE_MESSAGE
            })
        end
    end))
    p82.controlMaid:GiveTask(ClientSyncEvents.StartLaunchProjectile:setPriority(SyncEventPriority.HIGHEST):connect(function(p85) -- line: 1537
        -- upvalues: p82 (copy), p83 (copy), GargoyleItemUtil (copy)
        if not GargoyleItemUtil.canUseItem(p82:getType(p83), p82:getLocalHandItemType()) then
            p85:setCancelled(true)
        end
    end))
    p82.controlMaid:GiveTask(ClientSyncEvents.BeginProjectileTargeting:setPriority(SyncEventPriority.HIGHEST):connect(function(p86) -- line: 1544
        -- upvalues: p82 (copy), p83 (copy), GargoyleItemUtil (copy)
        if not GargoyleItemUtil.canUseItem(p82:getType(p83), p86.handItem.itemType) then
            p86:setCancelled(true)
        end
    end))
    p82.controlMaid:GiveTask(ClientSyncEvents.StartConsuming:setPriority(SyncEventPriority.HIGHEST):connect(function(p87) -- line: 1550
        -- upvalues: p82 (copy), p83 (copy), GargoyleItemUtil (copy)
        if not GargoyleItemUtil.canUseItem(p82:getType(p83), p87.itemType) then
            p87:setCancelled(true)
        end
    end))
    p82.controlMaid:GiveTask(p82:showDisabledWhileHoldingUnusable(p83))
    p82.controlMaid:GiveTask(ClientSyncEvents.SwordSwing:setPriority(SyncEventPriority.HIGHEST):connect(function(p88) -- line: 1556
        -- upvalues: p82 (copy), p83 (copy)
        if p88:isCancelled() then
            return nil
        end

        p88:setCancelled(true)
        p82:swingGargoyleSword(p83, p88.swordType)
    end))
    p82.controlMaid:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 1563
        -- upvalues: Humanoid (copy)
        Humanoid.Jump = true
    end))
    p82.controlMaid:GiveTask(p83.AncestryChanged:Connect(function(_, p90) -- line: 1567
        -- upvalues: p82 (copy)
        if p90 ~= nil then
            return nil
        end

        if p82.isSwapping then
            p82.controlMaid:DoCleaning()

            return nil
        end

        p82:stopControlling()
    end))
end

function self.swingGargoyleSword(p91, p92, p93) -- line: 1580
    -- upvalues: Workspace (copy), CombatConstant (copy), getItemMeta (copy), default (copy)
    local sword = getItemMeta(p93).sword

    if not sword then
        return nil
    end

    local ServerTimeNow = Workspace:GetServerTimeNow()

    if ServerTimeNow - p91.lastGargoyleSwing < sword.attackSpeed * p91:getStats(p92).attackSpeedMultiplier then
        return nil
    end

    p91.lastGargoyleSwing = ServerTimeNow
    p91:playGargoyleSwingEffect(p92, p93)
    p91:playFirstPersonSwing(p93)

    local attackRange = sword.attackRange

    if attackRange == nil then
        attackRange = CombatConstant.RAYCAST_SWORD_CHARACTER_DISTANCE
    end

    local v161 = p91:findGargoyleSwordTarget(p92, attackRange)
    local GargoyleSwordSwing = default.Client:Get("GargoyleSwordSwing")

    if v161 ~= nil then
        v161 = v161:getInstance()
    end

    GargoyleSwordSwing:SendToServer({
        target = v161
    })
end

function self.findGargoyleSwordTarget(_, p95, p96) -- line: 1609
    -- upvalues: Players (copy), Workspace (copy), EntityUtil (copy), GargoyleLineOfSight (copy), GameWorldUtil (copy)
    local v162 = EntityUtil:getLocalPlayerEntity()

    if not v162 then
        return nil
    end

    local Pivot = p95:GetPivot()
    local PivotPosition = Pivot.Position
    local Character = Players.LocalPlayer.Character

    local function v163(p97) -- line: 1617
        -- upvalues: p95 (copy), p96 (copy), v162 (copy), PivotPosition (copy), Character (copy), Players (copy), GargoyleLineOfSight (copy)
        if not (p97 and p97:isAlive()) then
            return false
        end

        local v164 = p97:getInstance()

        if v164 == p95 or v164 == Players.LocalPlayer.Character or v164:GetAttribute("PlayerUserId") == Players.LocalPlayer.UserId or not v162:canAttack(p97) or (v164:GetPivot().Position - PivotPosition).Magnitude > p96 then
            return false
        end

        return GargoyleLineOfSight.canSee(p95, v164, if Character then { Character } else {})
    end

    local v165 = RaycastParams.new()

    v165.FilterType = Enum.RaycastFilterType.Exclude

    local t34 = {
        p95,
        Players.LocalPlayer.Character
    }

    local function v166(p98) -- line: 1640
        return p98 ~= nil
    end

    local t35 = {}
    local n7 = 0

    for v167, v168 in t34 do
        local _ = v167 - 1

        if v168 ~= nil == true then
            n7 += 1
            t35[n7] = v168
        end
    end

    v165.FilterDescendantsInstances = t35

    local UnitRay = Players.LocalPlayer:GetMouse().UnitRay
    local v169 = Workspace:Raycast(UnitRay.Origin, UnitRay.Direction * 100, v165)
    local v170, v171

    if v169 then
        v170 = EntityUtil:getEntity(v169.Instance)
        v171 = v163(v170)
    end

    if v169 and v171 then
        return v170
    end

    local v172 = PivotPosition + Pivot.LookVector * (p96 / 2)
    local n8 = 1e999
    local v173

    for _, v174 in (GameWorldUtil.getEntitiesWithinBox(CFrame.new(v172), (Vector3.new(p96, 6, p96)))) do
        if v163(v174) then
            local Magnitude = (v174:getInstance():GetPivot().Position - PivotPosition).Magnitude

            if Magnitude < n8 then
                v173 = v174
                n8 = Magnitude
            end
        end
    end

    return v173
end

function self.playGargoyleSwingEffect(_, p100, p101) -- line: 1680
    -- upvalues: AudioManager (copy), RandomUtil (copy), AnimationType (copy), GameAnimationUtil (copy), getItemMeta (copy), GameSound (copy)
    local sword = getItemMeta(p101).sword

    if not sword then
        return nil
    end

    local v175 = sword.swingAnimations or { AnimationType.SWORD_SWING }

    if #v175 ~= 0 then
        GameAnimationUtil:playAnimation(p100, RandomUtil.fromList(unpack(v175)))
    end

    local v176 = sword.swingSounds or {
        GameSound.SWORD_SWING_1,
        GameSound.SWORD_SWING_2
    }

    if #v176 ~= 0 then
        AudioManager:playAudio(RandomUtil.fromList(unpack(v176)), {
            position = p100:GetPivot().Position
        })
    end
end

function self.playFirstPersonSwing(_, p103) -- line: 1696
    -- upvalues: RandomUtil (copy), KnitClient (copy), AnimationType (copy), getItemMeta (copy)
    if not KnitClient.Controllers.ViewmodelController:isVisible() then
        return nil
    end

    local sword = getItemMeta(p103).sword

    if not sword or sword.skipSwingEffects or sword.swingAnimations and #sword.swingAnimations == 0 then
        return nil
    end

    local v177 = sword.firstPersonSwingAnimations or { AnimationType.FP_SWING_SWORD }

    if #v177 == 0 then
        return nil
    end

    KnitClient.Controllers.ViewmodelController:playAnimation(RandomUtil.fromList(unpack(v177)))
end

function self.getType(_, p105) -- line: 1714
    -- upvalues: GargoyleType (copy), GargoyleTypeUtil (copy)
    return GargoyleTypeUtil.getTypeOf(p105) or GargoyleType.REGULAR
end

function self.getLocalHandItemType(_) -- line: 1717
    -- upvalues: EntityUtil (copy)
    local v178 = EntityUtil:getLocalPlayerEntity()

    if v178 ~= nil then
        v178 = v178:getItemTypeInHand()
    end

    return v178
end

function self.showDisabledWhileHoldingUnusable(p107, p108) -- line: 1724
    -- upvalues: Flamework (copy), AbilityDisabled (copy), Maid (copy), src (copy), Players (copy), GargoyleItemUtil (copy)
    local v179 = Maid.new()
    local v180

    local function v181() -- line: 1727
        -- upvalues: p107 (copy), p108 (copy), v180 (ref), Flamework (copy), AbilityDisabled (copy), Maid (copy), src (copy), GargoyleItemUtil (copy)
        if GargoyleItemUtil.canUseItem(p107:getType(p108), p107:getLocalHandItemType()) then
            local v182 = v180

            if v182 ~= nil then
                v182:DoCleaning()
            end

            v180 = nil
        elseif not v180 then
            v180 = Maid.new()

            local v183 = v180

            v183:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(AbilityDisabled)))
        end
    end

    v181()

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("HandInvItem")
    end

    if if Character == nil then Character else Character:IsA("ObjectValue") then
        v179:GiveTask(Character.Changed:Connect(v181))
    end

    v179:GiveTask(function() -- line: 1753
        -- upvalues: v180 (ref)
        local v184 = v180

        if v184 ~= nil then
            v184 = v184:DoCleaning()
        end

        return v184
    end)

    return v179
end

function self.getStats(_, p110) -- line: 1762
    -- upvalues: GargoyleBalance (copy), GargoyleType (copy), GargoyleTypeUtil (copy)
    return GargoyleBalance.TYPE_STATS[GargoyleTypeUtil.getTypeOf(p110) or GargoyleType.REGULAR]
end

function self.playSwapCamera(p111, p112, p113) -- line: 1765
    -- upvalues: KnitClient (copy), TweenService (copy), Workspace (copy), BLOCK_SIZE (copy), t3 (copy)
    p111.swapCameraMaid:DoCleaning()

    local CurrentCamera = Workspace.CurrentCamera

    if not CurrentCamera then
        return nil
    end

    local swapCameraMaid = p111.swapCameraMaid

    p111.isSwapping = true
    swapCameraMaid:GiveTask(function() -- line: 1773
        -- upvalues: p111 (copy)
        p111.isSwapping = false
    end)
    swapCameraMaid:GiveTask(KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier(t3))

    local CameraType, CFrame = CurrentCamera.CameraType, CurrentCamera.CFrame
    local v186 = Vector3.new(0, BLOCK_SIZE / 2, 0)
    local FocusPosition = CurrentCamera.Focus.Position
    local v187 = p112 + v186 - FocusPosition

    CurrentCamera.CameraType = Enum.CameraType.Scriptable

    local v188 = TweenService:Create(CurrentCamera, TweenInfo.new(p113, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
        CFrame = CFrame + v187
    })

    v188:Play()
    swapCameraMaid:GiveTask(function() -- line: 1790
        -- upvalues: CurrentCamera (copy), CameraType (copy), v188 (copy)
        v188:Cancel()
        CurrentCamera.CameraType = CameraType
    end)
    swapCameraMaid:GiveTask(task.delay(p113 + 1, function() -- line: 1795
        -- upvalues: p111 (copy)
        p111.swapCameraMaid:DoCleaning()
    end))
end

function self.hidePlayerHotbar(p114) -- line: 1799
    -- upvalues: KnitClient (copy), Maid (copy)
    if p114.playerHotbarHiddenMaid then
        return nil
    end

    local v189 = Maid.new()

    p114.playerHotbarHiddenMaid = v189
    KnitClient.Controllers.HotbarController:hideHotbar("gargoyle-control")
    v189:GiveTask(function() -- line: 1806
        -- upvalues: p114 (copy), v189 (copy), KnitClient (copy)
        KnitClient.Controllers.HotbarController:unhideHotbar("gargoyle-control")

        if p114.playerHotbarHiddenMaid == v189 then
            p114.playerHotbarHiddenMaid = nil
        end
    end)
end

function self.mountGargoyleHotbar(p115, p116) -- line: 1813
    -- upvalues: Flamework (copy), GamepadAction (copy), Maid (copy), src (copy), ContextActionService (copy), Players (copy), AppConfiguration (copy), ClientStore (copy), default (copy), GargoyleHotbarApp (copy), getUsableHotbarSlots (copy), t4 (copy)
    local v190 = Maid.new()
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if PlayerGui then
        local v191 = p115:getType(p116)

        local function v192(p117) -- line: 1820
            -- upvalues: ClientStore (copy)
            return ClientStore:dispatch({
                type = "InventorySelectHotbarSlot",
                slot = p117
            })
        end

        local function v193(p118) -- line: 1826
            -- upvalues: default (copy)
            return default.Client:Get("GargoyleDropStoredItem"):SendToServer({
                itemType = p118
            })
        end

        local v194 = src.mount(src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            DisplayOrder = 10
        }, {
            src.createElement(GargoyleHotbarApp, {
                gargoyle = p116,
                gargoyleType = v191,
                onSelectSlot = v192,
                onDropStoredItem = v193
            })
        }), PlayerGui)

        v190:GiveTask(function() -- line: 1842
            -- upvalues: v194 (copy), src (copy)
            return src.unmount(v194)
        end)

        local v195 = getUsableHotbarSlots(v191)
        local hotbarSlot = ClientStore:getState().Inventory.observedInventory.hotbarSlot

        if #v195 ~= 0 and table.find(v195, hotbarSlot) == nil then
            ClientStore:dispatch({
                type = "InventorySelectHotbarSlot",
                slot = v195[1]
            })
        end

        local function v197(p119, p120) -- line: 1852
            -- upvalues: v190 (copy), v191 (copy), Flamework (copy), AppConfiguration (copy), ClientStore (copy), getUsableHotbarSlots (copy)
            v190:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
                action = p119,
                actionId = "gargoyle-" .. p119,
                boundFunction = function(_, p122) -- boundFunction | line: 1856
                    -- upvalues: p120 (copy), v191 (copy), Flamework (copy), AppConfiguration (copy), ClientStore (copy), getUsableHotbarSlots (copy)
                    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):isAppOpen(AppConfiguration.INVENTORY) then
                        return Enum.ContextActionResult.Pass
                    end

                    if p122 == Enum.UserInputState.Begin then
                        local v199 = getUsableHotbarSlots(v191)[p120 + 1]

                        if v199 ~= nil then
                            ClientStore:dispatch({
                                type = "InventorySelectHotbarSlot",
                                slot = v199
                            })
                        end
                    end

                    return Enum.ContextActionResult.Sink
                end,
                priority = Enum.ContextActionPriority.High.Value + 1
            }))
        end

        for v200, v201 in t4 do
            v197(v201, v200 - 1, t4)
        end

        ContextActionService:BindActionAtPriority("gargoyle-hotbar-gamepad", function(_, p124, p125) -- line: 1876
            -- upvalues: v191 (copy), GamepadAction (copy), ClientStore (copy), getUsableHotbarSlots (copy)
            if p124 ~= Enum.UserInputState.Begin then
                return Enum.ContextActionResult.Sink
            end

            local v202 = getUsableHotbarSlots(v191)

            if #v202 ~= 0 then
                local hotbarSlot = ClientStore:getState().Inventory.observedInventory.hotbarSlot
                local v203 = (table.find(v202, hotbarSlot) or 0) - 1
                local v204 = if p125.KeyCode == GamepadAction.HotbarRight then 1 else -1

                ClientStore:dispatch({
                    type = "InventorySelectHotbarSlot",
                    slot = v202[(if v203 == -1 then 0 else math.clamp(v203 + v204, 0, #v202 - 1)) + 1]
                })
            end

            return Enum.ContextActionResult.Sink
        end, false, Enum.ContextActionPriority.High.Value + 1, GamepadAction.HotbarRight, GamepadAction.HotbarLeft)
        v190:GiveTask(function() -- line: 1891
            -- upvalues: ContextActionService (copy)
            return ContextActionService:UnbindAction("gargoyle-hotbar-gamepad")
        end)
    end

    return v190
end

function self.blockOtherAbilities(_) -- line: 1896
    -- upvalues: Flamework (copy), v1 (copy), Maid (copy), AbilityId (copy), t5 (copy)
    local v209 = Maid.new()
    local v210 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")

    for _, v211 in v1.values(AbilityId) do
        if t5[v211] == nil then
            v209:GiveTask(v210:blockAbility(v211, "gargoyle-control"))
        end
    end

    return v209
end

function self.mountStatueDamageFlash(_) -- line: 1907
    -- upvalues: Maid (copy), src (copy), Players (copy), GargoyleStatueDamageFlash (copy)
    local v212 = Maid.new()
    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local Character = Players.LocalPlayer.Character

    if PlayerGui and Character then
        local v213 = src.mount(src.createElement("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = true,
            DisplayOrder = 20
        }, {
            src.createElement(GargoyleStatueDamageFlash, {
                character = Character
            })
        }), PlayerGui)

        v212:GiveTask(function() -- line: 1923
            -- upvalues: v213 (copy), src (copy)
            return src.unmount(v213)
        end)
    end

    return v212
end

function self.mountControlFilter(p128) -- line: 1928
    -- upvalues: src (copy), Players (copy), GargoyleControlFilter (copy), v8 (copy)
    if p128.controlFilterTree then
        return nil
    end

    local PlayerGui = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")

    if not PlayerGui then
        return nil
    end

    p128.controlFilterTree = src.mount(src.createElement("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true
    }, {
        src.createElement(GargoyleControlFilter, {
            transparency = 0.95,
            color = v8
        })
    }), PlayerGui)
end

function self.mountReturnAbility(p129) -- line: 1946
    -- upvalues: Flamework (copy), Maid (copy), AbilityId (copy), AbilityMeta (copy)
    if p129.returnAbilityMaid then
        return nil
    end

    local v214 = Maid.new()

    p129.returnAbilityMaid = v214
    v214:GiveTask(function() -- line: 1952
        -- upvalues: p129 (copy), v214 (copy)
        if p129.returnAbilityMaid == v214 then
            p129.returnAbilityMaid = nil
        end
    end)

    local v215 = false

    v214:GiveTask(function() -- line: 1958
        -- upvalues: v215 (ref)
        v215 = true
    end)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):enableAbility(AbilityId.GARGOYLE_RETURN, AbilityMeta[AbilityId.GARGOYLE_RETURN].triggerConfig):andThen(function(p130) -- line: 1962
        -- upvalues: v214 (copy), v215 (ref)
        if v215 then
            p130.Destroy()

            return nil
        end

        v214:GiveTask(p130)
    end)
end

function self.followMovementModifiers(_, p132) -- line: 1972
    -- upvalues: MathExtras (copy), KnitClient (copy), Maid (copy), RunService (copy), t2 (copy), t3 (copy)
    local v216 = Maid.new()
    local WalkSpeed = p132.WalkSpeed
    local n9 = 1

    v216:GiveTask(RunService.Heartbeat:Connect(function() -- line: 1976
        -- upvalues: p132 (copy), WalkSpeed (copy), n9 (ref), MathExtras (copy), KnitClient (copy), t2 (copy), t3 (copy)
        local n10 = 0
        local v217 = false
        local v218

        for v219 in KnitClient.Controllers.SprintController:getMovementStatusModifier():getModifiers() do
            if v219 ~= t2 and v219 ~= t3 then
                if v219.moveSpeedMultiplier ~= nil then
                    if v219.moveSpeedMultiplier == 0 then
                        v217 = true
                    else
                        n10 += MathExtras:getPercentFromMultiplier(v219.moveSpeedMultiplier)
                    end
                end

                if v219.constantSpeedMultiplier ~= nil then
                    v218 = v219.constantSpeedMultiplier
                end
            end
        end

        if v218 == nil then
            v218 = if v217 then 0 else MathExtras:getMultiplierFromPercent(n10)
        end

        if v218 == n9 then
            return nil
        end

        n9 = v218
        p132.WalkSpeed = WalkSpeed * v218
    end))
    v216:GiveTask(function() -- line: 2006
        -- upvalues: p132 (copy), WalkSpeed (copy)
        if p132.Parent then
            p132.WalkSpeed = WalkSpeed
        end
    end)

    return v216
end

function self.setupKnockback(_, p134) -- line: 2013
    -- upvalues: Workspace (copy), EntityDamageEventZap (copy), DamageType (copy), KnockbackUtil (copy)
    local n11 = (-1e999)

    return EntityDamageEventZap.On(function(p135, _, p137, p138, p139, p140) -- line: 2015
        -- upvalues: p134 (copy), n11 (ref), Workspace (copy), DamageType (copy), KnockbackUtil (copy)
        if p135 ~= p134 or p137 == DamageType.FALL or (if p140 == nil then p140 else p140.disabled) then
            return nil
        end

        local PrimaryPart = p134.PrimaryPart

        if not PrimaryPart or PrimaryPart.Anchored then
            return nil
        end

        local ServerTimeNow = Workspace:GetServerTimeNow()

        if ServerTimeNow - n11 <= 0.05 then
            return nil
        end

        n11 = ServerTimeNow

        local v220

        if p138 ~= nil then
            v220 = p138
        else
            local PrimaryPart

            if p139 ~= nil then
                PrimaryPart = p139.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end
            else
                PrimaryPart = p139
            end

            v220 = PrimaryPart
        end

        KnockbackUtil.applyKnockback(PrimaryPart, PrimaryPart.AssemblyMass, v220, p140)
    end)
end

function self.setupFirstPerson(_, p142, p143) -- line: 2051
    -- upvalues: KnitClient (copy), Maid (copy), RunService (copy), Workspace (copy)
    local v221 = Maid.new()
    local HumanoidRootPart = p142:FindFirstChild("HumanoidRootPart")
    local CurrentCamera = Workspace.CurrentCamera

    if HumanoidRootPart and CurrentCamera then
        local v222 = false

        local function v223(p144) -- line: 2059
            -- upvalues: p142 (copy)
            for _, descendant in p142:GetDescendants() do
                if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                    descendant.LocalTransparencyModifier = p144 and 1 or 0
                end
            end
        end

        local AutoRotate, CameraOffset = p143.AutoRotate, p143.CameraOffset
        local v225 = Vector3.new(0, 2 * (p142:GetScale() - 1), 0)

        RunService:BindToRenderStep("GargoyleFirstPerson", Enum.RenderPriority.Camera.Value + 1, function() -- line: 2080
            -- upvalues: p142 (copy), p143 (copy), HumanoidRootPart (copy), CurrentCamera (copy), v222 (ref), v223 (copy), AutoRotate (copy), CameraOffset (copy), v225 (copy), KnitClient (copy)
            local v227 = (CurrentCamera.CFrame.Position - CurrentCamera.Focus.Position).Magnitude < 1

            if v227 ~= v222 then
                v222 = v227
                p143.AutoRotate = not v227 and AutoRotate
                p143.CameraOffset = if v227 then v225 else CameraOffset

                if not v227 then
                    v223(false)
                end

                local v230 = not v227
                local NametagController = KnitClient.Controllers.NametagController

                if v230 then
                    NametagController:addGameNametag(p142)
                else
                    NametagController:removeGameNametag(p142)
                end
            end

            if not v222 then
                return nil
            end

            v223(true)

            local LookVector = CurrentCamera.CFrame.LookVector
            local v231 = Vector3.new(LookVector.X, 0, LookVector.Z)

            if v231.Magnitude < 0.01 then
                return nil
            end

            local HumanoidRootPartPosition = HumanoidRootPart.Position

            HumanoidRootPart.CFrame = CFrame.lookAt(HumanoidRootPartPosition, HumanoidRootPartPosition + v231)
        end)
        v221:GiveTask(function() -- line: 2111
            -- upvalues: p142 (copy), p143 (copy), v222 (ref), v223 (copy), AutoRotate (copy), CameraOffset (copy), KnitClient (copy), RunService (copy)
            RunService:UnbindFromRenderStep("GargoyleFirstPerson")

            if p143.Parent then
                p143.AutoRotate = AutoRotate
                p143.CameraOffset = CameraOffset
            end

            if p142.Parent then
                v223(false)

                if v222 then
                    KnitClient.Controllers.NametagController:addGameNametag(p142)
                end
            end
        end)
    end

    return v221
end

function self.stopControlling(p145) -- line: 2126
    -- upvalues: src (copy), Players (copy), Workspace (copy)
    p145.swapCameraMaid:DoCleaning()
    p145.controlMaid:DoCleaning()

    local returnAbilityMaid = p145.returnAbilityMaid

    if returnAbilityMaid ~= nil then
        returnAbilityMaid:DoCleaning()
    end

    local playerHotbarHiddenMaid = p145.playerHotbarHiddenMaid

    if playerHotbarHiddenMaid ~= nil then
        playerHotbarHiddenMaid:DoCleaning()
    end

    if p145.controlFilterTree then
        src.unmount(p145.controlFilterTree)
        p145.controlFilterTree = nil
    end

    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character:FindFirstChildOfClass("Humanoid")
    end

    if Character then
        Workspace.CurrentCamera.CameraSubject = Character
    end
end

function self.resetBodyAfterReturn(p146) -- line: 2150
    -- upvalues: Players (copy)
    p146.bodyReturnMaid:DoCleaning()

    local Character = Players.LocalPlayer.Character
    local v232 = if Character == nil then Character else Character:FindFirstChildOfClass("Humanoid")

    if Character ~= nil then
        Character = Character:FindFirstChild("HumanoidRootPart")
    end

    if v232 and Character then
        local function v233() -- line: 2166
            -- upvalues: p146 (copy), v232 (copy)
            p146.bodyReturnMaid:DoCleaning()

            if not v232.Parent or v232.Health <= 0 then
                return nil
            end

            v232:ChangeState(Enum.HumanoidStateType.Running)
        end

        if Character.Anchored then
            local bodyReturnMaid = p146.bodyReturnMaid
            local Anchored = Character:GetPropertyChangedSignal("Anchored")
            local Character2 = Character

            bodyReturnMaid:GiveTask(Anchored:Connect(function() -- line: 2178
                -- upvalues: p146 (copy), v233 (copy), Character2 (copy)
                if Character2.Anchored then
                    return nil
                end

                p146.bodyReturnMaid:DoCleaning()
                p146.bodyReturnMaid:GiveTask(task.delay(0.1, v233))
            end))
            p146.bodyReturnMaid:GiveTask(task.delay(3, function() -- line: 2186
                -- upvalues: p146 (copy)
                return p146.bodyReturnMaid:DoCleaning()
            end))

            return
        end

        p146.bodyReturnMaid:GiveTask(task.delay(0.1, v233))
    end

    return nil
end

function self.onKitLocalActivated(p147, p148) -- line: 2190
    -- upvalues: Flamework (copy), BlockEngine (copy), SyncEventPriority (copy), KnitClient (copy), src (copy), Players (copy), RunService (copy), BlockEngineClientEvents (copy), ClientSyncEvents (copy), AbilityId (copy), GargoyleBalance (copy), GargoyleStatueFootprint (copy), GargoyleTypeUtil (copy), GARGOYLE_NO_SPACE_MESSAGE (copy), getStatueLimitMessage (copy), default (copy), GargoyleCapacityUi (copy)
    p148:GiveTask(ClientSyncEvents.AbilityEnabled:connect(function(p149) -- line: 2194
        -- upvalues: p147 (copy), AbilityId (copy)
        if p149.ability.abilityId ~= AbilityId.GARGOYLE_SWAP_TARGET then
            return nil
        end

        p149.ability.getExtraData = function() -- line: 2198
            -- upvalues: p147 (copy)
            return p147.statueSelector:getTargetExtraData()
        end
    end))

    local connection = default.Client:Get("GargoyleSwapStart"):Connect(function(p150) -- line: 2203
        -- upvalues: p147 (copy)
        p147:playSwapCamera(p150.targetPosition, p150.duration)
    end)

    p148:GiveTask(function() -- line: 2206
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)

    local connection2 = default.Client:Get("GargoyleChangeTarget"):Connect(function(p151) -- line: 2209
        -- upvalues: p147 (copy)
        p147.swapCameraMaid:DoCleaning()

        if p151.entityInstance then
            p147.bodyReturnMaid:DoCleaning()
            p147:startControlling(p151.entityInstance)
        else
            p147:stopControlling()
            p147:resetBodyAfterReturn()
        end
    end)

    p148:GiveTask(function() -- line: 2220
        -- upvalues: connection2 (copy)
        return connection2:Disconnect()
    end)
    p148:GiveTask(Players.LocalPlayer.CharacterAdded:Connect(function() -- line: 2225
        -- upvalues: p147 (copy)
        local isSwapping = p147.isSwapping

        if not isSwapping then
            isSwapping = p147.playerHotbarHiddenMaid ~= nil or p147.returnAbilityMaid ~= nil or p147.controlFilterTree ~= nil
        end

        if isSwapping then
            p147:stopControlling()
        end
    end))
    p147.statueSelector:enable()
    p148:GiveTask(function() -- line: 2234
        -- upvalues: p147 (copy)
        return p147.statueSelector:disable()
    end)
    p148:GiveTask(BlockEngineClientEvents.PlaceBlock:setPriority(SyncEventPriority.HIGHEST):connect(function(p152) -- line: 2238
        -- upvalues: p147 (copy), Flamework (copy), BlockEngine (copy), Players (copy), GargoyleBalance (copy), GargoyleStatueFootprint (copy), GargoyleTypeUtil (copy), GARGOYLE_NO_SPACE_MESSAGE (copy), getStatueLimitMessage (copy)
        if p152:isCancelled() then
            return nil
        end

        local v234 = GargoyleTypeUtil.getTypeFromStatue(p152.blockType)

        if v234 ~= nil then
            local v235 = GargoyleStatueFootprint.getPositions(p152.blockType, p152.blockPosition, GargoyleStatueFootprint.getPlayerPlacementRotation(p152.blockPosition, BlockEngine:getCharacter(Players.LocalPlayer)))

            if GargoyleStatueFootprint.isFree(v235) then
                local v236 = p147:getLocalUsedStatueCapacity()

                if v236 + GargoyleBalance.TYPE_STATS[v234].capacityCost <= GargoyleBalance.MAX_STATUE_CAPACITY then
                    return nil
                end

                p152:setCancelled(true)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                    message = getStatueLimitMessage(v236, GargoyleBalance.MAX_STATUE_CAPACITY)
                })

                return
            end

            p152:setCancelled(true)
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/notification-controller@NotificationController"):sendErrorNotification({
                message = GARGOYLE_NO_SPACE_MESSAGE
            })
        end

        return nil
    end))

    local v237
    local v238 = true

    p148:GiveTask(function() -- line: 2268
        -- upvalues: v237 (ref), v238 (ref), src (copy)
        v238 = false

        if v237 then
            src.unmount(v237)
        end

        v237 = nil
    end)
    task.spawn(function() -- line: 2275
        -- upvalues: p147 (copy), v237 (ref), v238 (ref), KnitClient (copy), src (copy), Players (copy), GargoyleBalance (copy), GargoyleCapacityUi (copy)
        local v239 = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(GargoyleCapacityUi, {
            getUsed = function() -- getUsed | line: 2278
                -- upvalues: p147 (copy)
                return p147:getLocalUsedStatueCapacity()
            end,
            max = GargoyleBalance.MAX_STATUE_CAPACITY,
            isVisible = function() -- isVisible | line: 2282
                -- upvalues: p147 (copy), Players (copy)
                local v240 = p147.gargoyleByUserId[Players.LocalPlayer.UserId]

                if v240 ~= nil then
                    v240 = v240.Parent
                end

                return not v240
            end
        }))

        if not v238 then
            src.unmount(v239)

            return nil
        end

        v237 = v239
    end)

    local t37 = {}
    local n12 = 0

    p148:GiveTask(RunService.Heartbeat:Connect(function(p153) -- line: 2302
        -- upvalues: p147 (copy), t37 (copy), n12 (ref)
        n12 += p153

        if n12 < 0.25 then
            return nil
        end

        n12 = 0
        p147:updateStatueResourceBillboards(t37)
    end))
    p148:GiveTask(function() -- line: 2310
        -- upvalues: t37 (copy), src (copy)
        for _, v241 in t37 do
            src.unmount(v241)
        end

        table.clear(t37)
    end)
end

function self.updateStatueResourceBillboards(_, p155) -- line: 2317
    -- upvalues: src (copy), CollectionService (copy), Players (copy), Workspace (copy), GargoyleBalance (copy), BLOCK_SIZE (copy), GargoyleType (copy), GargoyleTypeUtil (copy), GargoyleStatueResourcesBillboard (copy)
    local UserId = Players.LocalPlayer.UserId
    local t38 = {}

    for _, v242 in CollectionService:GetTagged("gargoyle_statue") do
        if v242:IsA("BasePart") and v242:IsDescendantOf(Workspace) and v242:GetAttribute("PlacedByUserId") == UserId and v242:GetAttribute("GargoyleId") ~= nil then
            t38[v242] = true
        end
    end

    for v243, v244 in p155 do
        if t38[v243] == nil then
            src.unmount(v244)
            p155[v243] = nil
        end
    end

    for v245 in t38 do
        if p155[v245] == nil then
            local v246 = GargoyleTypeUtil.getTypeFromStatue(v245.Name) or GargoyleType.REGULAR
            local v247 = -BLOCK_SIZE / 2 + 5.5 * GargoyleBalance.TYPE_STATS[v246].modelScale

            p155[v245] = src.mount(src.createElement(GargoyleStatueResourcesBillboard, {
                statue = v245,
                heightOffset = v247 + 1.5
            }), Players.LocalPlayer:WaitForChild("PlayerGui"))
        end
    end
end

function self.getLocalUsedStatueCapacity(p156) -- line: 2354
    -- upvalues: CollectionService (copy), Players (copy), Workspace (copy), GargoyleBalance (copy), GargoyleTypeUtil (copy)
    local UserId = Players.LocalPlayer.UserId
    local n13 = 0

    for _, v248 in CollectionService:GetTagged("gargoyle_statue") do
        if v248:IsDescendantOf(Workspace) and v248:GetAttribute("PlacedByUserId") == UserId and v248:GetAttribute("GargoyleId") ~= nil then
            local v249 = GargoyleTypeUtil.getTypeFromStatue(v248.Name)

            if v249 ~= nil then
                n13 += GargoyleBalance.TYPE_STATS[v249].capacityCost
            end
        end
    end

    local v250 = p156.gargoyleByUserId[UserId]

    if if v250 == nil then v250 else v250.Parent then
        n13 += p156:getStats(v250).capacityCost
    end

    return n13
end

function self.onKitLocalDeactivated(p157) -- line: 2382
    p157:stopControlling()
end

function self.onKitReplicationActivated(p158, p159) -- line: 2385
    -- upvalues: CollectionService (copy), Players (copy), RunService (copy), Workspace (copy), GargoyleBalance (copy), GARGOYLE_RIG_TAG (copy), GARGOYLE_STATUE_FIGURE_TAG (copy), PETRIFY_START_ATTRIBUTE (copy), default (copy), SharedSyncEvents (copy)
    local connection = default.Client:Get("GargoyleCrumble"):Connect(function(p160) -- line: 2387
        -- upvalues: p158 (copy)
        local model = p160.model

        if model ~= nil then
            model = model.Parent
        end

        if not model then
            return nil
        end

        p158:crumble(p160.model, p160.petrify)
    end)

    p159:GiveTask(function() -- line: 2397
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)

    local connection2 = default.Client:Get("GargoyleSwordSwingEffect"):Connect(function(p161) -- line: 2401
        -- upvalues: p158 (copy)
        local gargoyle = p161.gargoyle

        if gargoyle ~= nil then
            gargoyle = gargoyle.Parent
        end

        if not gargoyle then
            return nil
        end

        p158:playGargoyleSwingEffect(p161.gargoyle, p161.itemType)
    end)

    p159:GiveTask(function() -- line: 2411
        -- upvalues: connection2 (copy)
        return connection2:Disconnect()
    end)

    for v251, v252 in (CollectionService:GetTagged(GARGOYLE_RIG_TAG)) do
        local _ = v251 - 1

        p158:trackGargoyle(v252)
    end

    p159:GiveTask(CollectionService:GetInstanceAddedSignal(GARGOYLE_RIG_TAG):Connect(function(p162) -- line: 2422
        -- upvalues: p158 (copy)
        return p158:trackGargoyle(p162)
    end))

    for v253, player in (Players:GetPlayers()) do
        local _ = v253 - 1

        p158:watchReturnToBody(player, p159)
    end

    p159:GiveTask(Players.PlayerAdded:Connect(function(p163) -- line: 2433
        -- upvalues: p158 (copy), p159 (copy)
        return p158:watchReturnToBody(p163, p159)
    end))

    local n14 = 0

    p159:GiveTask(RunService.Heartbeat:Connect(function(p164) -- line: 2439
        -- upvalues: p158 (copy), n14 (ref)
        n14 += p164

        if n14 < 0.25 then
            return nil
        end

        n14 = 0
        p158:updateBodyStatueHighlights()
    end))
    p159:GiveTask(function() -- line: 2447
        -- upvalues: p158 (copy)
        for _, v255 in p158.bodyStatueHighlights do
            v255:Destroy()
        end

        table.clear(p158.bodyStatueHighlights)
    end)
    p158:watchStatueBlocks(p159)

    local connection3 = default.Client:Get("GargoyleStatueCrumble"):Connect(function(p165) -- line: 2455
        -- upvalues: p158 (copy)
        local v256 = p158.statueFigures[p165.gargoyleId]

        if v256 == nil then
            v256 = p158.retiredStatueFigures[p165.gargoyleId]
        end

        if if v256 == nil then v256 else v256.Parent then
            p158:crumble(v256, false)
        end
    end)

    p159:GiveTask(function() -- line: 2474
        -- upvalues: connection3 (copy)
        return connection3:Disconnect()
    end)

    local function v257(p166) -- line: 2479
        -- upvalues: p158 (copy), Workspace (copy), GargoyleBalance (copy), PETRIFY_START_ATTRIBUTE (copy)
        if not p166:IsA("Model") then
            return nil
        end

        local Attribute = p166:GetAttribute(PETRIFY_START_ATTRIBUTE)
        local v258 = Attribute ~= nil and Workspace:GetServerTimeNow() - Attribute < GargoyleBalance.PETRIFY_DURATION + 1

        task.spawn(function() -- line: 2486
            -- upvalues: p166 (copy), v258 (copy), p158 (copy)
            return p158:holdStatuePose(p166, not v258)
        end)

        if v258 then
            task.spawn(function() -- line: 2491
                -- upvalues: p166 (copy), Attribute (copy), p158 (copy)
                return p158:petrify(p166, Attribute)
            end)
        end
    end

    local Tagged = CollectionService:GetTagged(GARGOYLE_STATUE_FIGURE_TAG)

    for v259, v260 in Tagged do
        v257(v260, v259 - 1, Tagged)
    end

    p159:GiveTask(CollectionService:GetInstanceAddedSignal(GARGOYLE_STATUE_FIGURE_TAG):Connect(v257))
    p159:GiveTask(SharedSyncEvents.HandItemRendered:connect(function(p167) -- line: 2502
        -- upvalues: p158 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p167.entity)

        if not PlayerFromCharacter then
            return nil
        end

        local v261 = p158.gargoyleByUserId[PlayerFromCharacter.UserId]

        if not v261 then
            return nil
        end

        p158:setGargoyleHeldItem(v261, p167.itemType)
    end))
end

function self.onKitReplicationDeactivated(_) -- line: 2516
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 2518
end

function self.onAbilityUsed(_, _, _) -- line: 2520
end

KnitClient.CreateController(self.new())

return nil
