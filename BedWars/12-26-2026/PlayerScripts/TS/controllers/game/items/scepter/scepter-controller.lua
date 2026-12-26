-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local GameQueryUtil, MobileTouchType, AudioManager = out.GameQueryUtil, out.MobileTouchType, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ContextActionService, Players, ReplicatedStorage, RunService = services.ContextActionService, services.Players, services.ReplicatedStorage, services.RunService
local TweenService, Workspace = services.TweenService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local network = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network")
local EntityDamageEventZap, EntityHealEventZap = network.EntityDamageEventZap, network.EntityHealEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local InventoryUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "inventory", "inventory-util").InventoryUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local images = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "asphalt", "generated", "images")
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 41
        return "ScepterController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 47
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 51
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "ScepterController"
    p1.maid = Maid.new()
    p1.lowHealthTeammates = {}
    p1.isAngel = false
    p1.sessionId = 0
    p1.soundLock = false
    p1.isPreloaded = false
end

function self.KnitStart(p2) -- line: 61
    -- upvalues: KnitClient (copy), ContextActionService (copy), Players (copy), ClientSyncEvents (copy), HandKnitController (copy), ClientStore (copy), AbilityId (copy), ItemType (copy), default (copy)
    HandKnitController.KnitStart(p2)
    p2:runPreload()
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 64
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)

        if PlayerFromCharacter then
            p2.lowHealthTeammates[PlayerFromCharacter] = nil
        end
    end)
    ClientSyncEvents.AbilityUsed:connect(function(p4) -- line: 72
        -- upvalues: p2 (copy), ContextActionService (copy), Players (copy), AbilityId (copy), default (copy)
        if p4.userCharacter ~= Players.LocalPlayer.Character or p4.ability ~= AbilityId.PALADIN_ABILITY then
            return
        end

        ContextActionService:UnbindAction("Paladin Ability")

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p2.target)

        default.Client:Get("PaladinAbilityRequest"):SendToServer({
            target = PlayerFromCharacter
        })
        p2:destroyAngel()
        p2:removeTarget()
        p2.maid:DoCleaning()
    end)
    ClientSyncEvents.ItemConsumed:connect(function(p5) -- line: 84
        -- upvalues: p2 (copy), Players (copy), ClientStore (copy), ItemType (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entity:getInstance())

        if p5.itemType == ItemType.SCEPTER and PlayerFromCharacter == Players.LocalPlayer then
            ClientStore:dispatch({
                type = "UnequipItemInHand",
                equip = false
            })
            task.delay(0.8, function() -- line: 91
                -- upvalues: p2 (copy)
                p2:useAbility()
            end)
        end
    end)
    default.Client:Get("PaladinTeleport"):Connect(function(p6) -- line: 96
        -- upvalues: p2 (copy)
        p2:teleportEffect(p6.player, p6.targetPosition, p6.character, p6.oldPosition, p6.ascend)
    end)
end

function self.runPreload(p7) -- line: 100
    -- upvalues: KnitClient (copy), AnimationType (copy), GameSound (copy)
    if not p7.isPreloaded then
        KnitClient.Controllers.PreloadController:runPreload({
            animations = {
                AnimationType.PALADIN_JUMP,
                AnimationType.PALADIN_LAND,
                AnimationType.USE_CROSS
            },
            sounds = {
                GameSound.LANI_LANDING,
                GameSound.LANI_SUMMON,
                GameSound.LANI_ASCEND,
                GameSound.LANI_USE_STAFF,
                GameSound.LANI_DASH
            }
        })
        p7.isPreloaded = true
    end
end

function self.isRelevantItem(_, p9) -- line: 109
    -- upvalues: ItemType (copy)
    return p9.itemType == ItemType.SCEPTER
end

