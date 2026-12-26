-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, CollectionTagAdded, GameQueryUtil, AudioManager = out.AudioCategory, out.CollectionTagAdded, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService, TweenService = services.CollectionService, services.ReplicatedStorage, services.RunService, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local AxolotlKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "axolotl", "axolotl-kit").AxolotlKit
local AxolotlState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "axolotl", "axolotl-state").AxolotlState
local AxolotlType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "axolotl", "axolotl-type").AxolotlType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local PlaceUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "place-util").PlaceUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")

local function getAttachedToReference(p1) -- line: 29
    local AttachedTo = p1:FindFirstChild("AttachedTo")

    return if if AttachedTo == nil then AttachedTo else AttachedTo:IsA("ObjectValue") then AttachedTo else nil
end

local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 46
        return "AxolotlController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 52
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p2) -- line: 56
    -- upvalues: make (copy), Workspace (copy), KnitController (copy)
    KnitController.constructor(p2)
    p2.Name = "AxolotlController"
    p2.axolotlModelFolder = make("Folder", {
        Name = "AxolotlModel",
        Parent = Workspace
    })
end

function self.KnitStart(p3) -- line: 64
    -- upvalues: default (copy), CollectionTagAdded (copy), make (copy), Workspace (copy), KnitController (copy), PlaceUtil (copy)
    KnitController.KnitStart(p3)

    if PlaceUtil.isGameServer() then
        local v3 = Workspace:WaitForChild("AxolotlData", 10)

        if not (if v3 == nil then v3 else v3:IsA("Folder")) then
            default.Warn("[AxolotlController] AxolotlData folder was not available after 10 seconds.")

            return nil
        end

        p3.axolotlDataFolder = v3
    else
        p3.axolotlDataFolder = make("Folder", {
            Name = "AxolotlData",
            Parent = Workspace
        })
    end

    CollectionTagAdded("axolotl_data", function(p4) -- line: 83
        -- upvalues: p3 (copy)
        p3:createAxolotlModel(p4)
    end)
    CollectionTagAdded("axolotl_model", function(_) -- line: 86
    end)
end

