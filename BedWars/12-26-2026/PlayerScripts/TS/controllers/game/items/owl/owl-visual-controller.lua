-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local getOwlTargetCharacter = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-target").getOwlTargetCharacter
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, AnimationUtil, RandomUtil, AudioManager = out.AudioCategory, out.AnimationUtil, out.RandomUtil, out.AudioManager
local WatchCollectionTag = out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local OwlBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "owl-balance-file").OwlBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local OwlStatus = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "owl", "owl-status").OwlStatus
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local OwlUtil = RuntimeLib.import(script, script.Parent, "owl-util").OwlUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 32
        return "OwlVisualController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 38
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 42
    -- upvalues: KnitController (copy), OwlBalance (copy)
    KnitController.constructor(p1)
    p1.Name = "OwlVisualController"
    p1.defaultSpeed = OwlBalance.OWL_DEFAULT_MOVEMENT_SPEED
    p1.animationMap = {}
end

function self.KnitStart(p2) -- line: 48
    -- upvalues: getOwlTargetCharacter (copy), WatchCollectionTag (copy), Players (copy), RunService (copy), KnitController (copy), OwlBalance (copy), OwlStatus (copy), default (copy), OwlUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:Get("OwlSummoned"):Connect(function(p3, p4, p5) -- line: 50
        -- upvalues: p2 (copy)
        p2:createClientOwl(p4, p3, p5)
        task.delay(0.5, function() -- line: 53
            -- upvalues: p3 (copy), p2 (copy)
            p2:startMeditateAnimation(p3)
        end)
    end)
    default.Client:Get("OwlDeattached"):Connect(function(p6) -- line: 57
        -- upvalues: p2 (copy)
        p2:removeClientOwl(p6)
        p2:endMeditateAnimation(p6)
    end)
    RunService.Heartbeat:Connect(function(p7) -- line: 61
        -- upvalues: p2 (copy), getOwlTargetCharacter (copy), Players (copy), OwlBalance (copy), OwlStatus (copy), OwlUtil (copy)
        for v3, v4 in OwlUtil.userOwlMap do
            local PlayerByUserId = Players:GetPlayerByUserId(v3)

            if PlayerByUserId then
                local v5 = OwlUtil:getOwlTarget(PlayerByUserId)

                if v5 then
                    local v6 = getOwlTargetCharacter(v5)

                    if v6 ~= nil then
                        v6 = v6.PrimaryPart

                        if v6 ~= nil then
                            v6 = v6.Position
                        end
                    end

                    if v6 then
                        local v7 = getOwlTargetCharacter(v5)

                        if v7 ~= nil then
                            v7 = v7:FindFirstChild("LeftUpperArm")

                            if v7 ~= nil then
                                v7 = v7:FindFirstChild("LeftShoulderAttachment")
                            end
                        end

                        local v8 = v6 + Vector3.new(1, 3, 1)
                        local Interacting = v4:GetAttribute("Interacting")

                        if Interacting ~= 0 and Interacting == Interacting and Interacting ~= "" then
                            Interacting = Interacting and v7
                        end

                        if Interacting ~= 0 and Interacting == Interacting and Interacting ~= "" and Interacting then
                            v8 = v7.WorldPosition + Vector3.new(0, 0.5, 0)
                        end

                        local PrimaryPart = v4.PrimaryPart

                        if PrimaryPart then
                            local v9 = if v8 == nil then v8 else (v8 - PrimaryPart.Position).Unit

                            if v9 ~= Vector3.new(nil, nil, nil) and v9 and v8 then
                                local defaultSpeed = p2.defaultSpeed
                                local OwlAiming = PlayerByUserId:GetAttribute("OwlAiming")

                                if OwlAiming ~= 0 and OwlAiming == OwlAiming and OwlAiming ~= "" and OwlAiming then
                                    defaultSpeed = OwlBalance.OWL_AIMING_MOVEMENT_SPEED
                                end

                                if v4:GetAttribute("Status") == OwlStatus.LIFTING then
                                    defaultSpeed = OwlBalance.OWL_LIFTING_MOVEMENT_SPEED
                                end

                                if (v4.PrimaryPart.Position - v8).Magnitude > 20 then
                                    defaultSpeed = OwlBalance.OWL_LIFTING_MOVEMENT_SPEED
                                end

                                local v10 = PrimaryPart.Position + v9 * (defaultSpeed * p7)
                                local Magnitude = (v10 - PrimaryPart.Position).Magnitude

                                if Magnitude == 0 or Magnitude ~= Magnitude then
                                    Magnitude = false
                                end

                                if Magnitude and not ((v10 - PrimaryPart.Position).Magnitude > (v8 - PrimaryPart.Position).Magnitude) then
                                    v8 = v10
                                end

                                PrimaryPart.Position = v8

                                local v11 = getOwlTargetCharacter(v5)

                                if v11 ~= nil then
                                    v11 = v11:GetPrimaryPartCFrame().LookVector.Unit
                                end

                                local Status = v4:GetAttribute("Status")
                                local FirstPerson = v4:GetAttribute("FirstPerson")

                                if Status == OwlStatus.DEFAULT or Status == OwlStatus.LIFTING then
                                    if FirstPerson == 0 then
                                        local PrimaryPartPosition = PrimaryPart.Position
                                        local v12 = v6 + Vector3.new(1, 3, 1)
                                        local v13 = v11 * 6

                                        PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition, v12 + v13)
                                    elseif FirstPerson ~= FirstPerson or FirstPerson == "" or not FirstPerson then
                                        local PrimaryPartPosition = PrimaryPart.Position
                                        local v16 = v6 + Vector3.new(1, 3, 1)
                                        local v17 = v11 * 6

                                        PrimaryPart.CFrame = CFrame.new(PrimaryPartPosition, v16 + v17)
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
    WatchCollectionTag("Owl", function(p8) -- line: 166
        -- upvalues: OwlStatus (copy), OwlUtil (copy)
        task.wait(0.5)

        local v18 = OwlUtil:getClientOwlFromServerOwl(p8)

        if not v18 then
            return nil
        end

        local Status = p8:GetAttribute("Status")

        if Status == 0 or Status ~= Status or Status == "" or not Status then
            p8:SetAttribute("Status", OwlStatus.DEFAULT)
            v18:SetAttribute("Status", OwlStatus.DEFAULT)
        end
    end)