function self.onEnable(p10, _, _) -- line: 112
    -- upvalues: AudioManager (copy), KnitClient2 (copy), Players (copy), ClientSyncEvents (copy), EntityDamageEventZap (copy), EntityHealEventZap (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
    local v3

    p10:destroyAllHealthBar()

    local Team = Players.LocalPlayer.Team

    if Team ~= nil then
        for v4, player in (Team:GetPlayers()) do
            local _ = v4 - 1

            if player ~= Players.LocalPlayer then
                p10.lowHealthTeammates[player] = true
            end
        end
    end

    for v5 in p10.lowHealthTeammates do
        p10:createHealthBar(v5)
    end

    p10.cleanupDamageConnection = EntityDamageEventZap.On(function(p13, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 132
        -- upvalues: p10 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p13)

        if not PlayerFromCharacter or p10.lowHealthTeammates[PlayerFromCharacter] == nil then
            return nil
        end

        p10:updateHealthBar(PlayerFromCharacter)
    end)

    local v6 = EntityHealEventZap.On(function(p27, _, _, _) -- line: 146
        -- upvalues: p10 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p27)

        if not PlayerFromCharacter or p10.lowHealthTeammates[PlayerFromCharacter] == nil then
            return nil
        end

        p10:updateHealthBar(PlayerFromCharacter)
    end)

    p10.maid:GiveTask(function() -- line: 159
        -- upvalues: v6 (copy)
        v6()
    end)
    ClientSyncEvents.NewHandItem:connect(function(p31) -- line: 162
        -- upvalues: Players (copy)
        local Untargetable = Players.LocalPlayer:GetAttribute("Untargetable")

        if Untargetable ~= 0 and Untargetable == Untargetable and Untargetable ~= "" and Untargetable then
            p31:setCancelled(true)
        end
    end)
    ClientSyncEvents.StartConsuming:connect(function(p32) -- line: 168
        -- upvalues: p10 (copy), v3 (ref), AudioManager (copy), KnitClient2 (copy), AnimationType (copy), ItemType (copy), GameSound (copy)
        if p32:isCancelled() then
            return nil
        end

        local audioPlayer = p10.audioPlayer

        if audioPlayer ~= nil then
            audioPlayer = audioPlayer.Asset
        end

        if audioPlayer == GameSound.LANI_SUMMON then
            local audioPlayer = p10.audioPlayer

            if audioPlayer ~= nil then
                audioPlayer:Stop()
            end
        end

        if p32.itemType == ItemType.SCEPTER then
            p10.audioPlayer = AudioManager:playAudioPlayer(GameSound.LANI_SUMMON, {
                volumeMultiplier = 0.4
            })
        end

        v3 = KnitClient2.Controllers.ViewmodelController:playAnimation(AnimationType.FP_SHIELD_USE)
    end)
    ClientSyncEvents.StopConsuming:connect(function(p33) -- line: 189
        -- upvalues: p10 (copy), v3 (ref), ItemType (copy)
        local v7 = v3

        if v7 ~= nil then
            v7:Stop()
        end

        local v8 = v3

        if v8 ~= nil then
            v8:Destroy()
        end

        if p33.itemType ~= ItemType.SCEPTER or not p33.completed then
            if p33.itemType == ItemType.SCEPTER and not p33.completed and not p10.soundLock then
                local audioPlayer = p10.audioPlayer

                if audioPlayer ~= nil then
                    audioPlayer:Stop()
                end
            end
        else
            p10.soundLock = true
            task.delay(0.2, function() -- line: 200
                -- upvalues: p10 (copy)
                p10.soundLock = false
            end)
        end
    end)
end

function self.onDisable(p34) -- line: 211
    -- upvalues: GameSound (copy)
    p34:destroyAllHealthBar()

    local v9 = not p34.angel

    if v9 then
        local audioPlayer = p34.audioPlayer

        if audioPlayer ~= nil then
            audioPlayer = audioPlayer.Asset
        end

        v9 = audioPlayer == GameSound.LANI_SUMMON
    end

    if v9 then
        local audioPlayer = p34.audioPlayer

        if audioPlayer ~= nil then
            audioPlayer:Stop()
        end
    end

    local cleanupDamageConnection = p34.cleanupDamageConnection

    if cleanupDamageConnection ~= nil then
        cleanupDamageConnection()
    end

    local healConnection = p34.healConnection

    if healConnection ~= nil then
        healConnection:Disconnect()
    end
