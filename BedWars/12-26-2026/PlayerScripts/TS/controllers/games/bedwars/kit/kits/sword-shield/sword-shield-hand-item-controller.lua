-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, ConstantManager, AudioManager = out.AnimationUtil, out.ConstantManager, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions")
local Linear, OutQuad = v1.Linear, v1.OutQuad
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Debris, Players, TweenService, Workspace = services.Debris, services.Players, services.TweenService, services.Workspace
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local SwordShieldKitBalance = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "sword-shield-kit-balance").SwordShieldKitBalance
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getPlayerBestBaseSword = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "bedwars-melees").getPlayerBestBaseSword
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MatchState = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match", "match-state").MatchState
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local SharedSyncEvents = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "shared-sync-events").SharedSyncEvents
local isUsingKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "kit-util").isUsingKit
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local v2 = ConstantManager.registerConstants(script, {
    velX = 5,
    velY = 9,
    velZ = 5,
    gravityDamage = 0.9,
    gravityHeal = 0.98,
    textSize = 28,
    blowUpCompleteDuration = 0.05,
    blowUpDuration = 0.125,
    blowUpSize = 76,
    anchoredDuration = 0.4,
    strokeThickness = 1.5
})
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 53
        return "SwordShieldController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 59
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 63
    -- upvalues: Maid (copy), HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SwordShieldController"
    p1.shieldCooldownList = {}
    p1.shieldMap = {}
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 70
    -- upvalues: KnitClient (copy), Players (copy), HandKnitController (copy), SwordShieldKitBalance (copy), getItemMeta (copy), default2 (copy), SharedSyncEvents (copy)
    HandKnitController.KnitStart(p2)
    SharedSyncEvents.HandItemRendered:connect(function(p3) -- line: 72
        -- upvalues: p2 (copy), Players (copy), SwordShieldKitBalance (copy), getItemMeta (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entity)

        if not PlayerFromCharacter then
            return nil
        end

        local SwordsToExclude = SwordShieldKitBalance.SwordsToExclude
        local itemType = p3.itemType

        if table.find(SwordsToExclude, itemType) ~= nil or not getItemMeta(p3.itemType).sword then
            p2:removeShield(PlayerFromCharacter)

            return nil
        end

        p2:equipShield(PlayerFromCharacter)
    end)
    default2.Client:Get("ShieldBreak"):Connect(function(p4) -- line: 89
        -- upvalues: p2 (copy), Players (copy)
        p2:breakShield(p4.player)

        if p4.attacker ~= Players.LocalPlayer then
            return
        end

        local Character = p4.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if not Character then
            return nil
        end

        p2:spawnDamageIndicator(Character, p4.amountBlocked)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 106
        -- upvalues: p2 (copy), Players (copy)
        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p5.entityInstance)

        if not PlayerFromCharacter then
            return nil
        end

        p2:removeShield(PlayerFromCharacter)

        if p2.shieldCooldownList[PlayerFromCharacter] ~= nil then
            p2.shieldCooldownList[PlayerFromCharacter] = nil
        end
    end)
end

function self.isRelevantMatchState(_) -- line: 117
    -- upvalues: KnitClient2 (copy), MatchState (copy)
    return KnitClient2.Controllers.MatchController:getMatchState() ~= MatchState.PRE
end

function self.isRelevantKit(_, p8) -- line: 120
    -- upvalues: BedwarsKit (copy), isUsingKit (copy)
    return isUsingKit(p8, BedwarsKit.SWORD_SHIELD)
end

function self.isRelevantItem(_, p10) -- line: 123
    -- upvalues: SwordShieldKitBalance (copy), getItemMeta (copy)
    local SwordsToExclude = SwordShieldKitBalance.SwordsToExclude
    local itemType = p10.itemType

    return table.find(SwordsToExclude, itemType) == nil and getItemMeta(p10.itemType).sword ~= nil
end

function self.onEnable(p11, _, _) -- line: 132
    -- upvalues: Players (copy)
    p11:equipShield(Players.LocalPlayer)
end

function self.onDisable(p14) -- line: 135
    -- upvalues: Players (copy)
    p14:cleanUpAnimation()
    p14:removeShield(Players.LocalPlayer)
