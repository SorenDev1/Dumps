-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local Flamework = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@flamework", "core", "out").Flamework
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioManager, WatchCollectionTag = out.AudioManager, out.WatchCollectionTag
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Acceleration = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "easing-functions").Acceleration
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "log", "out").default
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local CollectionService, ReplicatedStorage, Workspace = services.CollectionService, services.ReplicatedStorage, services.Workspace
local default2 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "tween").default
local StatefulEntityHpBarBillboard = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent, "game", "stateful-entity", "ui", "stateful-entity-hp-bar-billboard").StatefulEntityHpBarBillboard
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local BLOCK_SIZE = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "block", "block-constants").BLOCK_SIZE
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GOLEM_HEAL_TOTEM_SPAWN_DELAY = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "match-event", "golem-boss", "golem-boss-constants").GOLEM_HEAL_TOTEM_SPAWN_DELAY
local default3 = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatefulEntityTag = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "stateful-entity", "stateful-entity-tags").StatefulEntityTag
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 31
        return "SpiritGolemBossController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 37
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 41
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "SpiritGolemBossController"
end

function self.KnitStart(p2) -- line: 45
    -- upvalues: Flamework (copy), AudioManager (copy), WatchCollectionTag (copy), Acceleration (copy), make (copy), default (copy), CollectionService (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), KnitController (copy), BLOCK_SIZE (copy), ItemType (copy), GOLEM_HEAL_TOTEM_SPAWN_DELAY (copy), default3 (copy), GameSound (copy), StatefulEntityTag (copy)
    KnitController.KnitStart(p2)
    WatchCollectionTag(StatefulEntityTag.GOLEM_BOSS, function(p3) -- line: 48
        -- upvalues: p2 (copy), make (copy), default (copy)
        local v3 = p3:WaitForChild("Titan", 5)

        if not v3 then
            default.Warn("Timed out waiting for " .. p3:GetFullName() .. ".Titan")

            return nil
        end

        p2.golemBossBeamAttachment = make("Attachment", {
            Parent = v3
        })
    end)
    WatchCollectionTag("titanHealBeam", function(p4) -- line: 60
        -- upvalues: p2 (copy)
        p4.Attachment1 = p2.golemBossBeamAttachment
    end)
    WatchCollectionTag("entity", function(p5) -- line: 63
        -- upvalues: p2 (copy)
        if p5.Name ~= "TitanHealTotem" then
            return nil
        end

        p2:createEntityHealthbar(p5)
    end)
    CollectionService:GetInstanceRemovedSignal("entity"):Connect(function(p6) -- line: 69
        -- upvalues: Flamework (copy)
        if p6.Name ~= "TitanHealTotem" then
            return nil
        end

        Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):closeApp("StatefulEntityHpBarBillboard_" .. tostring(p6:GetAttribute("UUID")))
    end)
    default3.Client:Get("TitanHealTotemSpawn"):Connect(function(p7) -- line: 75
        -- upvalues: p2 (copy), AudioManager (copy), Acceleration (copy), ReplicatedStorage (copy), Workspace (copy), default2 (copy), BLOCK_SIZE (copy), ItemType (copy), GOLEM_HEAL_TOTEM_SPAWN_DELAY (copy), GameSound (copy)
        AudioManager:playAudio(GameSound.FALLING_ROCKS, {
            playbackSpeedMultiplier = 0.5,
            fadeOutTime = 0.25,
            position = p7.position
        })
        p2:playStoneCrumbleEffect((Vector3.new(p7.position.X, p7.position.Y - 0.5 * BLOCK_SIZE, p7.position.Z)))

        local v7 = ReplicatedStorage.Assets.Blocks:FindFirstChild(ItemType.TITAN_HEAL_TOTEM)

        if v7 ~= nil then
            v7 = v7:Clone()
        end

        v7.Parent = Workspace
        v7:SetAttribute("NoNametag", true)

        local v9 = Vector3.new(p7.position.X, p7.position.Y - 2 * BLOCK_SIZE, p7.position.Z)

        v7:PivotTo(CFrame.new(v9))

        local Position, Rotation = v7:GetPivot().Position, v7:GetPivot().Rotation

        default2(GOLEM_HEAL_TOTEM_SPAWN_DELAY, Acceleration, function(p8) -- line: 94
            -- upvalues: v7 (ref), Rotation (copy)
            local new = CFrame.new
            local X, Y, Z = p8.X, p8.Y, p8.Z

            v7:PivotTo(new((Vector3.new(X, Y, Z))) * Rotation)
        end, Position, p7.position):Wait()
        task.delay(GOLEM_HEAL_TOTEM_SPAWN_DELAY, function() -- line: 97
            -- upvalues: v7 (ref)
            v7:Destroy()
        end)
    end)
end

function self.createEntityHealthbar(_, p10) -- line: 102
    -- upvalues: Flamework (copy), StatefulEntityHpBarBillboard (copy)
    Flamework.resolveDependency("@easy-games/game-core:client/controllers/app-controller@AppController"):openApp({
        app = StatefulEntityHpBarBillboard,
        appId = "StatefulEntityHpBarBillboard_" .. tostring(p10:GetAttribute("UUID"))
    }, {
        hpBarOffset = Vector3.new(0, 4.25, 0),
        gameEntity = p10,
        serverInstance = p10
    }, nil, p10)
end

function self.playStoneCrumbleEffect(_, p12) -- line: 112
    -- upvalues: ReplicatedStorage (copy), Workspace (copy), GOLEM_HEAL_TOTEM_SPAWN_DELAY (copy)
    local clone = ReplicatedStorage.Assets.Effects.HealTotemSummonEffect:Clone()

    clone.Parent = Workspace
    clone:PivotTo(CFrame.new(p12))
    task.delay(GOLEM_HEAL_TOTEM_SPAWN_DELAY, function() -- line: 116
        -- upvalues: clone (copy)
        local Descendants = clone:GetDescendants()

        local function v10(p13) -- line: 118
            if p13:IsA("ParticleEmitter") then
                p13.Enabled = false
            end
        end

        for v11, v12 in Descendants do
            local _ = v11 - 1

            if v12:IsA("ParticleEmitter") then
                v12.Enabled = false
            end
        end
    end)
    task.delay(GOLEM_HEAL_TOTEM_SPAWN_DELAY + 1, function() -- line: 127
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
end

KnitClient.CreateController(self.new())

return nil
