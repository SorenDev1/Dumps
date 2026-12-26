-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, Players, Workspace = services.CollectionService, services.Players, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local GameKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "game-knit-controller").GameKnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local GameType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "game-type").GameType
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "PickaxeSwordController"
    end,
    __index = GameKnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: GameKnitController (copy), GameType (copy)
    GameKnitController.constructor(p1, {
        GameType.HALLOWEEN_2024_EVENT,
        GameType.HALLOWEEN_2025_EVENT_PVE
    })
    p1.Name = "PickaxeSwordController"
    p1.nextReadyTime = -1
end

function self.KnitStart(p2) -- line: 35
    -- upvalues: GameKnitController (copy)
    GameKnitController.KnitStart(p2)
end

function self.onGameInit(p3) -- line: 38
    -- upvalues: AudioManager (copy), KnitClient (copy), CollectionService (copy), Players (copy), Workspace (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
    ClientSyncEvents.SwordSwing:connect(function(p4) -- line: 39
        -- upvalues: p3 (copy), AudioManager (copy), KnitClient (copy), Players (copy), Workspace (copy), AnimationType (copy), GameAnimationUtil (copy), ItemType (copy), GameSound (copy)
        if p4.swordType ~= ItemType.IRON_PICKAXE_SWORD then
            return
        end

        if p3.nextReadyTime > Workspace:GetServerTimeNow() then
            return nil
        end

        p3.nextReadyTime = Workspace:GetServerTimeNow() + p4.attackSpeed - 0.05
        GameAnimationUtil:playAnimation(Players.LocalPlayer, AnimationType.MINING)
        KnitClient.Controllers.ViewmodelController:playAnimation(AnimationType.MINING_FP)
        task.delay(0.3, function() -- line: 47
            -- upvalues: AudioManager (copy), GameSound (copy)
            AudioManager:playAudio(GameSound.GAUNTLETS_JAB_SWING_4)
        end)
    end)
    KnitClient.Controllers.CombatController:onEntityDeath(function(p5) -- line: 52
        -- upvalues: AudioManager (copy), CollectionService (copy), GameSound (copy)
        if not CollectionService:HasTag(p5.entityInstance, "Crystal") then
            return
        end

        AudioManager:playAudio(GameSound.MINER_STONE_BREAK, {
            position = p5.cframe.Position
        })

        local v3 = p5.entityInstance:WaitForChild("RootPart", 3)

        if v3 == nil then
            return
        end

        local Children = v3:GetChildren()

        local function v4(p6) -- line: 60
            if p6:IsA("MeshPart") then
                p6.Anchored = false
            end
        end

        for v5, v6 in Children do
            local _ = v5 - 1

            if v6:IsA("MeshPart") then
                v6.Anchored = false
            end
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