end

function self.createClientOwl(p9, p10, p11, p12) -- line: 179
    -- upvalues: getOwlTargetCharacter (copy), AudioCategory (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), make (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy), OwlUtil (copy)
    local v19 = getOwlTargetCharacter(p10)

    if v19 ~= nil then
        v19 = v19.PrimaryPart
    end

    if not (v19 and p11.Character) then
        return nil
    end

    local v20 = p9:getKitSkinData(p11.Character)
    local clone = if if v20 == nil then v20 else v20.owlModel then v20.owlModel:Clone() else ReplicatedStorage.Assets.Effects.OwlShooter:Clone()

    clone.Name = "ClientOwl"

    local v21 = p9:getKitSkinData(p11.Character)
    local v22 = if v21 == nil then v21 else v21.owlFlySound

    AudioManager:createAudioPlayer(if v22 == "" or not v22 then GameSound.OWL_FLY else v21.owlFlySound, {
        rollOffMinDistance = 20,
        rollOffMaxDistance = 40,
        volume = 0.1,
        play = true,
        looping = true,
        category = AudioCategory.EFFECTS,
        parent = clone.PrimaryPart
    })

    local Position = v19.Position

    clone.PrimaryPart.Position = Position + Vector3.new(1, 3, 1)
    make("BodyForce", {
        Name = "OwlForce",
        Force = Vector3.new(0, Workspace.Gravity * clone.PrimaryPart.AssemblyMass, 0),
        Parent = clone.PrimaryPart
    })
    OwlUtil:setOwlClientModel(p11, clone)
    OwlUtil:setOwlTarget(p11, p10)
    OwlUtil:linkOwls(p12, clone)
    task.wait(0.45)
    clone.Parent = Workspace

    local v25 = AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.OWL_INTERACTION))

    p9:playCuteOwlSound(clone, p11)
    clone:SetAttribute("Interacting", true)

    if v25 ~= nil then
        v25.Stopped:Connect(function() -- line: 229
            -- upvalues: clone (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
            AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.OWL_FLY), {
                looped = true
            })
            clone:SetAttribute("Interacting", false)
        end)
    end

    if p10 ~= Players.LocalPlayer then
        return
    end

    local function v26(p13) -- line: 237
        -- upvalues: clone (copy), ReplicatedStorage (copy), Workspace (copy)
        clone.Parent = if p13 == 0 then ReplicatedStorage else Workspace
    end

    if KnitClient.Controllers.CameraPerspectiveController:getCameraPerspective() == 0 then
        clone.Parent = ReplicatedStorage
    else
        clone.Parent = Workspace
    end

    local connection = KnitClient.Controllers.CameraPerspectiveController.PerspectiveChanged:Connect(v26)

    clone.Destroying:Once(function() -- line: 242
        -- upvalues: connection (copy)
        return connection:Disconnect()
    end)
