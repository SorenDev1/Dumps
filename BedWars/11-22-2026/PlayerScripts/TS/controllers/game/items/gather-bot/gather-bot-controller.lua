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
    __tostring = function() -- __tostring | line: 45
        return "GatherBotBasicController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 51
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 55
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

function self.KnitStart(p2) -- line: 65
    -- upvalues: Flamework (copy), AudioManager (copy), WatchCollectionTag (copy), KnitClient (copy), make (copy), CollectionService (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), KnitController (copy), EntityDamageEventZap (copy), GatherBotBalance (copy), MonsterType (copy), default (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p3) -- line: 68
        -- upvalues: AudioManager (copy), MonsterType (copy), GameSound (copy)
        if p3.entityInstance:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return nil
        end

        AudioManager:playAudio(GameSound.GATHER_BOT_DEATH, {
            position = p3.entityInstance:GetPivot().Position
        })
    end)
    WatchCollectionTag("Monster", function(p4) -- line: 76
        -- upvalues: p2 (copy), KnitClient (copy), MonsterType (copy), GameSound (copy)
        if p4:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return
        end

        p2:createPathStatus(p4)
        task.spawn(function() -- line: 79
            -- upvalues: p4 (copy), KnitClient (copy), GameSound (copy)
            KnitClient.Controllers.FootstepsController:hookCharacter(nil, p4, {
                walk = { GameSound.GATHER_BOT_MOVING },
                run = { GameSound.GATHER_BOT_MOVING }
            })
        end)
    end)
    EntityDamageEventZap.On(function(p5, _, _, _, _, _, _, _, _, _, _, _, _, _) -- line: 87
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
        task.delay(0.5, function() -- line: 107
            -- upvalues: p5 (copy), v5 (copy)
            if p5:GetAttribute("HasHighlight") ~= true then
                v5:Destroy()
            end
        end)
    end)
    default.Client:OnEvent("GatherBotOverclockTargetsChanged", function(p19) -- line: 114
        -- upvalues: p2 (copy)
        local gatherBot = p19.gatherBot
        local t5 = {}

        for _, v6 in p19.targets do
            t5[v6] = true
        end

        p2:reconcileEffects(gatherBot, t5)
    end)
    default.Client:OnEvent("GatherBotAddProximityPrompt", function(p20) -- line: 123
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
        }).Triggered:Connect(function() -- line: 134
            -- upvalues: p20 (copy), default (copy)
            default.Client:Get("GatherBotCollectItems"):SendToServer({
                gatherBot = p20.gatherBot
            })
        end)
    end)
    default.Client:OnEvent("GatherBotRemoveProximityPrompt", function(p21) -- line: 140
        local CollectPrompt = p21.gatherBot:FindFirstChild("CollectPrompt")

        if CollectPrompt ~= nil then
            CollectPrompt:Destroy()
        end
    end)
    default.Client:OnEvent("GatherBotDangerDetected", function(p22) -- line: 146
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
    default.Client:OnEvent("GatherBotDangerAverted", function(p23) -- line: 161
        p23.gatherBot:SetAttribute("HasHighlight", false)

        local GatherBotHighlight = p23.gatherBot:FindFirstChild("GatherBotHighlight")

        if GatherBotHighlight ~= nil then
            GatherBotHighlight:Destroy()
        end
    end)
    default.Client:OnEvent("SteamEngineerPlayOverclockEffect", function(p24) -- line: 168
        -- upvalues: p2 (copy), AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), GatherBotBalance (copy), GameSound (copy), EffectUtil (copy), WeldUtil (copy)
        task.spawn(function() -- line: 169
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
            task.delay(GatherBotBalance.GATHER_BOT_OVERCLOCK_DURATION, function() -- line: 187
                -- upvalues: clone (copy), p24 (copy), p2 (copy)
                p2:changeGatherBotEyeColor(p24.gatherBot, Color3.fromRGB(246, 255, 122))
                clone:Destroy()
            end)
        end)
    end)
    CollectionService:GetInstanceAddedSignal("Monster"):Connect(function(p25) -- line: 193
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
    CollectionService:GetInstanceRemovedSignal("Monster"):Connect(function(p26) -- line: 205
        -- upvalues: p2 (copy), Flamework (copy), MonsterType (copy)
        local v8 = p2.pathStatusMaids[p26]

        if v8 ~= nil then
            v8:DoCleaning()
        end

        p2.pathStatusMaids[p26] = nil

        if p26:GetAttribute("MonsterType") ~= MonsterType.GATHER_BOT then
            return
        end

        local v9 = p2.gatherBotOverclockTargets[p26]

        if v9 then
            for _, v10 in v9 do
                v10:DoCleaning()
            end
        end

        p2.gatherBotMap[p26] = nil
        p2.gatherBotOverclockTargets[p26] = nil
        p2.lastEffectReconcileTime[p26] = nil

        local v11 = p2.eyeColorTweens[p26]

        if v11 ~= nil then
            v11:Cancel()
        end

        p2.eyeColorTweens[p26] = nil
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p26:GetAttribute("UUID")))
    end)
end

