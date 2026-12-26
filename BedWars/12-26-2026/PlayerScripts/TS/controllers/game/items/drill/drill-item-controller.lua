-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, DeviceUtil, AudioManager = out.AnimationUtil, out.DeviceUtil, out.AudioManager
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src")
local KnitClient, KnitClient2 = src.KnitClient, src.KnitClient
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local src2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, TweenService, Workspace = services.CollectionService, services.Players, services.TweenService, services.Workspace
local v1 = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "global", "interaction", "interaction-registry-controller")
local InteractionCategory, InteractionPriority = v1.InteractionCategory, v1.InteractionPriority
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local Theme = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "theme", "theme").Theme
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent, "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local DrillBillboard = RuntimeLib.import(script, script.Parent, "ui", "drill-billboard").DrillBillboard
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 36
        return "DrillItemController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 42
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 46
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "DrillItemController"
    p1.genPrompts = {}
    p1.drillAnimationMap = {}
end

function self.isRelevantItem(_, p3) -- line: 52
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.DRILL
end

function self.onEnable(p4, _, _) -- line: 55
    p4:enableAllPrompts()
end

function self.onDisable(p7) -- line: 58
    p7:disableAllPrompts()
end

function self.KnitStart(p8) -- line: 61
    -- upvalues: Flamework (copy), default (copy), AnimationUtil (copy), AudioManager (copy), KnitClient (copy), KnitClient2 (copy), CollectionService (copy), Players (copy), TweenService (copy), HandKnitController (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), default2 (copy), GameSound (copy), Theme (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.DRILL, {
        animations = { AnimationType.SAW_ATTACK },
        sounds = {
            GameSound.DRILL_ATTACK_1,
            GameSound.DRILL_DEPLOY,
            GameSound.DRILL_LOOP
        }
    })
    default2.Client:Get("SpawnDrillPrompt"):Connect(function(p9) -- line: 67
        -- upvalues: p8 (copy), KnitClient2 (copy)
        for _, v4 in p9.positions do
            if p8.genPrompts[v4] == nil then
                local v5 = p8:createInvisiblePart(v4)

                p8.genPrompts[v4] = v5
            end
        end

        if KnitClient2.Controllers.InteractionRegistryController:getInteractionDefinition("Drill_Prompt") then
            return nil
        end

        p8:initPrompt()
    end)
    default2.Client:Get("DrillPlaced"):Connect(function(p10) -- line: 80
        -- upvalues: p8 (copy), AudioManager (copy), KnitClient2 (copy), Players (copy), GameSound (copy), Theme (copy)
        local v6 = p8.genPrompts[p10.position]

        if v6 then
            KnitClient2.Controllers.InteractionRegistryController:removePrompt(v6, "Drill_Prompt")
            v6:SetAttribute("Occupied", true)
            AudioManager:playAudio(GameSound.DRILL_DEPLOY, {
                rollOffMaxDistance = 220,
                position = p10.position
            })

            local v7 = AudioManager:createAudioPlayer(GameSound.DRILL_LOOP, {
                rollOffMinDistance = 20,
                rollOffMaxDistance = 40,
                volume = 0.15,
                play = false,
                looping = true,
                parent = p10.drill.PrimaryPart
            })

            task.delay(2.5, function() -- line: 99
                -- upvalues: v7 (copy)
                v7:Play()
            end)
        end

        local PlacedByUserId = p10.drill:GetAttribute("PlacedByUserId")

        if PlacedByUserId == 0 or PlacedByUserId ~= PlacedByUserId or not PlacedByUserId then
            return nil
        end

        local PlayerByUserId = Players:GetPlayerByUserId(PlacedByUserId)

        if not PlayerByUserId then
            return nil
        end

        local mcGreen = Theme.mcGreen

        if Players.LocalPlayer.Team ~= PlayerByUserId.Team then
            mcGreen = Theme.mcRed
        end

        p8:createEntityHealthbar(p10.drill, mcGreen)
    end)
    default2.Client:Get("DrillDestroyed"):Connect(function(p11) -- line: 117
        -- upvalues: p8 (copy), Flamework (copy), CollectionService (copy)
        local v8 = p8.genPrompts[p11.position]

        if v8 then
            if p8:isEnabled() then
                CollectionService:AddTag(v8, "Drill_Prompt")
                Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p11.position))
            end

            v8:SetAttribute("Occupied", false)
        end
    end)
    default2.Client:Get("DrillSpin"):Connect(function(p12) -- line: 129
        -- upvalues: p8 (copy), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if p12.active then
            local v10 = AnimationUtil:playAnimation(p12.drill, GameAnimationUtil:getAssetId(AnimationType.DRILL_SPIN_LOOP), {
                looped = true
            })

            if not v10 then
                return nil
            end

            p8.drillAnimationMap[p12.drill] = v10
        else
            local v11 = p8.drillAnimationMap[p12.drill]

            if v11 ~= nil then
                v11:Stop()
            end

            if v11 ~= nil then
                v11:Destroy()
            end
        end
    end)
    default2.Client:Get("DrillAttackAnimation"):Connect(function(p13) -- line: 154
        -- upvalues: default (copy), AudioManager (copy), TweenService (copy), AnimationType (copy), GameAnimationUtil (copy), GameSound (copy)
        local v12 = TweenInfo.new(0.5)

        TweenService:Create(p13.drill.PrimaryPart, v12, {
            CFrame = p13.cFrame
        }):Play()
        AudioManager:playAudio(GameSound.DRILL_ATTACK_1, {
            rollOffMaxDistance = 220,
            position = p13.cFrame.Position
        })
        AudioManager:playAudio(GameSound.JUGGERNAUT_ATTACK_IMPACT_1, {
            rollOffMaxDistance = 220,
            position = p13.cFrame.Position
        })

        local v13 = p13.drill:WaitForChild("Humanoid", 3)

        if not v13 then
            default.Warn("DrillItemController: \"Humanoid\" did not appear under " .. p13.drill:GetFullName())

            return nil
        end

        local v14 = v13:WaitForChild("Animator", 3)

        if v14 then
            GameAnimationUtil:playAnimation(v14, AnimationType.SAW_ATTACK)

            return
        end

        default.Warn("DrillItemController: \"Animator\" did not appear under " .. v13:GetFullName())

        return nil
    end)