end

function self.equipShield(p15, p16) -- line: 139
    -- upvalues: AudioManager (copy), Players (copy), SwordShieldKitBalance (copy), EntityUtil (copy), getPlayerBestBaseSword (copy), getItemMeta (copy), ItemType (copy), WeldUtil (copy)
    if not p15:isRelevantMatchState() or not p15:isRelevantKit(p16) or p15.shieldCooldownList[p16] ~= nil then
        return nil
    end

    if p16 == Players.LocalPlayer then
        p15:setUpAnimation()
    end

    local v5 = EntityUtil:getEntity(p16)

    if not v5 then
        return nil
    end

    local Character = p16.Character

    if not Character then
        return nil
    end

    local v6 = v5:getHandItemInstanceFromCharacter()

    if not v6 then
        return nil
    end

    local Name = v6.Name

    if table.find(SwordShieldKitBalance.SwordsToExclude, Name) ~= nil or not getItemMeta(Name).sword then
        return nil
    end

    local v7 = getPlayerBestBaseSword(p16)

    if v7 == nil then
        v7 = SwordShieldKitBalance.getEquivalentNormalSwordFromSpecialSword(Name)
    end

    if v7 == nil then
        return nil
    end

    local v8 = if v7 then SwordShieldKitBalance.ShieldMap[v7] else SwordShieldKitBalance.ShieldMap[ItemType.WOOD_SWORD]

    if v8 ~= nil then
        v8 = v8.Name
    end

    if v8 == nil then
        return nil
    end

    local v9 = p15.shieldMap[p16]

    if v9 ~= nil then
        if v9.Name == v8 then
            return nil
        end

        v9:Destroy()
        p15.shieldMap[p16] = nil
    end

    local v10 = if v7 then SwordShieldKitBalance.ShieldMap[v7] else SwordShieldKitBalance.ShieldMap[ItemType.WOOD_SWORD]

    if v10 ~= nil then
        v10 = v10:Clone()
    end

    if not v10 then
        return nil
    end

    v10.Parent = Character
    WeldUtil:weldCharacterAccessories(Character)
    p15.shieldMap[p16] = v10
    v6.Destroying:Connect(function() -- line: 246
        -- upvalues: p15 (copy), p16 (copy), v10 (ref)
        if v10 ~= nil then
            v10:Destroy()
        end

        p15.shieldMap[p16] = nil
    end)

    if p16 ~= Players.LocalPlayer then
        return
    end

    local v11 = SwordShieldKitBalance.ShieldSounds[v10.Name]

    if v11 ~= nil then
        v11 = v11[2]
    end

    if v11 ~= "" and v11 then
        AudioManager:playAudio(v11, {
            parent = Character.PrimaryPart
        })
    end
end

function self.breakShield(p17, p18) -- line: 270
    -- upvalues: AudioManager (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), SwordShieldKitBalance (copy)
    if p18 == Players.LocalPlayer then
        p17:cleanUpAnimation()
    end

    local v12 = p17.shieldMap[p18]

    if not v12 then
        return nil
    end

    local Name = v12.Name

    v12.Parent = Workspace
    task.spawn(function() -- line: 282
        -- upvalues: v12 (copy)
        v12.Handle.Full:Destroy()
        v12.Handle.Transparency = 1
    end)
    task.spawn(function() -- line: 286
        -- upvalues: v12 (copy)
        local Broken = v12.Handle.Broken

        if Broken == nil then
            return
        end

        local Descendants = Broken:GetDescendants()

        local function v13(p19) -- line: 290
            if p19:IsA("WeldConstraint") then
                p19:Destroy()
            end

            if not p19:IsA("MeshPart") then
                return
            end

            p19.CanCollide = true
            p19.Massless = true
            p19.CollisionGroup = "Players"
        end

        for v14, v15 in Descendants do
            local _ = v14 - 1

            if v15:IsA("WeldConstraint") then
                v15:Destroy()
            end

            if v15:IsA("MeshPart") then
                v15.CanCollide = true
                v15.Massless = true
                v15.CollisionGroup = "Players"
            end
        end
    end)

    local Character = p18.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    if Character then
        local v16 = SwordShieldKitBalance.ShieldSounds[Name]

        if v16 ~= nil then
            v16 = v16[1]
        end

        if v16 ~= "" and v16 then
            AudioManager:playAudio(v16, {
                position = Character
            })
        end
    end

    p17.shieldCooldownList[p18] = true
    task.delay(3, function() -- line: 328
        -- upvalues: v12 (copy)
        v12:Destroy()
    end)
    p17.shieldMap[p18] = nil

    local cooldown = ClientSyncEvents.AbilityCooldownModifierCheck:fire(SwordShieldKitBalance.ShieldCooldown).cooldown

    task.delay(cooldown, function() -- line: 335
        -- upvalues: p17 (copy), p18 (copy)
        p17.shieldCooldownList[p18] = nil
        p17:equipShield(p18)
    end)
