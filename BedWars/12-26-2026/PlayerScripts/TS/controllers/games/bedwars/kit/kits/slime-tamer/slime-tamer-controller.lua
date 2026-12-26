-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, DeviceType, DeviceUtil, GameQueryUtil = out.AudioCategory, out.DeviceType, out.DeviceUtil, out.GameQueryUtil
local RandomUtil, AudioManager, WatchCharacter, WatchCollectionTag = out.RandomUtil, out.AudioManager, out.WatchCharacter, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, RunService = services.CollectionService, services.Players, services.ReplicatedStorage, services.RunService
local Workspace = services.Workspace
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "slime-tamer", "slime-util")
local SlimeMeta, SlimeState, SlimeType = v1.SlimeMeta, v1.SlimeState, v1.SlimeType
local BedwarsImageId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "image", "image-id").BedwarsImageId
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 40
        return "SlimeTamerController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 46
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 50
    -- upvalues: make (copy), Workspace (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.SLIME_TAMER)
    p1.Name = "SlimeTamerController"
    p1.slimeModelFolder = make("Folder", {
        Name = "SlimeModelFolder",
        Parent = Workspace
    })
    p1.isPreloaded = false
end

function self.onKitLocalActivated(p2, _) -- line: 59
    -- upvalues: KnitClient (copy), AnimationType (copy), BedwarsImageId (copy), GameSound (copy)
    if not p2.isPreloaded then
        KnitClient.Controllers.PreloadController:runPreload({
            sounds = {
                GameSound.SLIME_ALERT_1,
                GameSound.SLIME_OK_1,
                GameSound.SLIME_ALERT_2,
                GameSound.SLIME_OK_2,
                GameSound.SLIME_ALERT_3,
                GameSound.SLIME_OK_3,
                GameSound.SLIME_ALERT_4,
                GameSound.SLIME_OK_4,
                GameSound.SLIME_BOUNCE_1,
                GameSound.SLIME_BOUNCE_2,
                GameSound.SLIME_BOUNCE_3,
                GameSound.SLIME_BOUNCE_4
            },
            animations = {
                AnimationType.SLIME_IDLE,
                AnimationType.SLIME_JUMP,
                AnimationType.SLIME_MOVEMENT
            },
            imageIds = {
                BedwarsImageId.SLIME_CYCLE,
                BedwarsImageId.SLIME_DIRECT
            }
        })
        p2.isPreloaded = true
    end
end

function self.onKitReplicationActivated(p4, p5) -- line: 69
    -- upvalues: WatchCharacter (copy), WatchCollectionTag (copy), KnitClient (copy), default (copy), Players (copy), Workspace (copy)
    task.spawn(function() -- line: 70
        -- upvalues: p4 (copy), default (copy), Workspace (copy)
        local v4 = Workspace:WaitForChild("SlimeDataFolder", 10)

        if not v4 then
            default.Warn("Timed out waiting for " .. Workspace:GetFullName() .. ".SlimeDataFolder")

            return nil
        end

        p4.slimeDataFolder = v4
    end)
    p5:GiveTask(WatchCollectionTag("SlimeData", function(p6) -- line: 78
        -- upvalues: p4 (copy)
        p4:createSlimeModel(p6)
    end))
    p5:GiveTask(WatchCharacter(function(p7, p8) -- line: 82
        -- upvalues: p4 (copy), KnitClient (copy), Players (copy)
        p8:GetAttributeChangedSignal("FrostySlimeSlow"):Connect(function() -- line: 83
            -- upvalues: p7 (copy), p8 (copy), p4 (copy), KnitClient (copy), Players (copy)
            if p8:GetAttribute("FrostySlimeSlow") ~= nil then
                if Players.LocalPlayer == p7 then
                    p4.speedMaid = KnitClient.Controllers.SprintController:getMovementStatusModifier():addModifier({
                        blockSprint = false,
                        moveSpeedMultiplier = p8:GetAttribute("FrostySlimeSlow")
                    })
                end
            elseif Players.LocalPlayer == p7 and p4.speedMaid then
                p4.speedMaid:Destroy()
                p4.speedMaid = nil
            end
        end)
    end))
