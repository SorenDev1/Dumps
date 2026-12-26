-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local ReplicatedStorage, RunService, Workspace = services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local HandKnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "hand-knit-controller").HandKnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local getItemMeta = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-meta").getItemMeta
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 19
        return "SkyScytheController"
    end,
    __index = HandKnitController
})

self.__index = self

function self.new(...) -- line: 25
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 29
    -- upvalues: HandKnitController (copy)
    HandKnitController.constructor(p1)
    p1.Name = "SkyScytheController"
    p1.readyTime = -1
    p1.cooldown = 1
end

function self.isRelevantItem(_, p3) -- line: 35
    -- upvalues: ItemType (copy)
    return p3.itemType == ItemType.SKY_SCYTHE
end

function self.onEnable(_, _, _) -- line: 38
end

function self.onDisable(_) -- line: 40
end

function self.KnitStart(p8) -- line: 42
    -- upvalues: KnitClient (copy), Workspace (copy), ClientSyncEvents (copy), HandKnitController (copy), getItemMeta (copy), ItemType (copy), default (copy), GameSound (copy)
    HandKnitController.KnitStart(p8)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.SKY_SCYTHE, {
        sounds = {
            GameSound.SKY_SCYTHE_1,
            GameSound.SKY_SCYTHE_2,
            GameSound.SKY_SCYTHE_3
        }
    })

    local sword = getItemMeta(ItemType.SKY_SCYTHE).sword

    if sword ~= nil then
        sword = sword.attackSpeed
    end

    p8.cooldown = if sword == nil then 1 else sword
    ClientSyncEvents.SwordSwing:connect(function(p9) -- line: 56
        -- upvalues: p8 (copy), Workspace (copy), ItemType (copy), default (copy)
        if p9.swordType == ItemType.SKY_SCYTHE and p8.readyTime < Workspace:GetServerTimeNow() then
            p8.readyTime = Workspace:GetServerTimeNow() + p8.cooldown
            default.Client:Get("SkyScytheSpin"):SendToServer()
        end
    end)
    default.Client:Get("SkyScytheSpinEffect"):Connect(function(p10) -- line: 62
        -- upvalues: p8 (copy)
        p8:spinEffect(p10.player)
    end)
end

function self.spinEffect(_, p12) -- line: 66
    -- upvalues: ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy)
    local v3 = EntityUtil:getEntity(p12)
    local clone = ReplicatedStorage.Assets.Effects.SkyScytheEffect:Clone()
    local Character = p12.Character

    if Character ~= nil then
        Character = Character.PrimaryPart

        if Character ~= nil then
            Character = Character.Position
        end
    end

    local Character2 = Character

    if not Character or not v3 then
        return nil
    end

    clone.Position = Character
    clone.Parent = Workspace

    local Ground = clone:FindFirstChild("Ground")

    if Ground ~= nil then
        local Children = Ground:GetChildren()

        local function v4(p13) -- line: 85
            if p13:IsA("ParticleEmitter") then
                p13:Emit(3)
            end
        end

        for v5, v6 in Children do
            local _ = v5 - 1

            if v6:IsA("ParticleEmitter") then
                v6:Emit(3)
            end
        end
    end

    local connection = RunService.Heartbeat:Connect(function() -- line: 94
        -- upvalues: p12 (copy), clone (copy), Character2 (ref)
        local Character = p12.Character

        if Character ~= nil then
            Character = Character.PrimaryPart

            if Character ~= nil then
                Character = Character.Position
            end
        end

        Character2 = Character

        if Character2 then
            clone.Position = Character2
        end
    end)
    local v7 = v3:getHandItemInstanceFromCharacter()

    if v7 ~= nil then
        v7 = v7:FindFirstChild("Handle")

        if v7 ~= nil then
            v7 = v7:FindFirstChild("trail")

            if v7 ~= nil then
                v7 = v7:FindFirstChild("t0")
            end
        end
    end

    if v7 then
        v7.Enabled = true
    end

    task.delay(0.5, function() -- line: 121
        -- upvalues: clone (copy), connection (copy), v7 (ref)
        connection:Disconnect()
        clone:Destroy()

        if v7 then
            v7.Enabled = false
        end
    end)
end

KnitClient.CreateController(self.new())

return nil
