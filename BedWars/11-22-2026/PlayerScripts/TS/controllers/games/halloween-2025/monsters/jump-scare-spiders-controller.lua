-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager = out.AnimationUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Linear = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Linear
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, RunService = services.CollectionService, services.ReplicatedStorage, services.RunService
local Tween = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").Tween
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "JumpScareSpidersController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.HALLOWEEN_2025_EVENT_PVE })
    p1.Name = "JumpScareSpidersController"
    p1.effectMap = {}
end

function self.KnitStart(p2) -- line: 39
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 42
    -- upvalues: default (copy)
    default.Client:Get("JumpSpiderEffect"):Connect(function(p4) -- line: 43
        -- upvalues: p3 (copy)
        print(p4.serverModel)
        p3:createEffect(p4.spawnPosition, p4.victim, p4.serverModel)
    end)
end

function self.createEffect(_, p6, p7, p8) -- line: 49
    -- upvalues: AnimationUtil (copy), AudioManager (copy), Linear (copy), CollectionService (copy), ReplicatedStorage (copy), RunService (copy), Tween (copy), AnimationType (copy), GameAnimationUtil (copy), EntityUtil (copy), GameSound (copy)
    local clone = ReplicatedStorage.Assets.Misc.Spider:Clone()

    for _, descendant in clone:GetDescendants() do
        if descendant:IsA("Part") then
            descendant.CollisionGroup = "Monster"
            descendant.CanCollide = false
            CollectionService:AddTag(descendant, "CanNoclip")
        end
    end

    local Character = p7.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.CFrame
        end
    end

    local Character2 = Character

    if not Character then
        return nil
    end

    clone.PrimaryPart.Anchored = true
    clone:PivotTo(CFrame.new(p6.Position, Character.Position))
    clone.Parent = p8
    AnimationUtil:playAnimation(clone, GameAnimationUtil:getAssetId(AnimationType.SPIDER_ATTACK))
    AudioManager:playAudio(GameSound.SPIDER_ATTACK_1, {
        position = Character.Position
    })

    local v3 = Character.LookVector * 0.5
    local v4 = CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0)
    local v5 = (Character + v3 + Vector3.new(0, 1, 0)) * v4
    local v6 = v5

    Tween(0.5, Linear, function(p9) -- line: 81
        -- upvalues: clone (copy)
        clone:PivotTo(p9)
    end, clone.PrimaryPart.CFrame, v5):Play()
    task.delay(0.5, function() -- line: 84
        -- upvalues: p7 (copy), p8 (copy), clone (copy), Character2 (ref), v6 (ref), RunService (copy), EntityUtil (copy)
        local v7 = EntityUtil:getEntity(p8)
        local v8 = EntityUtil:getEntity(p7)

        if not v7 or not v8 then
            return nil
        end

        local connection

        connection = RunService.Heartbeat:Connect(function(_) -- line: 91
            -- upvalues: v7 (copy), v8 (copy), connection (ref), p7 (copy), clone (copy), Character2 (ref), v6 (ref)
            local Character = p7.Character

            if Character ~= nil then
                Character = Character.PrimaryPart

                if Character ~= nil then
                    Character = Character.CFrame
                end
            end

            Character2 = Character

            if v7:isDead() or v8:isDead() or not Character2 then
                clone.PrimaryPart.Anchored = false
                connection:Disconnect()

                return nil
            end

            local Character3 = Character2
            local v9 = Character2.LookVector * 0.5
            local v10 = CFrame.Angles(-1.5707963267948966, 3.141592653589793, 0)

            v6 = (Character3 + v9 + Vector3.new(0, 1, 0)) * v10
            clone:PivotTo(v6)
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
