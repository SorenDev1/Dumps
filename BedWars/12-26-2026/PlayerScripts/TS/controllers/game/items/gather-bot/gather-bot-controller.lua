-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local v1 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "object-utils")
local lib = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "electric-arc", "lib")
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, ReplicatedStorage, TweenService = services.CollectionService, services.Players, services.ReplicatedStorage, services.TweenService
local Workspace = services.Workspace
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityDamageEventZap = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "network").EntityDamageEventZap
local ClientStore = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "ui", "store").ClientStore
local BedwarsKitSkin = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin").BedwarsKitSkin
local getKitSkinMetadata = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit-skin", "bedwars-kit-skin-meta").getKitSkinMetadata
local v2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "kits", "steam-engineer", "gather-bot-constants")
local GatherBotBalance, GatherBotStatus = v2.GatherBotBalance, v2.GatherBotStatus
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local MonsterType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "monster", "monster-type").MonsterType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local t1 = {
    [GatherBotStatus.TRAVELING] = "",
    [GatherBotStatus.SEARCHING] = "🤔",
    [GatherBotStatus.BLOCKED] = "🚧",
    [GatherBotStatus.RETREATING] = "🏃",
    [GatherBotStatus.RECOVERING] = "🔄",
    [GatherBotStatus.WAITING] = "⏳",
    [GatherBotStatus.OVERCLOCKED] = "⚡"
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 47
        return "GatherBotBasicController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 53
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 57
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "GatherBotBasicController"
    p1.gatherBotMap = {}
    p1.gatherBotOverclockTargets = {}
    p1.lastEffectReconcileTime = {}
    p1.eyeColorTweens = {}
    p1.pathStatusMaids = {}
    p1.HP_BAR_OFFSET = Vector3.new(0, 2, 0)
end

function self.KnitStart(p2) -- line: 67
    -- upvalues: Flamework (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EntityDamageEventZap (copy), GatherBotBalance (copy), MonsterType (copy), default (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 70
        -- upvalues: AudioManager (copy), MonsterType (copy), GameSound (copy)
        if p3.entityInstance:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return nil
        end

        AudioManager:playAudio(GameSound.GATHER_BOT_DEATH, {
            position = p3.entityInstance:GetPivot().Position
        })
    end)
    WatchCollectionTag("Monster", function(p4) -- line: 78
        -- upvalues: p2 (copy), KnitClient (copy), MonsterType (copy), GameSound (copy)
        if p4:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return
        end

        p2:createPathStatus(p4)
        task.spawn(function() -- line: 81
            -- upvalues: p4 (copy), KnitClient (copy), GameSound (copy)
            KnitClient.Controllers.FootstepsController:hookCharacter(nil, p4, {
                walk = { GameSound.GATHER_BOT_MOVING },
                run = { GameSound.GATHER_BOT_MOVING }
            })
        end)
    end)
    EntityDamageEventZap.On(function(p5, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 89
        -- upvalues: make (copy), Players (copy), MonsterType (copy)
        if p5:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return nil
        end

        if Players:GetPlayerByUserId(p5:GetAttribute("PlacedByUserId")) ~= Players.LocalPlayer then
            return
        end

        local GatherBotHighlight = p5:FindFirstChild("GatherBotHighlight")

        if GatherBotHighlight then
            GatherBotHighlight:Destroy()
        end

        local v5 = make("Highlight", {
            Name = "GatherBotHighlight",
            FillTransparency = 0.7,
            OutlineTransparency = 0.2,
            FillColor = Color3.fromRGB(255, 61, 0),
            OutlineColor = Color3.fromRGB(255, 0, 0),
            Parent = p5,
            DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        })

        v5.Enabled = true
        task.delay(0.5, function() -- line: 109
            -- upvalues: p5 (copy), v5 (copy)
            if p5:GetAttribute("HasHighlight") ~= true then
                v5:Destroy()
            end
        end)
    end)
    default.Client:OnEvent("GatherBotOverclockTargetsChanged", function(p19) -- line: 116
        -- upvalues: p2 (copy)
        local gatherBot = p19.gatherBot
        local t5 = {}

        for _, v6 in p19.targets do
            t5[v6] = true
        end

        p2:reconcileEffects(gatherBot, t5)
    end)
    default.Client:OnEvent("GatherBotAddProximityPrompt", function(p20) -- line: 125
        -- upvalues: KnitClient (copy), GatherBotBalance (copy), default (copy)
        local GatherBotIsPro = p20.gatherBot:GetAttribute("GatherBotIsPro")

        KnitClient.Controllers.ProximityPromptController:createProximityPrompt({
            Name = "CollectPrompt",
            HoldDuration = 0,
            RequiresLineOfSight = false,
            ActionText = "Collect",
            ObjectText = GatherBotIsPro ~= 0 and GatherBotIsPro == GatherBotIsPro and GatherBotIsPro ~= "" and not not GatherBotIsPro and "Emerald" or "Diamond",
            MaxActivationDistance = GatherBotBalance.GATHER_BOT_RADIUS,
            Parent = p20.gatherBot
        }).Triggered:Connect(function() -- line: 136
            -- upvalues: p20 (copy), default (copy)
            default.Client:Get("GatherBotCollectItems"):SendToServer({
                gatherBot = p20.gatherBot
            })
        end)
    end)
    default.Client:OnEvent("GatherBotRemoveProximityPrompt", function(p21) -- line: 142
        local CollectPrompt = p21.gatherBot:FindFirstChild("CollectPrompt")

        if CollectPrompt ~= nil then
            CollectPrompt:Destroy()
        end
    end)
    default.Client:OnEvent("GatherBotDangerDetected", function(p22) -- line: 148
        -- upvalues: make (copy)
        p22.gatherBot:SetAttribute("HasHighlight", true)

        if not p22.gatherBot:FindFirstChild("GatherBotHighlight") then
            make("Highlight", {
                Name = "GatherBotHighlight",
                FillTransparency = 0.7,
                OutlineTransparency = 0.2,
                FillColor = Color3.fromRGB(255, 61, 0),
                OutlineColor = Color3.fromRGB(255, 0, 0),
                Parent = p22.gatherBot,
                DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            }).Enabled = true
        end
    end)
    default.Client:OnEvent("GatherBotDangerAverted", function(p23) -- line: 163
        p23.gatherBot:SetAttribute("HasHighlight", false)

        local GatherBotHighlight = p23.gatherBot:FindFirstChild("GatherBotHighlight")

        if GatherBotHighlight ~= nil then
            GatherBotHighlight:Destroy()
        end
    end)
    default.Client:OnEvent("SteamEngineerPlayOverclockEffect", function(p24) -- line: 170
        -- upvalues: p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GatherBotBalance (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        task.spawn(function() -- line: 171
            -- upvalues: p24 (copy), p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GatherBotBalance (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
            local clone = ReplicatedStorage.Assets.Effects.GatherBotOverclockEffect:Clone()

            clone.Parent = Workspace
            clone.Massless = true
            clone.CFrame = p24.gatherBot:GetPivot()
            WeldUtil:weldParts(p24.gatherBot.HumanoidRootPart, clone)

            local t7 = {}
            local v7 = #t7
            local Descendants = clone:GetDescendants()

            table.move(Descendants, 1, #Descendants, v7 + 1, t7)
            EffectUtil:playEffects(t7, p24.gatherBot, {
                destroyAfterSec = GatherBotBalance.GATHER_BOT_OVERCLOCK_DURATION
            })
            AudioManager:playAudio(GameSound.GATHER_BOT_OVERCLOCK, {
                position = p24.gatherBot:GetPivot().Position
            })
            p2:changeGatherBotEyeColor(p24.gatherBot, Color3.fromRGB(255, 0, 0))
            task.delay(GatherBotBalance.GATHER_BOT_OVERCLOCK_DURATION, function() -- line: 189
                -- upvalues: clone (copy), p24 (copy), p2 (copy)
                local gatherBot = p24.gatherBot
                local v8 = p2:getSkinConfig(p24.gatherBot)

                if v8 ~= nil then
                    v8 = v8.gatherBotEyeColor
                end

                if v8 == nil then
                    v8 = Color3.fromRGB(246, 255, 122)
                end

                p2:changeGatherBotEyeColor(gatherBot, v8)
                clone:Destroy()
            end)
        end)
    end)
    CollectionService:GetInstanceAddedSignal("Monster"):Connect(function(p25) -- line: 205
        -- upvalues: p2 (copy), MonsterType (copy)
        if p25:GetAttribute("MonsterType") == MonsterType.GATHER_BOT then
            if p25:GetAttribute("GatherBotIsPro") == true then
                p2:createGatherBotHealthbar(p25, true)
            else
                p2:createGatherBotHealthbar(p25, false)
            end

            p2.gatherBotMap[p25] = true
        end
    end)
    CollectionService:GetInstanceRemovedSignal("Monster"):Connect(function(p26) -- line: 217
        -- upvalues: p2 (copy), Flamework (copy), MonsterType (copy)
        local v9 = p2.pathStatusMaids[p26]

        if v9 ~= nil then
            v9:DoCleaning()
        end

        p2.pathStatusMaids[p26] = nil

        for _, v10 in p2.gatherBotOverclockTargets do
            local v11 = v10[p26]

            if v11 ~= nil then
                v11:DoCleaning()
            end

            v10[p26] = nil
        end

        if p26:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return
        end

        local v12 = p2.gatherBotOverclockTargets[p26]

        if v12 then
            for _, v13 in v12 do
                v13:DoCleaning()
            end
        end

        p2.gatherBotMap[p26] = nil
        p2.gatherBotOverclockTargets[p26] = nil
        p2.lastEffectReconcileTime[p26] = nil

        local v14 = p2.eyeColorTweens[p26]

        if v14 ~= nil then
            v14:Cancel()
        end

        p2.eyeColorTweens[p26] = nil
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p26:GetAttribute("UUID")))
    end)
end

function self.reconcileEffects(p27, p28, p29) -- line: 250
    -- upvalues: v1 (copy), GatherBotBalance (copy)
    if not p28:HasTag("Monster") then
        return nil
    end

    local elapsed = os.clock()

    p27.lastEffectReconcileTime[p28] = elapsed

    local v15 = p27.gatherBotOverclockTargets[p28]

    if v15 == nil then
        v15 = {}
    end

    for v16, v17 in v15 do
        if p29[v16] == nil then
            v17:DoCleaning()
            v15[v16] = nil
        end
    end

    local v18 = v1.copy(v15)

    for v19 in p29 do
        if v15[v19] == nil then
            local n1 = 0

            for _ in v18 do
                n1 += 1
            end

            if GatherBotBalance.GATHER_BOT_OVERCLOCK_MAX_ARCS <= n1 then
                break
            end

            local PrimaryPart = v19.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = (PrimaryPart.Position - p28:GetPivot().Position).Magnitude
            end

            if PrimaryPart == nil then
                PrimaryPart = 100
            end

            if not (PrimaryPart > 18) and p27.gatherBotMap[p28] ~= nil then
                v18[v19] = p27:createOverclockEffect(p28, v19)
            end
        end
    end

    p27.gatherBotOverclockTargets[p28] = v18

    local n2 = 0

    for _ in p29 do
        n2 += 1
    end

    if n2 > 0 then
        task.delay(1, function() -- line: 314
            -- upvalues: p27 (copy), p28 (copy), elapsed (copy)
            if p27.lastEffectReconcileTime[p28] == elapsed then
                p27:reconcileEffects(p28, {})
            end
        end)
    end
end

function self.createOverclockEffect(_, p31, p32) -- line: 323
    -- upvalues: AudioManager (copy), lib (copy), Maid (copy), make (copy), Players (copy), ClientStore (copy), GameSound (copy)
    local BodyFrontAttachment = p31:FindFirstChild("UpperTorso"):FindFirstChild("BodyFrontAttachment")

    if not BodyFrontAttachment then
        error("Could not find gatherBotAttachment")
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p31:GetAttribute("PlacedByUserId")))

    if PlayerByUserId == nil then
        error("No owner")
    end

    local v20 = Maid.new()
    local UpperTorso = p32:FindFirstChild("UpperTorso")

    if UpperTorso ~= nil then
        UpperTorso = UpperTorso:FindFirstChild("BodyFrontAttachment")
    end

    if not UpperTorso then
        UpperTorso = make("Attachment", {
            Parent = p32.PrimaryPart
        })
        v20:GiveTask(UpperTorso)
    end

    local v21

    for v22, v23 in ClientStore:getState().Game.teams do
        local _ = v22 - 1
        local name = v23.name
        local Team = PlayerByUserId.Team

        if Team ~= nil then
            Team = Team.Name
        end

        if name == Team == true then
            v21 = v23
            break
        end

        v21 = nil
    end

    local v24 = lib.link(UpperTorso, BodyFrontAttachment, if v21 then v21.color else Color3.fromRGB(0, 0, 0))

    v20:GiveTask(function() -- line: 365
        -- upvalues: v24 (copy)
        v24:Destroy()
    end)

    local v25 = p32 == Players.LocalPlayer.Character
    local v26 = AudioManager:playAudio(GameSound.TESLA_ZAP, {
        looped = true,
        position = if v25 then nil else p31:GetPivot().Position
    })

    if v26 then
        v20:GiveTask(function() -- line: 374
            -- upvalues: v26 (copy)
            if v26 ~= nil then
                v26:Stop()
            end
        end)
    end

    return v20
end

function self.getSkinConfig(_, p34) -- line: 383
    -- upvalues: BedwarsKitSkin (copy), getKitSkinMetadata (copy)
    return getKitSkinMetadata(p34:GetAttribute("GatherBotSkin") or BedwarsKitSkin.DEFAULT).steamEngineer
end

function self.createSpeech(p35, p36, p37) -- line: 387
    -- upvalues: AudioManager (copy), GatherBotBalance (copy)
    local v27 = p35:getSkinConfig(p36)

    if v27 ~= nil then
        v27 = v27.gatherBotSpeechSounds
    end

    local n3 = 0
    local v28 = ""

    return function(p38) -- line: 395
        -- upvalues: p36 (copy), p37 (copy), v27 (ref), n3 (ref), v28 (ref), AudioManager (copy), GatherBotBalance (copy)
        if p38 == v28 then
            return nil
        end

        v28 = p38

        if not v27 or not p36.PrimaryPart or p38 == "" or p37.Health <= 0 or os.clock() < n3 then
            return nil
        end

        n3 = os.clock() + GatherBotBalance.GATHER_BOT_SPEECH_COOLDOWN
        AudioManager:playRandomAudio(v27, {
            volumeMultiplier = 0.5,
            parent = p36.PrimaryPart
        })
    end
end

function self.createPathStatus(p39, p40) -- line: 413
    -- upvalues: Maid (copy), make (copy), Players (copy), GatherBotStatus (copy), getItemMeta (copy), ItemType (copy), t1 (copy)
    local v29 = p40:WaitForChild("Humanoid", 3)

    if not (v29 and p40:HasTag("Monster")) then
        return nil
    end

    local v30 = p39.pathStatusMaids[p40]

    if v30 ~= nil then
        v30:DoCleaning()
    end

    local v31 = Maid.new()

    p39.pathStatusMaids[p40] = v31

    local v32 = make("BillboardGui", {
        Name = "GatherBotPathStatus",
        StudsOffsetWorldSpace = Vector3.new(0, 4, 0),
        AlwaysOnTop = true,
        MaxDistance = 70,
        Enabled = false,
        Adornee = p40.PrimaryPart,
        Size = UDim2.fromOffset(44, 40),
        Parent = p40
    })

    v31:GiveTask(v32)
    make("Frame", {
        Rotation = 45,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 1, -6),
        Size = UDim2.fromOffset(8, 8),
        BackgroundColor3 = Color3.fromRGB(26, 30, 38),
        Parent = v32
    })

    local v33 = make("TextLabel", {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Text = "🤔",
        TextSize = 24,
        Size = UDim2.new(1, 0, 1, -6),
        BackgroundColor3 = Color3.fromRGB(26, 30, 38),
        Font = Enum.Font.GothamMedium,
        TextColor3 = Color3.fromRGB(225, 230, 238),
        Parent = v32
    })

    make("UICorner", {
        CornerRadius = UDim.new(0, 9),
        Parent = v33
    })
    make("UIStroke", {
        Transparency = 0.75,
        Color = Color3.fromRGB(102, 114, 131),
        Parent = v33,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    })

    local v34 = make("ImageLabel", {
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(26, 26),
        ScaleType = Enum.ScaleType.Fit,
        Parent = v33
    })
    local v35 = p39:createSpeech(p40, v29)
    local n4 = 0
    local v36 = v29.Health
    local GatherBotStatus2 = p40:GetAttribute("GatherBotStatus")
    local v37 = GatherBotStatus2

    if not GatherBotStatus2 then
        v37 = GatherBotStatus.SEARCHING
    end

    local n5 = 0

    local function v38() -- line: 485
        -- upvalues: p40 (copy), v29 (copy), v32 (copy), v33 (copy), v34 (copy), v35 (copy), n4 (ref), v37 (ref), Players (copy), getItemMeta (copy), ItemType (copy), t1 (copy)
        local v39 = os.clock() < n4
        local HeldItem = p40:GetAttribute("HeldItem")
        local HeldItemAmount = p40:GetAttribute("HeldItemAmount")

        if HeldItemAmount == nil then
            HeldItemAmount = 0
        end

        local v40 = HeldItemAmount > 0 and (HeldItem == ItemType.DIAMOND or HeldItem == ItemType.EMERALD)

        v33.Text = if v39 then "😨" elseif v40 then "" else t1[v37]
        v34.Visible = v40 and not v39

        local image

        if v40 then
            image = getItemMeta(HeldItem).image

            if image == nil then
                image = ""
            end
        else
            image = ""
        end

        v34.Image = image
        v32.Adornee = p40.PrimaryPart

        local v42, v43

        if p40:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId then
            if v40 then
                v43 = false
            elseif v33.Text == "" then
                v42 = false
                v43 = true
            else
                v43 = false
            end
        else
            v42 = false
            v43 = true
        end

        v32.Enabled = if not v43 then v29.Health > 0 else v42
        v35(if v33.Text == "" then v34.Image else v33.Text)
    end

    v31:GiveTask(p40:GetAttributeChangedSignal("GatherBotStatus"):Connect(function() -- line: 511
        -- upvalues: p39 (copy), p40 (copy), v31 (copy), v37 (ref), n5 (ref), v38 (copy), GatherBotStatus (copy)
        n5 += 1

        local v45 = n5
        local v46 = p40:GetAttribute("GatherBotStatus") or GatherBotStatus.SEARCHING

        task.delay(0.35, function() -- line: 515
            -- upvalues: v45 (copy), v46 (copy), p39 (copy), p40 (copy), v31 (copy), v37 (ref), n5 (ref), v38 (copy)
            if n5 ~= v45 or p39.pathStatusMaids[p40] ~= v31 then
                return nil
            end

            v37 = v46
            v38()
        end)
    end))
    v31:GiveTask(p40:GetAttributeChangedSignal("HeldItem"):Connect(v38))
    v31:GiveTask(p40:GetAttributeChangedSignal("HeldItemAmount"):Connect(v38))
    v31:GiveTask(p40:GetAttributeChangedSignal("PlacedByUserId"):Connect(v38))
    v31:GiveTask(p40:GetPropertyChangedSignal("PrimaryPart"):Connect(v38))
    v31:GiveTask(v29.HealthChanged:Connect(function(p41) -- line: 533
        -- upvalues: p39 (copy), p40 (copy), v31 (copy), n4 (ref), v36 (ref), v38 (copy)
        if p41 < v36 then
            n4 = os.clock() + 3
            task.delay(3, function() -- line: 536
                -- upvalues: p39 (copy), p40 (copy), v31 (copy), v38 (copy)
                if p39.pathStatusMaids[p40] == v31 then
                    v38()
                end
            end)
        end

        v36 = p41
        v38()
    end))
    v38()
end

function self.createGatherBotHealthbar(p42, p43, p44) -- line: 549
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    local v47 = if p44 then UDim2.fromScale(3.5, 0.35) else UDim2.fromScale(3, 0.35)

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p43:GetAttribute("UUID"))
    }, {
        gameEntity = p43,
        serverInstance = p43,
        hpBarOffset = p42.HP_BAR_OFFSET,
        size = v47
    }, nil, p43)
end

function self.changeGatherBotEyeColor(p45, p46, p47) -- line: 566
    -- upvalues: TweenService (copy)
    if not p46:HasTag("Monster") then
        return nil
    end

    local Eye = p46:FindFirstChild("Eye")

    if not Eye then
        return nil
    end

    local v48 = p45.eyeColorTweens[p46]

    if v48 ~= nil then
        v48:Cancel()
    end

    local v49 = TweenService:Create(Eye, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
        Color = p47
    })

    p45.eyeColorTweens[p46] = v49
    v49.Completed:Once(function() -- line: 586
        -- upvalues: p45 (copy), p46 (copy), v49 (copy)
        if p45.eyeColorTweens[p46] == v49 then
            p45.eyeColorTweens[p46] = nil
        end

        v49:Destroy()
    end)
    v49:Play()
end

KnitClient.CreateController(self.new())

return nil