end

function self.initPrompt(_) -- line: 181
    -- upvalues: DeviceUtil (copy), KnitClient (copy), InteractionCategory (copy), InteractionPriority (copy), default2 (copy)
    KnitClient.Controllers.InteractionRegistryController:RegisterInteraction({
        interactionLabel = "Deploy",
        interactionObjectText = "Extract ore",
        interactionTag = "Drill_Prompt",
        instantActivation = true,
        maxActivationDistance = 20,
        removePromptOnInteract = true,
        clickablePrompt = DeviceUtil.isMobileControls(),
        priority = InteractionPriority.ABILITY,
        category = InteractionCategory.ABILITY,
        KeyCode = Enum.KeyCode.R,
        onInteracted = function(_, p16, _) -- onInteracted | line: 193
            -- upvalues: default2 (copy)
            default2.Client:Get("PlaceDrill"):SendToServer({
                position = p16.Position
            })
        end
    })
end

function self.enableAllPrompts(p18) -- line: 201
    -- upvalues: CollectionService (copy)
    for v15, v16 in p18.genPrompts do
        local t4 = {
            v15,
            v16
        }
        local Occupied = t4[2]:GetAttribute("Occupied")

        if Occupied == 0 then
            CollectionService:AddTag(t4[2], "Drill_Prompt")
        elseif Occupied ~= Occupied or Occupied == "" or not Occupied then
            CollectionService:AddTag(t4[2], "Drill_Prompt")
        end
    end
end

function self.disableAllPrompts(p19) -- line: 212
    -- upvalues: KnitClient2 (copy)
    for v17, v18 in p19.genPrompts do
        local t5 = {
            v17,
            v18
        }

        KnitClient2.Controllers.InteractionRegistryController:removePrompt(t5[2], "Drill_Prompt")
    end
end

function self.createInvisiblePart(_, p21) -- line: 218
    -- upvalues: make (copy), Workspace (copy)
    return (make("Part", {
        Name = "DrillPromptPart",
        Size = Vector3.new(1, 1, 1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CFrame = CFrame.new(p21),
        Parent = Workspace
    }))
end

function self.createEntityHealthbar(_, p23, p24) -- line: 230
    -- upvalues: Flamework (copy), src2 (copy), StatefulEntityHpBarBillboard (copy), DrillBillboard (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p23:GetPivot().Position)
    }, {
        hpBarOffset = Vector3.new(0, 3.5, 0),
        gameEntity = p23,
        serverInstance = p23,
        barColor = p24
    }, nil, p23)

    local ItemType = p23:GetAttribute("ItemType")

    if not ItemType then
        return nil
    end

    src2.mount(src2.createElement(DrillBillboard, {
        drill = p23,
        itemtype = ItemType
    }), p23)
end

KnitClient.CreateController(self.new())

return nil
