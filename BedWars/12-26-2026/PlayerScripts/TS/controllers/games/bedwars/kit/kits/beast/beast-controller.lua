-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AbilityState, AudioManager, GameQueryUtil = out.AbilityState, out.AudioManager, out.GameQueryUtil
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local InQuad = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").InQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local AbilityId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "ability", "ability-id").AbilityId
local PlayerEntity = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entities", "player-entity").PlayerEntity
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local QueueType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "queue-type").QueueType
local BedwarsKitSkinMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").BedwarsKitSkinMeta
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local BeastKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "beast", "beast-util").BeastKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local BeastBloodlustBar = RuntimeLib.import(script, script.Parent, "ui", "beast-bloodlust-bar").BeastBloodlustBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "BeastController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: Maid (copy), BedwarsKit (copy), BaseKitController (copy)
    BaseKitController.constructor(p1, BedwarsKit.BEAST)
    p1.Name = "BeastController"
    p1.activeVisuals = {}
    p1.beastAbilityUnlockMaid = Maid.new()
end

function self.onKitLocalActivated(p2, p3) -- line: 52
    -- upvalues: Flamework (copy), src2 (copy), Players (copy), BeastBloodlustBar (copy)
    p2:unmountBloodlustBar()
    p2.bloodlustBarMaid = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src2.createElement(BeastBloodlustBar, {
        Size = UDim2.fromScale(0.36, 0.03),
        ProgressBarConfig = {
            Flip = false,
            GradientRotation = 0,
            BarGradient = ColorSequence.new(Color3.fromRGB(38, 4, 8), Color3.fromRGB(188, 28, 38))
        }
    }))
    p3:GiveTask(function() -- line: 62
        -- upvalues: p2 (copy)
        return p2:unmountBloodlustBar()
    end)
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BeastBloodlust"):Connect(function() -- line: 65
        -- upvalues: p2 (copy)
        p2:updateBeastAbilityState()
    end))
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BeastIsActive"):Connect(function() -- line: 68
        -- upvalues: p2 (copy)
        p2:updateBeastAbilityState()
    end))
    p3:GiveTask(Players.LocalPlayer:GetAttributeChangedSignal("BeastCanDeactivateAt"):Connect(function() -- line: 71
        -- upvalues: p2 (copy)
        p2:updateBeastAbilityState()
    end))
    p3:GiveTask(function() -- line: 74
        -- upvalues: p2 (copy)
        return p2.beastAbilityUnlockMaid:DoCleaning()
    end)
    p2:updateBeastAbilityState()
end

function self.onKitLocalDeactivated(p4) -- line: 79
    p4:unmountBloodlustBar()
end