end

function self.setUpAnimation(p20) -- line: 367
    -- upvalues: AnimationUtil (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy)
    local LocalPlayer = Players.LocalPlayer
    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if not Humanoid then
        return nil
    end

    local v17 = false
    local v18 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.SHIELD_SWORD_IDLE))

    p20.animationMaid:GiveTask(function() -- line: 380
        -- upvalues: v18 (ref)
        local v19 = v18

        if v19 ~= nil then
            v19:Stop()
        end

        local v20 = v18

        if v20 ~= nil then
            v20:Destroy()
        end
    end)
    p20.animationMaid:GiveTask(Humanoid:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 390
        -- upvalues: p20 (copy), LocalPlayer (copy), Humanoid (copy), v17 (ref), v18 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if Humanoid.MoveDirection.Magnitude > 0 and Humanoid:GetState() == Enum.HumanoidStateType.Running and not v17 and p20.shieldCooldownList[LocalPlayer] == nil then
            local v21 = v18

            if v21 ~= nil then
                v21:Stop()
            end

            local v22 = v18

            if v22 ~= nil then
                v22:Destroy()
            end

            v18 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.SHIELD_SWORD_WALKING))
            v17 = true
        end

        if Humanoid.MoveDirection.Magnitude ~= 0 or Humanoid:GetState() ~= Enum.HumanoidStateType.Running or p20.shieldCooldownList[LocalPlayer] ~= nil then
            return
        end

        v17 = false

        local v23 = v18

        if v23 ~= nil then
            v23:Stop()
        end

        local v24 = v18

        if v24 ~= nil then
            v24:Destroy()
        end

        v17 = false
        v18 = AnimationUtil:playAnimation(LocalPlayer, GameAnimationUtil:getAssetId(AnimationType.SHIELD_SWORD_IDLE))
    end))
end

function self.cleanUpAnimation(p21) -- line: 418
    p21.animationMaid:DoCleaning()
end

