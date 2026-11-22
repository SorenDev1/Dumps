-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local WatchCollectionTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local ReplicatedStorage = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services").ReplicatedStorage
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "game", "game-knit-controller").GameKnitController
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local BattleRoyaleUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "battle-royale", "battle-royale-util").BattleRoyaleUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 14
        return "BattleRoyaleChestController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 20
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 24
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, { GameType.BATTLE_ROYALE })
    p1.Name = "BattleRoyaleChestController"
end

function self.KnitStart(p2) -- line: 28
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(_) -- line: 31
    -- upvalues: WatchCollectionTag (copy), default (copy), ReplicatedStorage (copy), BattleRoyaleUtil (copy)
    WatchCollectionTag("chest", function(p4) -- line: 32
        -- upvalues: default (copy), ReplicatedStorage (copy), BattleRoyaleUtil (copy)
        local v3 = p4:WaitForChild("Model", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. p4:GetFullName() .. ".Model")

            return nil
        end

        local Value
        local ChestFolderValue = p4:FindFirstChild("ChestFolderValue")
        local Value2

        if ChestFolderValue then
            local Value3 = ChestFolderValue.Value

            Value2 = Value3
            Value = Value3
        end

        if not Value2 then
            return nil
        end

        local RarityTier = Value2:GetAttribute("RarityTier")

        if not RarityTier then
            return nil
        end

        local v4 = BattleRoyaleUtil.RarityEffectColors[RarityTier]

        if not v4 then
            return nil
        end

        local clone = ReplicatedStorage.Assets.Effects.RareLootEffect:Clone()

        clone.Parent = p4
        clone.CFrame = v3:GetPivot()
        clone.Attachment.ParticleEmitter.Color = ColorSequence.new(v4)
        clone.Attachment.Sparks.Color = ColorSequence.new(v4)

        local connection

        connection = p4:GetAttributeChangedSignal("ChestOpened"):Connect(function() -- line: 60
            -- upvalues: p4 (copy), Value (ref), clone (copy), connection (ref)
            if not Value then
                connection:Disconnect()

                return nil
            end

            if p4:GetAttribute("ChestOpened") == true then
                clone:Destroy()
            end
        end)
    end)
end

KnitClient.CreateController(self.new())

return nil