function self.onKitReplicationActivated(p5, _) -- line: 82
    -- upvalues: RuntimeLib (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), default (copy), PlayerEntity (copy), EntityUtil (copy), QueueType (copy), BedwarsKitSkinMeta (copy), BeastKit (copy), getItemMeta (copy), default2 (copy), GameSound (copy)
    default2.Client:OnEvent("ActivateBeast", function(p7) -- line: 83
        -- upvalues: p5 (copy), RuntimeLib (copy), AudioManager (copy), GameQueryUtil (copy), KnitClient (copy), KnitClient2 (copy), InQuad (copy), Maid (copy), make (copy), Players (copy), ReplicatedStorage (copy), default (copy), PlayerEntity (copy), EntityUtil (copy), QueueType (copy), BedwarsKitSkinMeta (copy), BeastKit (copy), getItemMeta (copy), GameSound (copy)
        local v3 = EntityUtil:getEntity(p7.entityInstance)

        if v3 == nil then
            return nil
        end

        local v4 = KnitClient2.Controllers.MatchController:getQueueTypeAsync():expect()
        local entityInstance = p7.entityInstance
        local v5 = p5.activeVisuals[entityInstance]

        if v5 ~= nil then
            v5:DoCleaning()
        end

        if not p7.isActive then
            return nil
        end

        local WalkSpeedMultiplier = BeastKit.WalkSpeedMultiplier

        if v4 and v4 == QueueType.CAPTURE_POINTS then
            WalkSpeedMultiplier = 1.15
        end

        local v6 = Maid.new()

        p5.activeVisuals[entityInstance] = v6
        v6:GiveTask(function() -- line: 103
            -- upvalues: entityInstance (copy), p5 (copy)
            local v7 = p5.activeVisuals[entityInstance] ~= nil

            p5.activeVisuals[entityInstance] = nil

            return v7
        end)

        local v8 = not not (RuntimeLib.instanceof(v3, PlayerEntity) and v3:getPlayer().UserId == Players.LocalPlayer.UserId)

        if v8 then
            v6:GiveTask(KnitClient2.Controllers.SprintController:getMovementStatusModifier():addModifier({
                moveSpeedMultiplier = WalkSpeedMultiplier
            }))
        end

        local Descendants = p7.entityInstance:GetDescendants()

        local function v9(p8) -- line: 117
            -- upvalues: Descendants (copy), getItemMeta (copy)
            for _, v10 in Descendants do
                if (v10:IsA("BasePart") or v10:IsA("Decal")) and v10.Name ~= "HumanoidRootPart" and not v10:IsA("Texture") then
                    local Accessory = v10:FindFirstAncestorOfClass("Accessory")

                    if not Accessory or not getItemMeta(string.lower(Accessory.Name)) then
                        v10.Transparency = p8
                    end
                end
            end
        end

        v9(1)
        v6:GiveTask(function() -- line: 128
            -- upvalues: v9 (copy)
            v9(0)
        end)

        local HipHeight = p7.entityInstance.Humanoid.HipHeight

        p7.entityInstance.Humanoid.HipHeight = 2.3
        v6:GiveTask(function() -- line: 133
            -- upvalues: p7 (copy), HipHeight (copy)
            p7.entityInstance.Humanoid.HipHeight = HipHeight
        end)

        local v11 = make("Folder", {
            Name = "ExtraCharacterParts",
            Parent = p7.entityInstance
        })

        v6:GiveTask(v11)

        local crocowolf = BedwarsKitSkinMeta[KnitClient.Controllers.KitSkinController:getKitSkin(v3:getInstance())].crocowolf
        local transformedModel

        if crocowolf ~= nil then
            transformedModel = crocowolf.transformedModel

            if transformedModel ~= nil then
                transformedModel = transformedModel:Clone()
            end
        else
            transformedModel = crocowolf
        end

        if transformedModel == nil then
            transformedModel = ReplicatedStorage.Assets.Effects.BeastActivated:Clone()
        end

        transformedModel:PivotTo(p7.entityInstance:GetPrimaryPartCFrame())

        local Humanoid = transformedModel:FindFirstChildOfClass("Humanoid")

        if Humanoid ~= nil then
            Humanoid:Destroy()
        end

        local HumanoidRootPart = transformedModel:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart ~= nil then
            HumanoidRootPart:Destroy()
        end

        local Animate = transformedModel:FindFirstChild("Animate")

        if Animate ~= nil then
            Animate:Destroy()
        end

        local BodyColors = transformedModel:FindFirstAncestorOfClass("BodyColors")

        if BodyColors ~= nil then
            BodyColors:Destroy()
        end

        for _, descendant in transformedModel:GetDescendants() do
            if descendant:IsA("BasePart") then
                descendant.Massless = true
                descendant.CanCollide = false
                GameQueryUtil:setQueryIgnored(descendant, true)
            end
        end

        transformedModel.Parent = v11

        for _, child in p7.entityInstance:GetChildren() do
            if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
                local v13 = transformedModel:FindFirstChild(child.Name)

                if v13 and v13:IsA("BasePart") then
                    for _, descendant in v13:GetDescendants() do
                        if descendant:IsA("Motor6D") then
                            descendant:Destroy()
                        end
                    end

                    v13.Parent = v11
                    make("Weld", {
                        Part0 = v13,
                        Part1 = child,
                        Parent = v13
                    })
                end
            end
        end

        if crocowolf ~= nil then
            crocowolf = crocowolf.transformSound
        end

        if crocowolf == nil then
            crocowolf = GameSound.BEAST_ROAR
        end

        if v8 then
            AudioManager:playAudio(crocowolf)
        else
            AudioManager:playAudio(crocowolf, {
                rollOffMaxDistance = 100,
                position = p7.entityInstance:GetPrimaryPartCFrame().Position
            })
        end

        local t4 = {}

        for _, descendant in v11:GetDescendants() do
            if descendant:IsA("BasePart") then
                t4[descendant] = {
                    size = descendant.Size,
                    randomOffset = math.random() * 0.1
                }
            end
        end

        task.spawn(function() -- line: 228
            -- upvalues: t4 (copy), InQuad (copy), default (copy)
            default(0.5, InQuad, function(p9) -- line: 229
                -- upvalues: t4 (copy)
                for v14, v15 in t4 do
                    v14.Size = v15.size * math.clamp(p9 + v15.randomOffset, 0, 1)
                end
            end, 0.6, 1):Wait()
        end)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 239
end

function self.onInnateAbilityEnabled(p11, p12, _) -- line: 241
    -- upvalues: AbilityId (copy)
    if p12.abilityId ~= AbilityId.BEAST_FORM then
        return nil
    end

    p11:updateBeastAbilityState()
end

function self.onAbilityUsed(_, _, _) -- line: 247
end

function self.unmountBloodlustBar(p17) -- line: 249
    if p17.bloodlustBarMaid then
        p17.bloodlustBarMaid:Destroy()
        p17.bloodlustBarMaid = nil
    end
end

function self.updateBeastAbilityState(p18) -- line: 255
    -- upvalues: Flamework (copy), AbilityState (copy), Players (copy), AbilityId (copy), BeastKit (copy)
    local v17 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):getEnabledAbility(AbilityId.BEAST_FORM)

    if not v17 then
        return nil
    end

    local BeastBloodlust = Players.LocalPlayer:GetAttribute("BeastBloodlust")
    local BeastIsActive = Players.LocalPlayer:GetAttribute("BeastIsActive")

    if type(BeastBloodlust) ~= "number" then
        BeastBloodlust = 0
    end

    if type(BeastIsActive) ~= "boolean" then
        BeastIsActive = false
    end

    local v18 = BeastBloodlust + 0.001 >= BeastKit.BloodlustRequired
    local v19 = p18:canDeactivateBeastNow()
    local v20 = if BeastIsActive then if v19 then AbilityState.READY else AbilityState.ON_COOLDOWN elseif v18 then AbilityState.READY else AbilityState.DISABLED

    if v20 ~= v17.abilityState then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/ability/ability-controller@AbilityController"):setAbilityState(v17, v20)
    end

    if BeastIsActive and not v19 then
        p18:scheduleBeastDeactivateUnlockRefresh()
    else
        p18.scheduledBeastUnlockAt = nil
        p18.beastAbilityUnlockMaid:DoCleaning()
    end