function self.createAxolotlModel(p6, p7) -- line: 88
    -- upvalues: default (copy), AudioCategory (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), make (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), BedwarsKitSkin (copy), BedwarsKitSkinMeta (copy), AxolotlKit (copy), AxolotlState (copy), AxolotlType (copy), GameSound (copy), images (copy)
    local v4 = p7:WaitForChild("AttachedTo", 5)
    local v5 = p7:WaitForChild("AxolotlModel", 3)
    local v6 = p7:WaitForChild("Owner", 5)

    if v4 and v5 and v6 then
        local AttachedTo = p7:FindFirstChild("AttachedTo")

        if not (if AttachedTo == nil then AttachedTo else AttachedTo:IsA("ObjectValue")) then
            AttachedTo = nil
        end

        if not AttachedTo then
            return nil
        end

        local Value = p7.AxolotlModel.Value

        if Value and Value.Parent then
            return Value
        end

        local AxolotlSkin = p7:GetAttribute("AxolotlSkin")
        local v7 = false
        local v8 = false
        local v9 = false
        local v10 = false
        local v11 = false
        local v12 = false
        local v13 = false
        local v14 = false
        local v15 = false

        if p7.Parent ~= nil then
            v7 = true
        else
            v15 = true
        end

        local AxolotlType2, v16, t4

        if v7 then
            p7:GetAttribute("RandomFloat")
            AxolotlType2 = p7:GetAttribute("AxolotlType")
            v16 = Maid.new()

            local AncestryChanged = p7.AncestryChanged
            local v17 = v16

            AncestryChanged:Connect(function(_, p9) -- line: 112
                -- upvalues: v17 (copy)
                if p9 == nil then
                    v17:DoCleaning()
                end
            end)

            local v18 = AxolotlSkin == BedwarsKitSkin.AXOLOTL_REINDEER

            t4 = {}

            if v18 then
                v9 = true
            else
                v8 = true
            end
        end

        v7 = false

        if v8 then
            if AxolotlSkin == BedwarsKitSkin.AXOLOTL_EASTER_BUNNY then
                v10 = true
            else
                v7 = true
            end
        end

        v8 = false

        if v7 then
            if AxolotlSkin then
                v8 = true
            else
                v11 = true
            end
        end

        v7 = false

        if v8 then
            if BedwarsKitSkinMeta[AxolotlSkin].amy then
                v7 = true
            else
                v11 = true
            end
        end

        v8 = false

        if v11 then
            if AxolotlType2 == AxolotlType.BREAK_SPEED then
                v12 = true
            else
                v8 = true
            end
        end

        v11 = false

        if v8 then
            if AxolotlType2 == AxolotlType.DAMAGE then
                v13 = true
            else
                v11 = true
            end
        end

        v8 = false

        if v11 then
            if AxolotlType2 == AxolotlType.HEALTH_REGEN then
                v14 = true
            else
                v8 = true
            end
        end

        v11 = false

        if v8 then
            if AxolotlType2 == AxolotlType.SHIELD then
            end

            v11 = true
        end

        v8 = false

        local clone

        if v11 then
            clone = ReplicatedStorage.Assets.Misc.Axolotl.ShieldAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        v11 = false

        if v14 then
            clone = ReplicatedStorage.Assets.Misc.Axolotl.HealthRegenAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        v14 = false

        if v13 then
            clone = ReplicatedStorage.Assets.Misc.Axolotl.DamageAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        v13 = false

        if v12 then
            clone = ReplicatedStorage.Assets.Misc.Axolotl.BreakSpeedAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        v12 = false

        local amy

        if v7 then
            amy = BedwarsKitSkinMeta[AxolotlSkin].amy

            if AxolotlType2 == AxolotlType.BREAK_SPEED then
                v14 = true
            else
                v11 = true
            end
        end

        v7 = false

        if v11 then
            if AxolotlType2 == AxolotlType.DAMAGE then
                v8 = true
            else
                v7 = true
            end
        end

        v11 = false

        if v7 then
            if AxolotlType2 == AxolotlType.HEALTH_REGEN then
                v13 = true
            else
                v11 = true
            end
        end

        v7 = false

        if v11 then
            if AxolotlType2 == AxolotlType.SHIELD then
                v12 = true
            else
                v7 = true
            end
        end

        v11 = false

        local clone2

        if v7 then
            clone2 = amy.shieldAxolotl:Clone()
            t4[1] = clone2

            if amy.applyVariantAxolotlTextures then
                v11 = true
            else
                clone = clone2
                v15 = false
            end
        end

        if v11 then
            clone2.gills_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone2.torso_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone2.mouth_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone2.legs_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone2.eye_lids_mesh.Color = Color3.fromRGB(58, 101, 255)
            clone = clone2
            v15 = false
        end

        v11 = false

        local clone3

        if v12 then
            clone3 = amy.shieldAxolotl:Clone()
            t4[1] = clone3

            if amy.applyVariantAxolotlTextures then
                v11 = true
            else
                clone = clone3
                v15 = false
            end
        end

        if v11 then
            clone3.gills_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone3.torso_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone3.mouth_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone3.legs_mesh.TextureID = images.kits.axolotl.axolotl_controller_161
            clone3.eye_lids_mesh.Color = Color3.fromRGB(58, 101, 255)
            clone = clone3
            v15 = false
        end

        v11 = false

        local clone4

        if v13 then
            clone4 = amy.healthRegenAxolotl:Clone()
            t4[1] = clone4

            if amy.applyVariantAxolotlTextures then
                v11 = true
            else
                clone = clone4
                v15 = false
            end
        end

        v13 = false

        if v11 then
            clone4.gills_mesh.TextureID = images.kits.axolotl.axolotl_controller_151
            clone4.torso_mesh.TextureID = images.kits.axolotl.axolotl_controller_151
            clone4.mouth_mesh.TextureID = images.kits.axolotl.axolotl_controller_151
            clone4.legs_mesh.TextureID = images.kits.axolotl.axolotl_controller_151
            clone4.eye_lids_mesh.Color = Color3.fromRGB(255, 57, 202)
            clone = clone4
            v15 = false
        end

        v11 = false

        local clone5

        if v8 then
            clone5 = amy.damageAxolotl:Clone()
            t4[1] = clone5

            if amy.applyVariantAxolotlTextures then
                v11 = true
            else
                clone = clone5
                v15 = false
            end
        end

        v8 = false

        if v11 then
            clone5.gills_mesh.TextureID = images.kits.axolotl.axolotl_controller_141
            clone5.torso_mesh.TextureID = images.kits.axolotl.axolotl_controller_141
            clone5.mouth_mesh.TextureID = images.kits.axolotl.axolotl_controller_141
            clone5.legs_mesh.TextureID = images.kits.axolotl.axolotl_controller_141
            clone5.eye_lids_mesh.Color = Color3.fromRGB(255, 95, 55)
            clone = clone5
            v15 = false
        end

        v11 = false

        local clone6

        if v14 then
            clone6 = amy.breakAxolotl:Clone()
            t4[1] = clone6

            if amy.applyVariantAxolotlTextures then
                v11 = true
            else
                clone = clone6
                v15 = false
            end
        end

        v14 = false

        if v11 then
            clone6.gills_mesh.TextureID = images.kits.axolotl.axolotl_controller_131
            clone6.torso_mesh.TextureID = images.kits.axolotl.axolotl_controller_131
            clone6.mouth_mesh.TextureID = images.kits.axolotl.axolotl_controller_131
            clone6.legs_mesh.TextureID = images.kits.axolotl.axolotl_controller_131
            clone6.eye_lids_mesh.Color = Color3.fromRGB(124, 124, 124)
            clone = clone6
            v15 = false
        end

        v11 = false

        if v10 then
            if AxolotlType2 == AxolotlType.BREAK_SPEED then
                v14 = true
            else
                v11 = true
            end
        end

        v10 = false

        if v11 then
            if AxolotlType2 == AxolotlType.DAMAGE then
                v8 = true
            else
                v10 = true
            end
        end

        v11 = false

        if v10 then
            if AxolotlType2 == AxolotlType.HEALTH_REGEN then
                v13 = true
            else
                v11 = true
            end
        end

        v10 = false

        if v11 then
            if AxolotlType2 == AxolotlType.SHIELD then
            end

            v10 = true
        end

        if v10 then
            clone = ReplicatedStorage.Assets.Misc.AxolotlEaster.ShieldAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        if v13 then
            clone = ReplicatedStorage.Assets.Misc.AxolotlEaster.HealthRegenAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        if v8 then
            clone = ReplicatedStorage.Assets.Misc.AxolotlEaster.DamageAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        if v14 then
            clone = ReplicatedStorage.Assets.Misc.AxolotlEaster.BreakSpeedAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        if v9 then
            clone = ReplicatedStorage.Assets.Misc.Axolotl.ReindeerAxolotl:Clone()
            v15 = false
            t4[1] = clone
        end

        if v15 then
            return nil
        end

        local Descendants = clone:GetDescendants()

        local function v19(p10) -- line: 219
            if p10:IsA("BasePart") then
                p10.CastShadow = false
            end
        end

        for v20, v21 in Descendants do
            local _ = v20 - 1

            if v21:IsA("BasePart") then
                v21.CastShadow = false
            end
        end

        make("ObjectValue", {
            Name = "AxolotlData",
            Value = p7,
            Parent = clone
        })
        p7.AxolotlModel.Value = clone
        clone.Parent = p6.axolotlModelFolder
        CollectionService:AddTag(clone, "axolotl_model")

        local Beam = clone:FindFirstChild("Beam")

        if not (if Beam == nil then Beam else Beam:IsA("Beam")) then
            Beam = nil
        end

        v16:GiveTask(((function(p11)
            return function() -- line: 241
                -- upvalues: p11 (copy), p7 (copy)
                if p7.Parent and p7.AxolotlModel.Value == p11[1] then
                    p7.AxolotlModel.Value = nil
                end

                p11[1]:Destroy()
            end
        end)(t4)))
        v16:GiveTask(t4[1].AncestryChanged:Connect(function(_, p13) -- line: 247
            -- upvalues: p6 (copy), p7 (copy)
            if p13 == nil and p7.Parent then
                task.defer(function() -- line: 249
                    -- upvalues: p6 (copy), p7 (copy)
                    return p6:createAxolotlModel(p7)
                end)
            end
        end))

        local Animator = t4[1].AnimationController.Animator

        v16:GiveTask(((function(p14)
            return function() -- line: 255
                -- upvalues: p14 (copy)
                p14[1]:Destroy()
            end
        end)(t4)))

        for v24, descendant in (t4[1]:GetDescendants()) do
            local _ = v24 - 1

            if descendant:IsA("BasePart") then
                local AncestryChanged = descendant.AncestryChanged
                local v25 = v16

                v16:GiveTask(AncestryChanged:Connect(function(_, p16) -- line: 261
                    -- upvalues: v25 (copy)
                    if p16 == nil then
                        v25:DoCleaning()
                    end
                end))
            end
        end

        local AXOLOTL_IDLE, AXOLOTL_SWIM, AXOLOTL_ABILITY = AnimationType.AXOLOTL_IDLE, AnimationType.AXOLOTL_SWIM, AnimationType.AXOLOTL_ABILITY

        if AxolotlSkin == BedwarsKitSkin.AXOLOTL_REINDEER then
            AXOLOTL_IDLE = AnimationType.AXOLOTL_REINDEER_IDLE
            AXOLOTL_SWIM = AnimationType.AXOLOTL_REINDEER_SWIM
            AXOLOTL_ABILITY = AnimationType.AXOLOTL_REINDEER_ABILITY
        elseif AxolotlSkin == BedwarsKitSkin.AXOLOTL_EASTER_BUNNY then
            AXOLOTL_IDLE = AnimationType.AXOLOTL_EASTER_IDLE
            AXOLOTL_SWIM = AnimationType.AXOLOTL_EASTER_SWIM
            AXOLOTL_ABILITY = AnimationType.AXOLOTL_EASTER_ABILITY
        end

        local track, track2, track3

        if AXOLOTL_IDLE then
            local track2 = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AXOLOTL_IDLE))

            track = track2
            track2.Priority = Enum.AnimationPriority.Movement
        end

        if AXOLOTL_SWIM then
            local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AXOLOTL_SWIM))

            track2 = track
            track.Priority = Enum.AnimationPriority.Movement
            track:AdjustSpeed(2)
        end

        if AXOLOTL_ABILITY then
            local track = Animator:LoadAnimation(GameAnimationUtil:getAnimation(AXOLOTL_ABILITY))

            track3 = track
            track.Priority = Enum.AnimationPriority.Action
        end

        local n1 = 0
        local PrimaryPart = t4[1].PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.CFrame
        end

        if PrimaryPart == nil then
            PrimaryPart = CFrame.new()
        end

        local PrimaryPart2 = PrimaryPart
        local n2 = 0
        local v26 = "torso.001"

        if AxolotlSkin == BedwarsKitSkin.AXOLOTL_EASTER_BUNNY then
            v26 = "egg"
        end

        local AxolotlState2 = p7:GetAttribute("AxolotlState")
        local v27 = Maid.new()
        local v28 = (function(p17)
            return function(p18) -- line: 317
                -- upvalues: p17 (copy), AttachedTo (ref), AxolotlSkin (copy), AxolotlType2 (ref), Beam (ref), track (ref), track2 (ref), track3 (ref), n1 (ref), PrimaryPart2 (ref), n2 (ref), v26 (ref), AxolotlState2 (ref), v27 (copy), AudioCategory (copy), AudioManager (copy), make (copy), TweenService (copy), BedwarsKitSkinMeta (copy), AxolotlState (copy), AxolotlType (copy), GameSound (copy)
                n1 = tick()
                AxolotlState2 = p18

                local PrimaryPart = p17[1].PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.CFrame
                end

                if PrimaryPart == nil then
                    PrimaryPart = CFrame.new()
                end

                PrimaryPart2 = PrimaryPart
                v27:DoCleaning()

                if p18 == AxolotlState.IDLE then
                    if track then
                        local track2 = track

                        track2:Play()
                        track2.TimePosition = math.random() * 5
                        v27:GiveTask(function() -- line: 334
                            -- upvalues: track (ref)
                            local track2 = track

                            if track2 ~= nil then
                                track2:Stop()
                            end
                        end)
                    end
                elseif p18 == AxolotlState.SWIMMING_TO_ATTACHED then
                    local track = track2

                    if track ~= nil then
                        track:Play()
                    end

                    v27:GiveTask(function() -- line: 346
                        -- upvalues: track2 (ref)
                        local track = track2

                        if track ~= nil then
                            track:Stop()
                        end
                    end)
                elseif p18 == AxolotlState.ACTIVE then
                    local track2 = track3

                    if track2 ~= nil then
                        track2:Play()
                    end

                    local track4 = track

                    if track4 ~= nil then
                        track4:Play()
                    end

                    local Value = AttachedTo.Value

                    if Value ~= nil then
                        Value = Value:FindFirstChild("UpperTorso")

                        if Value ~= nil then
                            Value = Value:FindFirstChild("BodyFrontAttachment")
                        end
                    end

                    if Beam and (if Value == nil then Value else Value:IsA("Attachment")) then
                        Beam.Attachment1 = Value
                        Beam.Enabled = true

                        local v29 = true

                        v27:GiveTask(function() -- line: 382
                            -- upvalues: v29 (ref), Beam (ref)
                            v29 = false
                            Beam.Enabled = false
                        end)
                        task.spawn(function() -- line: 386
                            -- upvalues: v29 (ref), Beam (ref), TweenService (copy)
                            local n3 = 1

                            while v29 and Beam.Parent ~= nil do
                                local v30 = 0.4 + 0.2 * math.random()
                                local v31 = TweenService:Create(Beam, TweenInfo.new(v30), {
                                    CurveSize0 = n3 * -0.3,
                                    CurveSize1 = n3 * 0.3
                                })

                                v31:Play()
                                v31.Completed:Wait()
                                n3 *= -1
                            end
                        end)
                    end

                    v27:GiveTask(function() -- line: 400
                        -- upvalues: track (ref)
                        local track2 = track

                        if track2 ~= nil then
                            track2:Stop()
                        end
                    end)

                    local descendant

                    for v32, descendant2 in (p17[1]:GetDescendants()) do
                        local _ = v32 - 1

                        if descendant2.Name == v26 == true then
                            descendant = descendant2
                            break
                        end

                        descendant = nil
                    end

                    local v33 = make("BillboardGui", {
                        LightInfluence = 0,
                        MaxDistance = 60,
                        StudsOffsetWorldSpace = Vector3.new(0, 2.2, 0),
                        Parent = p17[1].PrimaryPart,
                        Adornee = descendant,
                        Size = UDim2.fromScale(5, 0.55)
                    })
                    local v34 = if AxolotlType2 == AxolotlType.DAMAGE then "Damage!"
                        elseif AxolotlType2 == AxolotlType.BREAK_SPEED then "Break Speed!"
                        elseif AxolotlType2 == AxolotlType.HEALTH_REGEN then "Health Regen!"
                        else "Shield!"
                    local v35 = make("TextLabel", {
                        BackgroundTransparency = 1,
                        BorderSizePixel = 0,
                        TextScaled = true,
                        Parent = v33,
                        Size = UDim2.fromScale(1, 1),
                        TextColor3 = Color3.fromRGB(255, 255, 255),
                        Font = Enum.Font.LuckiestGuy,
                        Text = v34
                    })

                    task.spawn(function() -- line: 447
                        -- upvalues: v35 (copy), TweenService (copy)
                        task.wait(1.1)
                        TweenService:Create(v35, TweenInfo.new(1), {
                            TextTransparency = 1
                        }):Play()
                    end)
                end

                local AXOLOTL_SWITCH_TARGETS = GameSound.AXOLOTL_SWITCH_TARGETS

                if AxolotlSkin and BedwarsKitSkinMeta[AxolotlSkin].amy then
                    AXOLOTL_SWITCH_TARGETS = BedwarsKitSkinMeta[AxolotlSkin].amy.buffSound
                end

                local AudioManager2, t5, PrimaryPart3, v36

                if p18 == AxolotlState.SWIMMING_TO_ATTACHED or p18 == AxolotlState.ACTIVE then
                    local v37 = tick()
                    local v38 = n2

                    if v37 - v38 > 1 then
                        n2 = tick()
                        AudioManager2 = AudioManager
                        t5 = {}
                        PrimaryPart3 = p17[1].PrimaryPart

                        if PrimaryPart3 ~= nil then
                            PrimaryPart3 = PrimaryPart3.Position
                        end

                        v36 = false
                    else
                        v36 = true
                    end
                else
                    v36 = true
                end

                if v36 then
                    return
                end

                if PrimaryPart3 == nil then
                    PrimaryPart3 = Vector3.new()
                end

                t5.position = PrimaryPart3
                t5.parent = p17[1].PrimaryPart
                t5.category = AudioCategory.EFFECTS
                AudioManager2:playAudio(AXOLOTL_SWITCH_TARGETS, t5)
            end
        end)(t4)

        v16:GiveTask(p7:GetAttributeChangedSignal("AxolotlState"):Connect(function() -- line: 480
            -- upvalues: p7 (copy), v28 (copy)
            v28(p7:GetAttribute("AxolotlState"))
        end))
        v28(p7:GetAttribute("AxolotlState"))

        local Value2 = AttachedTo.Value

        v16:GiveTask(AttachedTo.Changed:Connect(function() -- line: 486
            -- upvalues: AttachedTo (ref), Value2 (ref)
            Value2 = AttachedTo.Value
        end))

        local v40 = make("Part", {
            Size = Vector3.new(0, 0, 0),
            Transparency = 1,
            CanCollide = false,
            Anchored = true,
            Parent = t4[1],
            Children = {
                make("Attachment", {
                    Name = "Attachment"
                })
            }
        })
        local Attachment = v40:FindFirstChild("Attachment")

        if Beam and (if Attachment == nil then Attachment else Attachment:IsA("Attachment")) then
            Beam.Attachment0 = Attachment
        end

        GameQueryUtil:setQueryIgnored(v40, true)

        local descendant

        for v41, descendant2 in (t4[1]:GetDescendants()) do
            local _ = v41 - 1

            if descendant2.Name == v26 == true then
                descendant = descendant2
                break
            end

            descendant = nil
        end

        v16:GiveTask(RunService.RenderStepped:Connect(((function(p19)
            return function(_) -- line: 527
                -- upvalues: p19 (copy), p6 (copy), AxolotlType2 (ref), n1 (ref), PrimaryPart2 (ref), AxolotlState2 (ref), Value2 (ref), v40 (copy), descendant (ref), AxolotlKit (copy), AxolotlState (copy)
                local v42 = Value2

                if v42 ~= nil then
                    v42 = v42.PrimaryPart
                end

                if not (v42 and p19[1].PrimaryPart) then
                    return
                end

                local v43 = p6:getAngleFromAxolotlType(AxolotlType2) + tick() % 6 / 6 * -6.283185307179586
                local v46 = Vector3.new(math.cos(v43) * 3.5, 0.1, math.sin(v43) * 3.5)
                local v47 = Value2.PrimaryPart.CFrame + v46
                local v48 = tick() - n1
                local AxolotlState3 = AxolotlState2

                if AxolotlState3 == AxolotlState.IDLE then
                    local PrimaryPart = PrimaryPart2
                    local v50 = PrimaryPart:Lerp(v47, (math.clamp(v48 / 0.3, 0, 1)))

                    p19[1]:PivotTo(v50)
                else
                    local AxolotlState3 = AxolotlState2

                    if AxolotlState3 == AxolotlState.SWIMMING_TO_ATTACHED then
                        local PrimaryPart = PrimaryPart2
                        local v53 = PrimaryPart:Lerp(v47, (math.clamp(v48 / AxolotlKit.SWIM_TO_CHARACTER_TIME, 0, 1)))

                        if (v53.Position - v47.Position).Magnitude > 0.01 then
                            v53 = CFrame.new(v53.Position, v47.Position)
                        end

                        p19[1]:PivotTo(v53)
                    else
                        local AxolotlState3 = AxolotlState2

                        if AxolotlState3 == AxolotlState.ACTIVE then
                            local v55 = v47 + Vector3.new(0, 1.8, 0)
                            local PrimaryPart = PrimaryPart2
                            local v57 = PrimaryPart:Lerp(v55, (math.clamp(v48 / 0.3, 0, 1)))

                            p19[1]:PivotTo(v57)
                        end
                    end
                end

                v40.CFrame = descendant.TransformedWorldCFrame
            end
        end)(t4))))

        return t4[1]
    end

    default.Warn("[AxolotlController] Replicated data was incomplete for " .. p7.Name .. ".")

    return nil