end

function self.useAbility(p35) -- line: 236
    -- upvalues: Flamework (copy), MobileTouchType (copy), make (copy), RunService (copy), Workspace (copy), AbilityId (copy), EntityUtil (copy), getItemMeta (copy), ItemType (copy), images (copy)
    p35.sessionId += 1

    local sessionId = p35.sessionId

    p35.maid:DoCleaning()
    p35:summonAngel()

    local maid = p35.maid
    local v10 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController")
    local PALADIN_ABILITY = AbilityId.PALADIN_ABILITY
    local image = getItemMeta(ItemType.SCEPTER).image

    if image == nil then
        image = ""
    end

    local t4 = {
        abilityButton = {
            icon = image
        }
    }

    t4.abilityType = "ItemPrimary"
    maid:GiveTask(v10:enableAbility(PALADIN_ABILITY, t4):expect())

    local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "Paladin Ability",
        boundFunction = function(_, p37, _) -- boundFunction | line: 260
            -- upvalues: Flamework (copy), AbilityId (copy)
            if p37 ~= Enum.UserInputState.Begin then
                return nil
            end

            Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.PALADIN_ABILITY)
        end,
        mobile = {
            touchType = MobileTouchType.TouchTap,
            mobileBoundFunction = function() -- mobileBoundFunction | line: 268
                -- upvalues: Flamework (copy), AbilityId (copy)
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):useAbility(AbilityId.PALADIN_ABILITY)
            end
        }
    })

    p35.maid:GiveTask(v11)
    p35.maid:GiveTask(RunService.Heartbeat:Connect(function() -- line: 274
        -- upvalues: p35 (copy), make (copy), Workspace (copy), EntityUtil (copy), images (copy)
        local CurrentCamera = Workspace.CurrentCamera

        if CurrentCamera ~= nil then
            CurrentCamera = CurrentCamera.CFrame
        end

        if not (CurrentCamera and EntityUtil:getLocalPlayerEntity()) then
            p35:removeTarget()

            return nil
        end

        local v13 = p35:getTargetTeammates(CurrentCamera * Vector3.new(0, 0, -600), 600)
        local Unit = Ray.new(CurrentCamera.Position, CurrentCamera.LookVector).Unit
        local n1 = 1e999
        local v14

        for _, v15 in v13 do
            local Position = v15:getInstance():GetPrimaryPartCFrame().Position
            local v16 = Unit:ClosestPoint(Position)
            local Magnitude = (Position - v16).Magnitude
            local Unit2 = (Position - CurrentCamera.Position).Unit

            if not (CurrentCamera.LookVector:Dot(Unit2) < 0.6) then
                local v17 = Magnitude + (Unit.Origin - v16).Magnitude / 6

                if v17 < n1 then
                    n1 = v17
                    v14 = v15:getInstance()
                end
            end
        end

        if p35.target ~= v14 then
            p35:removeTarget()

            if v14 then
                local v18 = Color3.fromRGB(255, 215, 0)

                p35.targetIcon = make("BillboardGui", {
                    StudsOffset = Vector3.new(0, 7, 0),
                    AlwaysOnTop = true,
                    Parent = v14.PrimaryPart,
                    Size = UDim2.fromOffset(40, 40),
                    Children = {
                        make("ImageLabel", {
                            BackgroundTransparency = 1,
                            ImageTransparency = 0,
                            Image = images.ui.hud.world_indicator_icon,
                            Size = UDim2.fromScale(1, 1),
                            ScaleType = Enum.ScaleType.Fit,
                            ImageColor3 = v18
                        })
                    }
                })
            end
        end

        p35.target = v14
    end))
    task.delay(5, function() -- line: 338
        -- upvalues: p35 (copy), sessionId (copy)
        if sessionId == p35.sessionId and p35.isAngel then
            p35:cleanUp()
        end
    end)