function self.reconcileEffects(p27, p28, p29) -- line: 231
    -- upvalues: v1 (copy)
    if not p28:HasTag("Monster") then
        return nil
    end

    local elapsed = os.clock()

    p27.lastEffectReconcileTime[p28] = elapsed

    local v12 = p27.gatherBotOverclockTargets[p28]

    if v12 == nil then
        v12 = {}
    end

    for v13, v14 in v12 do
        if p29[v13] == nil then
            v14:DoCleaning()
            v12[v13] = nil
        end
    end

    local v15 = v1.copy(v12)

    for v16 in p29 do
        if v12[v16] == nil then
            local PrimaryPart = v16.PrimaryPart

            if PrimaryPart ~= nil then
                PrimaryPart = (PrimaryPart.Position - p28:GetPivot().Position).Magnitude
            end

            if PrimaryPart == nil then
                PrimaryPart = 100
            end

            if not (PrimaryPart > 18) and p27.gatherBotMap[p28] ~= nil then
                v15[v16] = p27:createOverclockEffect(p28, v16)
            end
        end
    end

    p27.gatherBotOverclockTargets[p28] = v15

    local n1 = 0

    for _ in p29 do
        n1 += 1
    end

    if n1 > 0 then
        task.delay(1, function() -- line: 286
            -- upvalues: p27 (copy), p28 (copy), elapsed (copy)
            if p27.lastEffectReconcileTime[p28] == elapsed then
                p27:reconcileEffects(p28, {})
            end
        end)
    end
end

function self.createOverclockEffect(_, p31, p32) -- line: 295
    -- upvalues: AudioManager (copy), lib (copy), Maid (copy), Players (copy), ClientStore (copy), GameSound (copy)
    local BodyFrontAttachment = p32:FindFirstChild("UpperTorso"):FindFirstChild("BodyFrontAttachment")

    if not BodyFrontAttachment then
        error("Could not find targetAttachment")
    end

    local BodyFrontAttachment2 = p31:FindFirstChild("UpperTorso"):FindFirstChild("BodyFrontAttachment")

    if not BodyFrontAttachment2 then
        error("Could not find gatherBotAttachment")
    end

    local PlayerByUserId = Players:GetPlayerByUserId((p31:GetAttribute("PlacedByUserId")))

    if PlayerByUserId == nil then
        error("No owner")
    end

    local v17

    for v18, v19 in ClientStore:getState().Game.teams do
        local _ = v18 - 1
        local name = v19.name
        local Team = PlayerByUserId.Team

        if Team ~= nil then
            Team = Team.Name
        end

        if name == Team == true then
            v17 = v19
            break
        end

        v17 = nil
    end

    local v20 = lib.link(BodyFrontAttachment, BodyFrontAttachment2, if v17 then v17.color else Color3.fromRGB(0, 0, 0))
    local v21 = Maid.new()

    v21:GiveTask(function() -- line: 330
        -- upvalues: v20 (copy)
        v20:Destroy()
    end)

    local v22 = p32 == Players.LocalPlayer.Character
    local v23 = AudioManager:playAudio(GameSound.TESLA_ZAP, {
        looped = true,
        position = if v22 then nil else p31:GetPivot().Position
    })

    if v23 then
        v21:GiveTask(function() -- line: 339
            -- upvalues: v23 (copy)
            if v23 ~= nil then
                v23:Stop()
            end
        end)
    end

    return v21
end