end

function self.getAngleFromAxolotlType(_, p22) -- line: 577
    -- upvalues: AxolotlType (copy)
    if p22 == AxolotlType.SHIELD then
        return 0
    end

    if p22 == AxolotlType.DAMAGE then
        return 1.5707963267948966
    end

    if p22 == AxolotlType.BREAK_SPEED then
        return 3.141592653589793
    end

    if p22 == AxolotlType.HEALTH_REGEN then
        return 4.71238898038469
    end

    return 0
end

function self.createClientOnlyAxolotlData(p23, p24, p25) -- line: 591
    -- upvalues: make (copy), CollectionService (copy), AxolotlState (copy)
    local v59 = make("ObjectValue", {
        Name = p24.Name .. "_Axolotl",
        Parent = p23.axolotlDataFolder,
        Children = {
            make("ObjectValue", {
                Name = "AxolotlModel"
            }),
            make("ObjectValue", {
                Name = "Owner",
                Value = p24
            }),
            make("ObjectValue", {
                Name = "AttachedTo",
                Value = p24
            })
        }
    })

    v59:SetAttribute("AxolotlState", AxolotlState.IDLE)
    v59:SetAttribute("RandomFloat", math.random())
    v59:SetAttribute("AxolotlType", p25)
    v59:SetAttribute("AxolotlLastActiveTime", 0)
    CollectionService:AddTag(v59, "axolotl_data")

    return v59
end

function self.getAttachedAxolotls(_, p27) -- line: 613
    -- upvalues: CollectionService (copy)
    local axolotl_data = CollectionService:GetTagged("axolotl_data")
    local t6 = {}
    local n4 = 0

    for v60, v61 in axolotl_data do
        local _ = v60 - 1
        local AttachedTo = v61:FindFirstChild("AttachedTo")

        if not (if AttachedTo == nil then AttachedTo else AttachedTo:IsA("ObjectValue")) then
            AttachedTo = nil
        end

        if AttachedTo ~= nil then
            AttachedTo = AttachedTo.Value
        end

        if AttachedTo == p27 == true then
            n4 += 1
            t6[n4] = v61
        end
    end

    return t6
end

function self.getOwnedAxolotls(_, p29) -- line: 634
    -- upvalues: CollectionService (copy)
    local axolotl_data = CollectionService:GetTagged("axolotl_data")
    local t7 = {}
    local n5 = 0

    for v62, v63 in axolotl_data do
        local _ = v62 - 1

        if v63.Owner.Value == p29 == true then
            n5 += 1
            t7[n5] = v63
        end
    end

    return t7
end

KnitClient.CreateController(self.new())

return nil