end

function self.removeTarget(p39) -- line: 344
    p39.target = nil

    local targetIcon = p39.targetIcon

    if targetIcon ~= nil then
        targetIcon:Destroy()
    end
end

function self.getTargetTeammates(p40, p41, p42) -- line: 351
    -- upvalues: Players (copy), EntityUtil (copy)
    local t6 = {}

    for v19 in p40.lowHealthTeammates do
        local Character = v19.Character

        if Character then
            local v20 = (Character:GetPivot().Position - p41).Magnitude < p42 and v19.Team == Players.LocalPlayer.Team and v19 ~= Players.LocalPlayer

            if v20 then
                local v21 = EntityUtil:getEntity(v19)

                if v21 then
                    table.insert(t6, v21)
                end
            end
        end
    end

    return t6
end

function self.summonAngel(p43) -- line: 375
    -- upvalues: Players (copy), EntityDamageEventZap (copy), EntityHealEventZap (copy)
    p43.isAngel = true
    p43:destroyAllHealthBar()

    for v22 in p43.lowHealthTeammates do
        p43:createHealthBar(v22)
    end

    EntityDamageEventZap.On(function(p44, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 381
        -- upvalues: p43 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p44)

        if not PlayerFromCharacter or p43.lowHealthTeammates[PlayerFromCharacter] == nil then
            return nil
        end

        p43:updateHealthBar(PlayerFromCharacter)
    end)

    local v23 = EntityHealEventZap.On(function(p58, _, _, _) -- line: 394
        -- upvalues: p43 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p58)

        if not PlayerFromCharacter or p43.lowHealthTeammates[PlayerFromCharacter] == nil then
            return nil
        end

        p43:updateHealthBar(PlayerFromCharacter)
    end)

    p43.maid:GiveTask(function() -- line: 407
        -- upvalues: v23 (copy)
        v23()
    end)
end

function self.destroyAngel(p62) -- line: 411
    -- upvalues: Players (copy), Workspace (copy), ClientStore (copy), InventoryUtil (copy), ItemType (copy)
    local angel = p62.angel

    if angel ~= nil then
        angel:Destroy()
    end

    p62.isAngel = false
    ClientStore:dispatch({
        type = "UnequipItemInHand",
        equip = true
    })

    local v24 = InventoryUtil.getHandItem(Players.LocalPlayer)

    if v24 ~= nil then
        v24 = v24.itemType
    end

    if v24 ~= ItemType.SCEPTER then
        p62:destroyAllHealthBar()
    end

    local CurrentCamera = Workspace.CurrentCamera
    local Character = Players.LocalPlayer.Character

    if not Character then
        return nil
    end

    CurrentCamera.CameraSubject = Character.Humanoid
end

function self.cleanUp(p63) -- line: 436
    -- upvalues: ContextActionService (copy), default (copy)
    p63:removeTarget()
    p63.maid:DoCleaning()
    ContextActionService:UnbindAction("Paladin Ability")

    if p63.isAngel then
        p63:destroyAngel()
        default.Client:Get("PaladinAbilityRequest"):SendToServer({
            target = nil
        })
    end

    if p63:isEnabled() then
        return
    end

    p63:destroyAllHealthBar()

    local cleanupDamageConnection = p63.cleanupDamageConnection

    if cleanupDamageConnection ~= nil then
        cleanupDamageConnection()
    end

    local healConnection = p63.healConnection

    if healConnection ~= nil then
        healConnection:Disconnect()
    end
end