function self.spawnDamageIndicator(_, p23, p24) -- line: 421
    -- upvalues: RuntimeLib (copy), Linear (copy), OutQuad (copy), make (copy), Debris (copy), TweenService (copy), Workspace (copy), default (copy), v2 (copy)
    if (Workspace.CurrentCamera.CFrame.Position - p23).Magnitude > 200 then
        return nil
    end

    local Part = Instance.new("Part")

    Part.Name = "DamageIndicatorPart"
    Part.Size = Vector3.new(1, 1, 1)
    Part.Transparency = 1
    Part.CanCollide = false
    Part.CanQuery = false
    Part.CFrame = CFrame.new(p23)
    Part:SetAttribute("FirstPersonVisible", false)
    Part.Anchored = true
    task.delay(v2.anchoredDuration, function() -- line: 436
        -- upvalues: Part (copy)
        Part.Anchored = false
    end)

    local BodyForce = Instance.new("BodyForce")
    local gravityHeal = v2.gravityHeal

    BodyForce.Force = Vector3.new(0, Part:GetMass() * Workspace.Gravity * gravityHeal, 0)
    BodyForce.Parent = Part
    Part.Velocity = Vector3.new(math.random(-50, 50) / 100 * v2.velX, 0, math.random(-50, 50) / 100 * v2.velZ)

    local BillboardGui = Instance.new("BillboardGui")

    BillboardGui.Size = UDim2.new(5.88, 0, 2.8, 0)
    BillboardGui.AlwaysOnTop = true
    BillboardGui.MaxDistance = 100

    local v28 = make("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = BillboardGui
    })
    local TextLabel = Instance.new("TextLabel")

    TextLabel.Name = "DamageIndicatorTextLabel"
    TextLabel.Text = "Blocked (" .. tostring(p24) .. ")"
    TextLabel.Size = UDim2.new(0.5, 0, 1, 0)
    TextLabel.BackgroundTransparency = 1
    TextLabel.BorderSizePixel = 0
    TextLabel.Font = Enum.Font.GothamBlack
    TextLabel.Position = UDim2.fromScale(0.5, 0.5)
    TextLabel.AnchorPoint = Vector2.new(0, 0.5)
    TextLabel.TextSize = 25
    TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    TextLabel.TextColor3 = Color3.fromRGB(209, 209, 209)
    TextLabel:SetAttribute("FirstPersonVisible", false)

    local v29 = make("UIStroke", {
        Parent = TextLabel,
        Thickness = v2.strokeThickness,
        Color = Color3.fromRGB(0, 0, 0)
    })

    TextLabel.Parent = v28
    BillboardGui.Parent = Part
    Part.Parent = Workspace
    task.spawn(function() -- line: 479
        -- upvalues: v28 (copy), TextLabel (copy), Linear (copy), default (copy), v2 (copy)
        local TextSize = TextLabel.TextSize
        local TextSize2 = TextSize
        local Size = v28.Size

        local function v30(p25, p26) -- line: 482
            return UDim2.new(p25.X.Scale * p26, p25.X.Offset * p26, p25.Y.Scale * p26, p25.Y.Offset * p26)
        end

        local v31 = v2.blowUpSize / TextSize
        local v32 = default(v2.blowUpDuration, Linear, function(p27) -- line: 486
            -- upvalues: TextSize2 (ref), Size (ref), v31 (copy), v28 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p27) + p27 * v2.blowUpSize

            local Size2 = Size
            local v33 = 1 - p27
            local v34 = UDim2.new(Size2.X.Scale * v33, Size2.X.Offset * v33, Size2.Y.Scale * v33, Size2.Y.Offset * v33)
            local v35 = p27 * v31

            v28.Size = v34 + UDim2.new(Size2.X.Scale * v35, Size2.X.Offset * v35, Size2.Y.Scale * v35, Size2.Y.Offset * v35)
        end, 0, 1)

        v32:Play()
        v32:Wait()
        TextSize2 = TextLabel.TextSize
        Size = v28.Size

        local v37 = v2.textSize / TextSize2

        default(v2.blowUpCompleteDuration, Linear, function(p28) -- line: 497
            -- upvalues: TextSize2 (ref), Size (ref), v37 (copy), v28 (copy), TextLabel (copy), v2 (copy)
            TextLabel.TextSize = TextSize2 * (1 - p28) + p28 * v2.textSize

            local Size2 = Size
            local v38 = 1 - p28
            local v39 = UDim2.new(Size2.X.Scale * v38, Size2.X.Offset * v38, Size2.Y.Scale * v38, Size2.Y.Offset * v38)
            local v40 = p28 * v37

            v28.Size = v39 + UDim2.new(Size2.X.Scale * v40, Size2.X.Offset * v40, Size2.Y.Scale * v40, Size2.Y.Offset * v40)
        end, 0, 1):Play()
    end)

    local v43 = TweenService:Create(v29, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Transparency = 1
    })

    RuntimeLib.Promise.delay(v2.anchoredDuration + 0.3):andThen(function() -- line: 510
        -- upvalues: TextLabel (copy), v43 (copy), OutQuad (copy), default (copy)
        default(0.2, OutQuad, function(p29) -- line: 511
            -- upvalues: TextLabel (copy)
            TextLabel.TextTransparency = p29
        end, 0, 1)
        v43:Play()
    end)
    Debris:AddItem(Part, 0.5)
end

function self.removeShield(p30, p31) -- line: 519
    local v44 = p30.shieldMap[p31]

    if not v44 then
        return nil
    end

    v44:Destroy()
    p30.shieldMap[p31] = nil
end

KnitClient.CreateController(self.new())

return nil