end

function self.removeClientOwl(_, p15) -- line: 247
    -- upvalues: RunService (copy), OwlUtil (copy)
    local v28 = OwlUtil:getOwlClientModelByUser(p15)

    if not v28 then
        return nil
    end

    local Descendants = v28:GetDescendants()

    local function v29(p16) -- line: 253
        return p16:IsA("MeshPart")
    end

    local t5 = {}
    local n1 = 0

    for v30, v31 in Descendants do
        local _ = v30 - 1

        if v31:IsA("MeshPart") == true then
            n1 += 1
            t5[n1] = v31
        end
    end

    local n2 = 0

    OwlUtil:deattachOwl(p15)

    local Descendants2 = v28:GetDescendants()

    local function v32(p17) -- line: 270
        if p17:IsA("ParticleEmitter") then
            p17:Emit(30)
        end
    end

    for v33, v34 in Descendants2 do
        local _ = v33 - 1

        if v34:IsA("ParticleEmitter") then
            v34:Emit(30)
        end
    end

    local connection

    connection = RunService.Heartbeat:Connect(function(p18) -- line: 279
        -- upvalues: v28 (copy), t5 (copy), n2 (ref), connection (ref)
        n2 += p18

        if n2 >= 1 then
            if v28 ~= nil then
                v28:Destroy()
            end

            connection:Disconnect()

            return nil
        end

        for v35, v36 in t5 do
            local _ = v35 - 1

            if v36:IsA("MeshPart") then
                v36.Transparency = n2
            end
        end
    end)
end

function self.startMeditateAnimation(p19, p20) -- line: 299
    -- upvalues: AnimationUtil (copy), ReplicatedStorage (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), InventoryUtil (copy)
    if not EntityUtil:getEntity(p20) then
        return nil
    end

    local v37 = AnimationUtil:playAnimation(p20, GameAnimationUtil:getAssetId(AnimationType.ZEN_HOVER), {
        looped = true
    })

    if v37 then
        p19.animationMap[p20] = v37
    end

    local v38 = InventoryUtil.getHandItem(p20)

    if v38 ~= nil then
        v38 = v38.itemType
    end

    if v38 then
        local Character = p20.Character

        if Character ~= nil then
            local v39 = Character:WaitForChild(v38, 3)

            if v39 ~= nil then
                v39:Destroy()
            end
        end
    end

    local clone = ReplicatedStorage.Assets.Effects.MeditateAura:Clone()
    local Character = p20.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position + Vector3.new(0, -2, 0)
        end
    end

    if Character then
        clone.PrimaryPart.Position = Character
        clone.Parent = p20.Character
    end
end

function self.endMeditateAnimation(p21, p22) -- line: 342
    local v40 = p21.animationMap[p22]

    if v40 then
        v40:Stop()
        v40:Destroy()
    end

    local Character = p22.Character

    if Character ~= nil then
        Character = Character:WaitForChild("MeditateAura", 3)
    end

    if Character ~= nil then
        Character:Destroy()
    end
end

function self.playCuteOwlSound(_, p24, p25) -- line: 360
    -- upvalues: RandomUtil (copy), OwlUtil (copy)
    local v41 = RandomUtil.fromList(unpack(OwlUtil:getOwlCuteSound(p25)))
    local PrimaryPart = p24.PrimaryPart

    if PrimaryPart ~= nil then
        PrimaryPart = PrimaryPart.Position
    end

    OwlUtil:playOwlVocalSound(v41, p25, PrimaryPart)
end

function self.getKitSkinData(_, p27) -- line: 370
    -- upvalues: KnitClient (copy), BedwarsKitSkinMeta (copy)
    local v43 = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(p27)]

    if v43.owl then
        return v43.owl
    end
end

KnitClient.CreateController(self.new())

return nil