function self.teleportEffect(p64, p65, p66, p67, p68, p69) -- line: 458
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Players (copy), ReplicatedStorage (copy), TweenService (copy), Workspace (copy), GameSound (copy), WeldUtil (copy)
    p67.Archivable = true

    if p69 then
        if p65 ~= Players.LocalPlayer then
            AudioManager:playAudio(GameSound.LANI_ASCEND, {
                rollOffMaxDistance = 70,
                volumeMultiplier = 1,
                position = p66
            })
        end

        local PaladinWings = p67:FindFirstChild("PaladinWings")

        if PaladinWings ~= nil then
            PaladinWings:Destroy()
        end

        local clone = ReplicatedStorage.Assets.Effects.PaladinWings:Clone()

        for _, descendant in clone:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Anchored = false
                descendant.CanCollide = false
                descendant.Massless = true
            end
        end

        clone.Parent = p67
        WeldUtil:weldCharacterAccessories(p67)
        task.delay(9, function() -- line: 484
            -- upvalues: clone (copy)
            return clone:Destroy()
        end)
    else
        AudioManager:playAudio(GameSound.LANI_DASH, {
            rollOffMaxDistance = 70,
            volumeMultiplier = 1,
            position = p66
        })
    end

    local clone = p67:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant.Name == "cross" then
            descendant:Destroy()
        end

        if descendant:IsA("BasePart") then
            descendant.CanCollide = false
            GameQueryUtil:setQueryIgnored(descendant, true)
        end
    end

    local Character = p65.Character

    if Character ~= nil then
        Character:SetAttribute("Transparency", 1)
    end

    clone:PivotTo(CFrame.new(p68))
    clone.Parent = Workspace

    if p65 == Players.LocalPlayer then
        Workspace.CurrentCamera.CameraSubject = clone.Humanoid
    end

    local v25 = TweenInfo.new(0.4)
    local v26 = TweenService:Create(clone.PrimaryPart, v25, {
        CFrame = CFrame.new(p66)
    })

    if p69 then
        p64:playAscendEffect(p67, clone)
        task.delay(0.3, function() -- line: 519
            -- upvalues: v26 (copy)
            v26:Play()
        end)
    else
        p64:playLandingEffect(p67, clone)
        v26:Play()

        local PaladinWings = p67:FindFirstChild("PaladinWings")

        if PaladinWings then
            task.delay(3, function() -- line: 527
                -- upvalues: PaladinWings (copy)
                return PaladinWings:Destroy()
            end)
        end
    end

    v26.Completed:Connect(function() -- line: 532
        -- upvalues: p64 (copy), p65 (copy), p66 (copy), p69 (copy), clone (copy), AudioManager (copy), Players (copy), Workspace (copy), GameSound (copy)
        clone:Destroy()

        local Character = p65.Character

        if Character ~= nil then
            Character:SetAttribute("Transparency", 0)
        end

        if not p69 then
            p64:createAura(p66)
            AudioManager:playAudio(GameSound.LANI_LANDING, {
                rollOffMaxDistance = 45,
                volumeMultiplier = 0.5,
                position = p66
            })
        end

        if p65 == Players.LocalPlayer then
            Workspace.CurrentCamera.CameraSubject = Players.LocalPlayer.Character.Humanoid
        end
    end)
end

function self.createHealthBar(_, p71) -- line: 552
    -- upvalues: make (copy), EntityUtil (copy)
    local v27 = EntityUtil:getEntity(p71)

    if not v27 then
        return nil
    end

    local v28 = v27:getHealth() / v27:getMaxHealth()

    make("BillboardGui", {
        Name = "Teammate HP bar",
        AlwaysOnTop = true,
        StudsOffset = Vector3.new(0, 3, 0),
        MaxDistance = 600,
        Parent = v27:getInstance().Head,
        Size = UDim2.new(8, 10, 1.5, 1),
        Adornee = v27:getInstance().Head,
        Children = {
            make("Frame", {
                Name = "Main HP Bar",
                BackgroundTransparency = 0.5,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.75, 0),
                Size = UDim2.new(1, 0, 0.5, 0),
                BackgroundColor3 = Color3.fromRGB(0, 0, 0),
                Children = {
                    make("Frame", {
                        Name = "Health",
                        BackgroundTransparency = 0,
                        BorderSizePixel = 0,
                        AnchorPoint = Vector2.new(0, 0.5),
                        Position = UDim2.new(0, 0, 0.5, 0),
                        Size = UDim2.new(v28, 0, 1, 0),
                        BackgroundColor3 = Color3.fromRGB(3, 207, 3)
                    })
                }
            })
        }
    })
