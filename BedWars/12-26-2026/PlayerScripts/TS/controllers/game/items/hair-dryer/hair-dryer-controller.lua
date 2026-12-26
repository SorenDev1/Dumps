-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local src = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "roact", "src")
local Players = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").Players
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local CooldownId = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "cooldown", "cooldown-id").CooldownId
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local HeatBar = RuntimeLib.import(script, script.Parent, "ui", "heat-bar").HeatBar
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 22
        return "HairDryerController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 28
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 32
    -- upvalues: Maid (copy), HandKnitController (copy), default (copy)
    HandKnitController.constructor(p1)
    p1.Name = "HairDryerController"
    p1.maid = Maid.new()
    p1.actionRemote = default.Client:Get("HairDryerAction")
    p1.animationMaid = Maid.new()
    p1.inUse = false
end

function self.KnitStart(p2) -- line: 40
    -- upvalues: Flamework (copy), AudioManager (copy), Players (copy), HandKnitController (copy), CooldownId (copy), EntityUtil (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p2)
    default.Client:Get("HairDryerEffect"):Connect(function(p3) -- line: 42
        -- upvalues: p2 (copy), AudioManager (copy), Players (copy), EntityUtil (copy), GameSound (copy)
        local v3 = EntityUtil:getEntity(p3.player)

        if not v3 then
            return nil
        end

        local v4 = v3:getHandItemInstanceFromCharacter()

        if v4 ~= nil then
            v4 = v4:FindFirstChild("Handle")
        end

        if not v4 then
            return nil
        end

        local Effects = v4:FindFirstChild("Effects")

        if Effects ~= nil then
            for v5, child in (Effects:GetChildren()) do
                local _ = v5 - 1

                if child:IsA("Beam") then
                    child.Enabled = p3.on
                end
            end
        end

        local Character = p3.player.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        if p3.on then
            if Character then
                AudioManager:playAudio(GameSound.HAIR_DRYER_START, {
                    position = v4.Position
                })
            end

            local AudioPlayer = v4:FindFirstChildOfClass("AudioPlayer")

            if AudioPlayer then
                AudioPlayer:Play()
            end
        else
            if Character then
                AudioManager:playAudio(GameSound.HAIR_DRYER_END, {
                    position = v4.Position
                })
            end

            local AudioPlayer = v4:FindFirstChildOfClass("AudioPlayer")

            if AudioPlayer then
                AudioPlayer:Stop()
            end

            if p3.player == Players.LocalPlayer then
                p2:stopHairDryer()
            end
        end
    end)
    Players.LocalPlayer:GetAttributeChangedSignal("HairDryerHeat"):Connect(function() -- line: 101
        -- upvalues: p2 (copy), Flamework (copy), Players (copy), CooldownId (copy)
        local HairDryerHeat = Players.LocalPlayer:GetAttribute("HairDryerHeat")

        if HairDryerHeat == nil then
            HairDryerHeat = 0
        end

        if HairDryerHeat >= 100 then
            p2:stopHairDryer()
            Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.HAIR_DRYER, 10)
        end
    end)
end

function self.isRelevantItem(_, p5) -- line: 113
    -- upvalues: ItemType (copy)
    return p5.itemType == ItemType.HAIR_DRYER
end

function self.onEnable(p6, _, _) -- line: 116
    -- upvalues: Flamework (copy), src (copy), HeatBar (copy)
    p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/keybind/action-binder-controller@ActionBinderController"):bindAction({
        action = "Attack",
        actionId = "use-hair-dryer",
        boundFunction = function(_, p10, _) -- boundFunction | line: 120
            -- upvalues: p6 (copy)
            if p10 == Enum.UserInputState.Begin then
                p6:useHairDryer()
            elseif p10 == Enum.UserInputState.End or p10 == Enum.UserInputState.Cancel then
                p6:stopHairDryer()
            end
        end
    }))
    p6.maid:GiveTask(Flamework.resolveDependency("@easy-games/game-core:client/controllers/action-bar/action-bar-controller@ActionBarController"):addComponent(src.createFragment({
        HeatBar = src.createElement(HeatBar)
    })))
end

function self.onDisable(p12) -- line: 132
    p12:stopHairDryer()
    p12.maid:DoCleaning()
end

function self.useHairDryer(p13) -- line: 136
    -- upvalues: Flamework (copy), Players (copy), AnimationType (copy), GameAnimationUtil (copy), CooldownId (copy)
    if Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):isOnCooldown(CooldownId.HAIR_DRYER) then
        return nil
    end

    local v7 = GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.TORNADO_LAUNCHER_HOLD, {
        looped = true
    })

    if v7 then
        p13.animationMaid:GiveTask(function() -- line: 144
            -- upvalues: v7 (copy)
            v7:Stop()
            v7:Destroy()
        end)
    end

    p13.inUse = true
    p13.actionRemote:SendToServer({
        start = true
    })
end

function self.stopHairDryer(p14) -- line: 154
    -- upvalues: Flamework (copy), Players (copy), CooldownId (copy)
    p14.animationMaid:DoCleaning()
    p14.actionRemote:SendToServer({
        start = false
    })

    local HairDryerHeat = Players.LocalPlayer:GetAttribute("HairDryerHeat")

    if HairDryerHeat == nil then
        HairDryerHeat = 0
    end

    if HairDryerHeat < 100 and p14.inUse and Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):getRemainingCooldown(CooldownId.HAIR_DRYER) < 2 then
        Flamework.resolveDependency("@easy-games/game-core:client/controllers/cooldown/cooldown-controller@CooldownController"):setOnCooldown(CooldownId.HAIR_DRYER, 2)
    end

    p14.inUse = false
end

KnitClient.CreateController(self.new())

return nil
