-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local CommonEffectsUtil = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "util", "common-effects-util").CommonEffectsUtil
local BalanceFile = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "balance", "balance-file").BalanceFile
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local StarCollectorDisplay = RuntimeLib.import(script, script.Parent, "ui", "star-collector-display").StarCollectorDisplay
local StarCollectorNotification = RuntimeLib.import(script, script.Parent, "ui", "star-collector-notification").StarCollectorNotification
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 25
        return "StarConsumableController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 31
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 35
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "StarConsumableController"
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: Flamework (copy), AudioManager (copy), KnitClient (copy), src (copy), ReplicatedStorage (copy), ClientSyncEvents (copy), HandKnitController (copy), EntityUtil (copy), ItemType (copy), default (copy), GameSound (copy), EffectUtil (copy), StarCollectorDisplay (copy), StarCollectorNotification (copy)
    HandKnitController.KnitStart(p2)
    ClientSyncEvents.ItemConsumed:connect(function(p3) -- line: 41
        -- upvalues: AudioManager (copy), ReplicatedStorage (copy), ItemType (copy), GameSound (copy), EffectUtil (copy)
        if p3.itemType ~= ItemType.VITALITY_STAR and p3.itemType ~= ItemType.CRIT_STAR then
            return
        end

        local v3 = p3.entity:getInstance()
        local t4 = {}

        if v3 then
            AudioManager:playAudio(GameSound.STAR_CRUSH, {
                position = v3.HumanoidRootPart.Position
            })

            for _, child in ReplicatedStorage.Assets.Effects.ConsumeStarEffect:Clone():GetChildren() do
                child.Parent = v3.HumanoidRootPart
                table.insert(t4, child)
            end
        end

        if p3.itemType == ItemType.VITALITY_STAR then
            for _, v4 in t4 do
                for _, child in v4:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        child.Color = ColorSequence.new(Color3.fromRGB(85, 255, 127))
                    end
                end
            end
        elseif p3.itemType == ItemType.CRIT_STAR then
            for _, v5 in t4 do
                for _, child in v5:GetChildren() do
                    if child:IsA("ParticleEmitter") then
                        child.Color = ColorSequence.new(Color3.fromRGB(253, 166, 91))
                    end
                end
            end
        end

        EffectUtil:playEffects(t4, v3, {
            destroyAfterSec = 2
        })
    end)
    default.Client:OnEvent("StarBuff", function(p4) -- line: 78
        -- upvalues: p2 (copy), Flamework (copy), KnitClient (copy), src (copy), EntityUtil (copy), ItemType (copy), StarCollectorDisplay (copy), StarCollectorNotification (copy)
        if EntityUtil:getEntity(p4.player) == nil then
            return nil
        end

        if p4.starType == ItemType.VITALITY_STAR then
            local v7 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(StarCollectorNotification, {
                text = "Max Health +" .. tostring(p4.buff) .. "!",
                textColor3 = Color3.fromRGB(85, 255, 127)
            }))

            task.delay(3, function() -- line: 90
                -- upvalues: v7 (copy)
                v7:DoCleaning()
            end)
        elseif p4.starType == ItemType.CRIT_STAR then
            local v11 = Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createElement(StarCollectorNotification, {
                text = "Crit Rate +" .. tostring((math.round(p4.buff * 100))) .. "%!",
                textColor3 = Color3.fromRGB(252, 201, 92)
            }))

            task.delay(3, function() -- line: 99
                -- upvalues: v11 (copy)
                v11:DoCleaning()
            end)
        end

        if p2.starCollectorTree then
            src.update(p2.starCollectorTree, src.createElement(StarCollectorDisplay, {
                greenStars = p4.stats.greenStars,
                yellowStars = p4.stats.yellowStars
            }))
        else
            p2.starCollectorTree = KnitClient.Controllers.StatusInfoListController:waitForSetupAddElement(src.createElement(StarCollectorDisplay, {
                greenStars = p4.stats.greenStars,
                yellowStars = p4.stats.yellowStars
            }))
        end
    end)
end

function self.isRelevantItem(_, p6) -- line: 116
    -- upvalues: ItemType (copy)
    if p6.itemType == ItemType.CRIT_STAR then
        return true
    end

    return p6.itemType == ItemType.VITALITY_STAR
end

function self.onEnable(p7) -- line: 119
    -- upvalues: Players (copy), CommonEffectsUtil (copy), BalanceFile (copy)
    local Character = Players.LocalPlayer.Character
    local v12 = if Character == nil then Character else Character.PrimaryPart

    if not v12 then
        return
    end

    local Humanoid = Character:FindFirstChildOfClass("Humanoid")

    if Humanoid ~= nil then
        Humanoid = Humanoid.HipHeight
    end

    if Humanoid == nil then
        Humanoid = 0
    end

    local t7 = {
        positionOverride = (v12:GetPivot() - Vector3.new(0, Humanoid, 0)).Position
    }

    t7.size = BalanceFile.StarCollectorStella.TEAM_BUFF_RANGE * 2
    p7.ringAuraEffect = CommonEffectsUtil.attachRingAura(v12, t7)
end

function self.onDisable(p8) -- line: 146
    local ringAuraEffect = p8.ringAuraEffect

    if ringAuraEffect ~= nil then
        ringAuraEffect:Destroy()
    end
end

KnitClient.CreateController(self.new())

return nil