end

function self.updateHealthBar(_, p73) -- line: 586
    -- upvalues: TweenService (copy), EntityUtil (copy)
    local v29 = EntityUtil:getEntity(p73)

    if not v29 then
        return nil
    end

    local Character = p73.Character

    if Character ~= nil then
        Character = Character:FindFirstChild("Head")

        if Character ~= nil then
            Character = Character:FindFirstChild("Teammate HP bar")

            if Character ~= nil then
                Character = Character:FindFirstChild("Main HP Bar")

                if Character ~= nil then
                    Character = Character:FindFirstChild("Health")
                end
            end
        end
    end

    if not Character then
        return
    end

    local v30 = v29:getHealth() / v29:getMaxHealth()

    TweenService:Create(Character, TweenInfo.new(0.2), {
        Size = UDim2.new(v30, 0, 1, 0)
    }):Play()

    if v30 >= 0.6 then
        Character.BackgroundColor3 = Color3.fromRGB(3, 207, 3)
    elseif v30 >= 0.4 then
        Character.BackgroundColor3 = Color3.fromRGB(224, 235, 0)
    elseif v30 >= 0.2 then
        Character.BackgroundColor3 = Color3.fromRGB(242, 166, 0)
    elseif v30 >= 0 then
        Character.BackgroundColor3 = Color3.fromRGB(207, 3, 3)
    end
end

function self.destroyAllHealthBar(p74) -- line: 621
    if p74.isAngel then
        return nil
    end

    for v31 in p74.lowHealthTeammates do
        local Character = v31.Character

        if Character ~= nil then
            Character = Character:FindFirstChild("Head")

            if Character ~= nil then
                Character = Character:FindFirstChild("Teammate HP bar")
            end
        end

        if Character then
            Character:Destroy()
        end
    end
end

function self.playAscendEffect(_, p76, p77) -- line: 639
    -- upvalues: Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local track = p77.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PALADIN_JUMP))

    track:AdjustSpeed(3)

    local track2 = p76.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PALADIN_JUMP))

    track2:AdjustSpeed(3)
    track:Play()
    track2:Play()
    track2:GetMarkerReachedSignal("end"):Connect(function() -- line: 648
        -- upvalues: track2 (copy)
        if track2 ~= nil then
            track2:AdjustSpeed(0)
        end
    end)

    local PlayerFromCharacter = Players:GetPlayerFromCharacter(p76)

    if not PlayerFromCharacter then
        return
    end

    local connection

    connection = PlayerFromCharacter:GetAttributeChangedSignal("Untargetable"):Connect(function(_) -- line: 658
        -- upvalues: track2 (copy), connection (ref)
        track2:Stop()
        track2:Destroy()
        connection:Disconnect()

        return nil
    end)
end

function self.playLandingEffect(_, p80, p81) -- line: 666
    -- upvalues: AnimationType (copy), GameAnimationUtil (copy)
    local track = p81.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PALADIN_LAND))

    track:AdjustSpeed(3)

    local track2 = p80.Humanoid.Animator:LoadAnimation(GameAnimationUtil:getAnimation(AnimationType.PALADIN_LAND))

    track2:AdjustSpeed(3)
    track:Play()
    track2:Play()
end

function self.createAura(_, p83) -- line: 676
    -- upvalues: ReplicatedStorage (copy), Workspace (copy)
    local clone = ReplicatedStorage.Assets.Effects.PaladinAura:Clone()

    clone.Position = p83 - Vector3.new(0, 2, 0)
    clone.Parent = Workspace

    local Descendants = clone:GetDescendants()

    local function v32(p84) -- line: 683
        if p84:IsA("ParticleEmitter") then
            p84:Emit(30)
        end
    end

    for v33, v34 in Descendants do
        local _ = v33 - 1

        if v34:IsA("ParticleEmitter") then
            v34:Emit(30)
        end
    end

    task.delay(1, function() -- line: 692
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