end

function self.onKitLocalDeactivated(_) -- line: 100
end

function self.onKitReplicationDeactivated(_) -- line: 102
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 104
end

function self.onAbilityUsed(_, _, _) -- line: 106
end

function self.createSlimeModel(p17, p18) -- line: 108
    -- upvalues: AudioCategory (copy), DeviceType (copy), DeviceUtil (copy), GameQueryUtil (copy), RandomUtil (copy), AudioManager (copy), Maid (copy), make (copy), default (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), SlimeMeta (copy), SlimeState (copy), GameSound (copy)
    if not p18:WaitForChild("Following", 5) then
        default.Warn("Timed out waiting for " .. p18:GetFullName() .. ".Following")

        return nil
    end

    if p18:WaitForChild("Tamer", 5) then
        if p18.Parent == nil then
            return nil
        end

        p18:GetAttribute("Id")

        local SlimeType = p18:GetAttribute("SlimeType")
        local v5 = Maid.new()

        p18.AncestryChanged:Connect(function(_, p20) -- line: 125
            -- upvalues: v5 (copy)
            if p20 == nil then
                v5:DoCleaning()
            end
        end)

        local PlayerByUserId = Players:GetPlayerByUserId(p18.Tamer.Value)

        if not PlayerByUserId then
            return nil
        end

        local v6 = p17:getSlimeModel(SlimeType)
        local Name = v6.Name

        if PlayerByUserId ~= nil then
            PlayerByUserId = PlayerByUserId.Name
        end

        v6.Name = Name .. "_" .. PlayerByUserId

        local Descendants = v6:GetDescendants()

        local function v7(p21) -- line: 142
            if p21:IsA("BasePart") then
                p21.CastShadow = false
            end
        end

        for v8, v9 in Descendants do
            local _ = v8 - 1

            if v9:IsA("BasePart") then
                v9.CastShadow = false
            end
        end

        make("ObjectValue", {
            Name = "SlimeData",
            Value = p18,
            Parent = v6
        })
        v6.Parent = p17.slimeModelFolder
        CollectionService:AddTag(v6, "SlimeModel")
        v5:GiveTask(function() -- line: 157
            -- upvalues: v6 (copy)
            v6:Destroy()
        end)

        local Animator = v6.AnimationController.Animator

        for v10, descendant in (v6:GetDescendants()) do
            local _ = v10 - 1

            if descendant:IsA("BasePart") then
                v5:GiveTask(descendant.AncestryChanged:Connect(function(_, p23) -- line: 165
                    -- upvalues: v5 (copy)
                    if p23 == nil then
                        v5:DoCleaning()
                    end
                end))
            end
        end

        local function v11(p24) -- line: 175
            -- upvalues: v6 (copy)
            local Descendants = v6:GetDescendants()

            local function v12(p25) -- line: 177
                -- upvalues: p24 (copy)
                if p25:IsA("BasePart") then
                    p25.LocalTransparencyModifier = p24
                else
                    if not p25:IsA("ParticleEmitter") and not p25:IsA("Trail") and not p25:IsA("Beam") then
                        return
                    end

                    if p24 == 1 then
                        p25.Enabled = false
                    elseif p24 == 0 then
                        p25.Enabled = true
                    end
                end
            end

            for v13, v14 in Descendants do
                v12(v14, v13 - 1, Descendants)
            end
        end

        local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SLIME_IDLE))

        track.Priority = Enum.AnimationPriority.Movement
        track.Looped = true

        local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.SLIME_MOVEMENT))

        track2.Priority = Enum.AnimationPriority.Movement
        track2.Looped = true

        local n1 = 0
        local PrimaryPart = v6.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if PrimaryPart == nil then
            PrimaryPart = CFrame.new()
        end

        local PrimaryPart2 = PrimaryPart
        local n2 = 0
        local SlimeState2 = p18:GetAttribute("SlimeState")
        local v15 = Maid.new()

        local function v16(p26) -- line: 217
            -- upvalues: SlimeType (copy), v6 (copy), track (copy), track2 (copy), n1 (ref), PrimaryPart2 (ref), n2 (ref), SlimeState2 (ref), v15 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy), SlimeMeta (copy), SlimeState (copy), GameSound (copy)
            n1 = tick()
            SlimeState2 = p26

            local PrimaryPart = v6.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = PrimaryPart.CFrame
            end

            if PrimaryPart == nil then
                PrimaryPart = CFrame.new()
            end

            PrimaryPart2 = PrimaryPart
            v15:DoCleaning()

            if p26 == SlimeState.IDLE then
                if track ~= nil then
                    track:Play()
                end

                track.TimePosition = math.random() * 5
                v15:GiveTask(function() -- line: 236
                    -- upvalues: track (copy)
                    if track ~= nil then
                        track:Stop()
                    end
                end)
            elseif p26 == SlimeState.CHANGING_PLAYER then
                if track2 ~= nil then
                    track2:Play()
                end

                v15:GiveTask(function() -- line: 247
                    -- upvalues: track2 (copy)
                    if track2 ~= nil then
                        track2:Stop()
                    end
                end)
            end

            if p26 ~= SlimeState.CHANGING_PLAYER or not (tick() - n2 > 1) then
                return
            end

            n2 = tick()

            local t4 = {
                GameSound.SLIME_BOUNCE_1,
                GameSound.SLIME_BOUNCE_2,
                GameSound.SLIME_BOUNCE_3,
                GameSound.SLIME_BOUNCE_4
            }

            task.spawn(function() -- line: 258
                -- upvalues: t4 (copy), v6 (copy), AudioCategory (copy), RandomUtil (copy), AudioManager (copy)
                local n3 = 0
                local v17 = false

                while true do
                    if v17 then
                        n3 += 1
                    else
                        v17 = true
                    end

                    if not (n3 < 2) then
                        break
                    end

                    local v18 = RandomUtil.fromList(unpack(t4))
                    local PrimaryPart = v6.PrimaryPart

                    if PrimaryPart ~= nil then
                        PrimaryPart = PrimaryPart.Position
                    end

                    AudioManager:playAudio(v18, {
                        position = PrimaryPart,
                        parent = v6.PrimaryPart,
                        volumeMultiplier = 0.7,
                        category = AudioCategory.EFFECTS
                    })
                    task.wait(0.35)
                end
            end)
            task.delay(1, function() -- line: 288
                -- upvalues: SlimeType (copy), v6 (copy), AudioCategory (copy), AudioManager (copy), SlimeMeta (copy)
                local okSound = SlimeMeta[SlimeType].okSound
                local PrimaryPart = v6.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                local t6 = {
                    position = PrimaryPart,
                    volumeMultiplier = 0.7
                }

                t6.category = AudioCategory.EFFECTS
                AudioManager:playAudio(okSound, t6)
            end)
        end

        v5:GiveTask(p18:GetAttributeChangedSignal("SlimeState"):Connect(function() -- line: 305
            -- upvalues: p18 (copy), v16 (copy)
            v16(p18:GetAttribute("SlimeState"))
        end))
        v16(p18:GetAttribute("SlimeState"))

        local Value = p18.Following.Value
        local Value2 = Value
        local v20 = if Value ~= 0 and Value == Value and Value then Players:GetPlayerByUserId(Value) else nil

        p18.Following.Changed:Connect(function() -- line: 315
            -- upvalues: p18 (copy), SlimeType (copy), v6 (copy), v11 (copy), Value2 (ref), v20 (ref), Players (copy), ReplicatedStorage (copy), Workspace (copy), SlimeMeta (copy)
            local Pivot = v6:GetPivot()

            Value2 = p18.Following.Value

            local v21 = Value2 ~= 0

            v21 = v21 and Value2 == Value2 and Value2

            if v21 then
                v20 = Players:GetPlayerByUserId(Value2)
            end

            task.spawn(function() -- line: 322
                -- upvalues: Pivot (copy), SlimeType (copy), v6 (copy), v11 (copy), v20 (ref), ReplicatedStorage (copy), Workspace (copy), SlimeMeta (copy)
                local v22 = v20

                if v22 ~= nil then
                    v22 = v22.Character
                end

                if not (v22 and (v20.Character:GetPivot().Position - v6:GetPivot().Position).Magnitude > 50) then
                    return
                end

                v11(1)

                local clone = ReplicatedStorage.Assets.Effects.TeleportEffect:Clone()

                clone.Parent = Workspace

                local clone2 = ReplicatedStorage.Assets.Effects.AppearEffect:Clone()

                clone2.Parent = Workspace
                clone:PivotTo(Pivot)

                for v23, child in (clone:GetChildren()) do
                    local _ = v23 - 1

                    if child:IsA("ParticleEmitter") then
                        child.Color = ColorSequence.new(SlimeMeta[SlimeType].color)
                        child:Emit(15)
                    end
                end

                task.delay(0.8, function() -- line: 350
                    -- upvalues: clone (copy), clone2 (copy), SlimeType (copy), v6 (copy), SlimeMeta (copy)
                    clone:Destroy()
                    clone2:PivotTo(v6:GetPivot())

                    local Descendants = clone2:GetDescendants()

                    local function v24(p27) -- line: 354
                        -- upvalues: SlimeType (copy), SlimeMeta (copy)
                        if not p27:IsA("ParticleEmitter") then
                            return
                        end

                        p27.Color = ColorSequence.new(SlimeMeta[SlimeType].color)

                        if p27.Name == "Pulse" then
                            p27:Emit(1)
                        else
                            p27:Emit(10)
                        end
                    end

                    for v25, v26 in Descendants do
                        v24(v26, v25 - 1, Descendants)
                    end

                    task.delay(0.5, function() -- line: 367
                        -- upvalues: clone2 (copy)
                        clone2:Destroy()
                    end)
                end)
            end)
        end)

        local v27 = make("Part", {
            Size = Vector3.new(0, 0, 0),
            Transparency = 1,
            CanCollide = false,
            Anchored = true,
            Parent = v6
        })

        GameQueryUtil:setQueryIgnored(v27, true)
        GameQueryUtil:setQueryIgnored(v6, true)

        local Descendants2 = v6:GetDescendants()

        local function v28(p28) -- line: 385
            return p28.Name == "stretch.B"
        end

        local v29

        for v30, v31 in Descendants2 do
            local _ = v30 - 1

            if v31.Name == "stretch.B" == true then
                v29 = v31
                break
            end

            v29 = nil
        end

        local v32 = DeviceUtil.guessCurrentDeviceType() == DeviceType.Mobile

        v5:GiveTask(RunService.Heartbeat:Connect(function(_) -- line: 399
            -- upvalues: SlimeType (copy), v6 (copy), v11 (copy), n1 (ref), PrimaryPart2 (ref), SlimeState2 (ref), Value2 (ref), v20 (ref), v27 (copy), v29 (ref), v32 (copy), GameQueryUtil (copy), SlimeState (copy)
            if Value2 == nil or not v20 or not v20.Character or not v20.Character.PrimaryPart or not v6.PrimaryPart then
                return nil
            end

            local v33 = select(2, v20.Character.PrimaryPart:GetPivot():ToOrientation())
            local v34 = SlimeType % 6 / 6 * 6.283185307179586 - v33
            local v37 = Vector3.new(math.cos(v34) * 3.5, -2, math.sin(v34) * 3.5)
            local v38 = v20.Character.PrimaryPart.CFrame + v37
            local v39 = v38

            if not v32 then
                local v40 = RaycastParams.new()

                v40.CollisionGroup = "Players"
                v40.FilterDescendantsInstances = {
                    v6,
                    v20.Character
                }
                v40.FilterType = Enum.RaycastFilterType.Exclude

                local v41 = GameQueryUtil:raycast(v38.Position + Vector3.new(0, 9, 0), Vector3.new(0, -30, 0), v40, {
                    ignorePart = function(p30) -- ignorePart | line: 435
                        return p30.CanCollide == false
                    end
                })

                if if v41 == nil then v41 else v41.Position then
                    local v45 = Vector3.new(math.cos(v34) * 3.5, v41.Position.Y - v38.Position.Y - 1, math.sin(v34) * 3.5)

                    v39 = v20.Character.PrimaryPart.CFrame + v45
                end
            end

            local v46 = tick() - n1

            if SlimeState2 == SlimeState.IDLE then
                v11(0)
                v6:PivotTo((PrimaryPart2:Lerp(v39, (math.clamp(v46 / 0.3, 0, 1)))))
            elseif SlimeState2 == SlimeState.CHANGING_PLAYER then
                local v50 = PrimaryPart2:Lerp(v39, (math.clamp(v46 / 0.8, 0, 1)))

                if (v50.Position - v39.Position).Magnitude > 0.01 then
                    v50 = CFrame.new(v50.Position, v39.Position)
                end

                v6:PivotTo(v50)
            end

            v27.CFrame = v29.TransformedWorldCFrame
        end))

        return
    end

    default.Warn("Timed out waiting for " .. p18:GetFullName() .. ".Tamer")

    return nil