end

function self.canDeactivateBeastNow(_) -- line: 284
    -- upvalues: Players (copy), Workspace (copy)
    local BeastCanDeactivateAt = Players.LocalPlayer:GetAttribute("BeastCanDeactivateAt")

    if type(BeastCanDeactivateAt) == "number" then
        return BeastCanDeactivateAt <= Workspace:GetServerTimeNow()
    end

    return true
end

function self.scheduleBeastDeactivateUnlockRefresh(p20) -- line: 291
    -- upvalues: Players (copy), Workspace (copy)
    local BeastCanDeactivateAt = Players.LocalPlayer:GetAttribute("BeastCanDeactivateAt")

    if type(BeastCanDeactivateAt) ~= "number" then
        return nil
    end

    local v21 = BeastCanDeactivateAt - Workspace:GetServerTimeNow()

    if v21 <= 0 or p20.scheduledBeastUnlockAt == BeastCanDeactivateAt then
        return nil
    end

    p20.scheduledBeastUnlockAt = BeastCanDeactivateAt
    p20.beastAbilityUnlockMaid:DoCleaning()
    p20.beastAbilityUnlockMaid:GiveTask(task.delay(v21, function() -- line: 305
        -- upvalues: p20 (copy)
        p20.scheduledBeastUnlockAt = nil
        p20:updateBeastAbilityState()
    end))
end

KnitClient.CreateController(self.new())

return nil