function self.createPathStatus(p33, p34) -- line: 348
    -- upvalues: Maid (copy), make (copy), Players (copy), GatherBotStatus (copy), getItemMeta (copy), ItemType (copy), t1 (copy)
    local v24 = p34:WaitForChild("Humanoid", 3)

    if not (v24 and p34:HasTag("Monster")) then
        return nil
    end

    local v25 = p33.pathStatusMaids[p34]

    if v25 ~= nil then
        v25:DoCleaning()
    end

    local v26 = Maid.new()

    p33.pathStatusMaids[p34] = v26

    local v27 = make("BillboardGui", {
        Name = "GatherBotPathStatus",
        StudsOffsetWorldSpace = Vector3.new(0, 4, 0),
        AlwaysOnTop = true,
        MaxDistance = 70,
        Enabled = false,
        Adornee = p34.PrimaryPart,
        Size = UDim2.fromOffset(44, 40),
        Parent = p34
    })

    v26:GiveTask(v27)
    make("Frame", {
        Rotation = 45,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 1, -6),
        Size = UDim2.fromOffset(8, 8),
        BackgroundColor3 = Color3.fromRGB(26, 30, 38),
        Parent = v27
    })

    local v28 = make("TextLabel", {
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        Text = "🤔",
        TextSize = 24,
        Size = UDim2.new(1, 0, 1, -6),
        BackgroundColor3 = Color3.fromRGB(26, 30, 38),
        Font = Enum.Font.GothamMedium,
        TextColor3 = Color3.fromRGB(225, 230, 238),
        Parent = v27
    })

    make("UICorner", {
        CornerRadius = UDim.new(0, 9),
        Parent = v28
    })
    make("UIStroke", {
        Transparency = 0.75,
        Color = Color3.fromRGB(102, 114, 131),
        Parent = v28,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    })

    local v29 = make("ImageLabel", {
        BackgroundTransparency = 1,
        Visible = false,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(26, 26),
        ScaleType = Enum.ScaleType.Fit,
        Parent = v28
    })
    local n2 = 0
    local v30 = v24.Health
    local GatherBotStatus2 = p34:GetAttribute("GatherBotStatus")
    local v31 = GatherBotStatus2

    if not GatherBotStatus2 then
        v31 = GatherBotStatus.SEARCHING
    end

    local n3 = 0

    local function v32() -- line: 419
        -- upvalues: p34 (copy), v24 (copy), v27 (copy), v28 (copy), v29 (copy), n2 (ref), v31 (ref), Players (copy), getItemMeta (copy), ItemType (copy), t1 (copy)
        local v33 = os.clock() < n2
        local HeldItem = p34:GetAttribute("HeldItem")
        local HeldItemAmount = p34:GetAttribute("HeldItemAmount")

        if HeldItemAmount == nil then
            HeldItemAmount = 0
        end

        local v34 = HeldItemAmount > 0 and (HeldItem == ItemType.DIAMOND or HeldItem == ItemType.EMERALD)

        v28.Text = if v33 then "😨" elseif v34 then "" else t1[v31]
        v29.Visible = v34 and not v33

        local image

        if v34 then
            image = getItemMeta(HeldItem).image

            if image == nil then
                image = ""
            end
        else
            image = ""
        end

        v29.Image = image
        v27.Adornee = p34.PrimaryPart

        local v36, v37

        if p34:GetAttribute("PlacedByUserId") == Players.LocalPlayer.UserId then
            if v34 then
                v37 = false
            elseif v28.Text == "" then
                v36 = false
                v37 = true
            else
                v37 = false
            end
        else
            v36 = false
            v37 = true
        end

        v27.Enabled = if not v37 then v24.Health > 0 else v36
    end

    v26:GiveTask(p34:GetAttributeChangedSignal("GatherBotStatus"):Connect(function() -- line: 444
        -- upvalues: p33 (copy), p34 (copy), v26 (copy), v31 (ref), n3 (ref), v32 (copy), GatherBotStatus (copy)
        n3 += 1

        local v38 = n3
        local v39 = p34:GetAttribute("GatherBotStatus") or GatherBotStatus.SEARCHING

        task.delay(0.35, function() -- line: 448
            -- upvalues: v38 (copy), v39 (copy), p33 (copy), p34 (copy), v26 (copy), v31 (ref), n3 (ref), v32 (copy)
            if n3 ~= v38 or p33.pathStatusMaids[p34] ~= v26 then
                return nil
            end

            v31 = v39
            v32()
        end)
    end))
    v26:GiveTask(p34:GetAttributeChangedSignal("HeldItem"):Connect(v32))
    v26:GiveTask(p34:GetAttributeChangedSignal("HeldItemAmount"):Connect(v32))
    v26:GiveTask(p34:GetAttributeChangedSignal("PlacedByUserId"):Connect(v32))
    v26:GiveTask(p34:GetPropertyChangedSignal("PrimaryPart"):Connect(v32))
    v26:GiveTask(v24.HealthChanged:Connect(function(p35) -- line: 466
        -- upvalues: p33 (copy), p34 (copy), v26 (copy), n2 (ref), v30 (ref), v32 (copy)
        if p35 < v30 then
            n2 = os.clock() + 3
            task.delay(3, function() -- line: 469
                -- upvalues: p33 (copy), p34 (copy), v26 (copy), v32 (copy)
                if p33.pathStatusMaids[p34] == v26 then
                    v32()
                end
            end)
        end

        v30 = p35
        v32()
    end))
    v32()
end

function self.createGatherBotHealthbar(p36, p37, p38) -- line: 482
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    local v40 = if p38 then UDim2.fromScale(3.5, 0.35) else UDim2.fromScale(3, 0.35)

    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p37:GetAttribute("UUID"))
    }, {
        gameEntity = p37,
        serverInstance = p37,
        hpBarOffset = p36.HP_BAR_OFFSET,
        size = v40
    }, nil, p37)
end

function self.changeGatherBotEyeColor(p39, p40, p41) -- line: 499
    -- upvalues: TweenService (copy)
    if not p40:HasTag("Monster") then
        return nil
    end

    local Eye = p40:FindFirstChild("Eye")

    if not Eye then
        return nil
    end

    local v41 = p39.eyeColorTweens[p40]

    if v41 ~= nil then
        v41:Cancel()
    end

    local v42 = TweenService:Create(Eye, TweenInfo.new(0.5, Enum.EasingStyle.Linear), {
        Color = p41
    })

    p39.eyeColorTweens[p40] = v42
    v42.Completed:Once(function() -- line: 519
        -- upvalues: p39 (copy), p40 (copy), v42 (copy)
        if p39.eyeColorTweens[p40] == v42 then
            p39.eyeColorTweens[p40] = nil
        end

        v42:Destroy()
    end)
    v42:Play()
end

KnitClient.CreateController(self.new())

return nil