end

function self.getSlimeModel(_, p32) -- line: 470
    -- upvalues: ReplicatedStorage (copy), SlimeType (copy)
    if p32 == SlimeType.VOID then
        return (ReplicatedStorage.Assets.Misc.Slimes.VoidSlime:Clone())
    end

    if p32 == SlimeType.FROSTY then
        return (ReplicatedStorage.Assets.Misc.Slimes.FrostySlime:Clone())
    end

    if p32 == SlimeType.HEALING then
        return (ReplicatedStorage.Assets.Misc.Slimes.HealSlime:Clone())
    end

    if p32 == SlimeType.STICKY then
    end

    return (ReplicatedStorage.Assets.Misc.Slimes.StickySlime:Clone())
end

function self.getFollowingSlimeData(_, p34) -- line: 493
    -- upvalues: CollectionService (copy)
    local SlimeData = CollectionService:GetTagged("SlimeData")
    local t7 = {}
    local n4 = 0

    for v51, v52 in SlimeData do
        local _ = v51 - 1

        if v52.Following.Value == p34 == true then
            n4 += 1
            t7[n4] = v52
        end
    end

    return t7
end

function self.getTamedSlimeData(_, p36) -- line: 510
    -- upvalues: CollectionService (copy)
    local SlimeData = CollectionService:GetTagged("SlimeData")
    local t8 = {}
    local n5 = 0

    for v53, v54 in SlimeData do
        local _ = v53 - 1

        if v54.Tamer.Value == p36 == true then
            n5 += 1
            t8[n5] = v54
        end
    end

    return t8
end

function self.getTamedSlimeOfType(_, p38, p39) -- line: 527
    -- upvalues: CollectionService (copy)
    local SlimeData = CollectionService:GetTagged("SlimeData")
    local t9 = {}
    local n6 = 0

    for v55, v56 in SlimeData do
        local _ = v55 - 1

        if (v56.Tamer.Value == p38 and v56:GetAttribute("SlimeType") == p39) == true then
            n6 += 1
            t9[n6] = v56
        end
    end

    return t9
end

function self.getTamedSlimeTypes(p40, p41) -- line: 544
    local v57 = p40:getTamedSlimeData(p41)
    local t10 = {}

    for v58, v59 in v57 do
        local _ = v58 - 1
        local SlimeType = v59:GetAttribute("SlimeType")

        if table.find(t10, SlimeType) == nil then
            table.insert(t10, SlimeType)
        end
    end

    return t10
end

KnitClient.CreateController(self.new())

return nil
