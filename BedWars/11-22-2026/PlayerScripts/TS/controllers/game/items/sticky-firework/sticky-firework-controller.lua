-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AudioCategory, GameQueryUtil, AudioManager = out.AudioCategory, out.GameQueryUtil, out.AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local make = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "make")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage = services.Players, services.ReplicatedStorage
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local FireworkType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "firework", "firework-effect-type").FireworkType
local StickyFireworkConstants = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "items", "sticky-firework", "sticky-firework-constants").StickyFireworkConstants
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local WeldUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "weld-util").WeldUtil
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 24
        return "StickyFireworkController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 30
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 34
    -- upvalues: KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "StickyFireworkController"
end

function self.KnitStart(p2) -- line: 38
    -- upvalues: GameQueryUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), KnitController (copy), StickyFireworkConstants (copy), ItemType (copy), default (copy), GameSound (copy), WeldUtil (copy)
    KnitController.KnitStart(p2)
    default.Client:OnEvent("FireworkStickEvent", function(p3) -- line: 40
        -- upvalues: p2 (copy), GameQueryUtil (copy), AudioManager (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), StickyFireworkConstants (copy), ItemType (copy), GameSound (copy), WeldUtil (copy)
        local v3 = Maid.new()
        local Items = ReplicatedStorage:FindFirstChild("Items")

        if Items ~= nil then
            Items = Items:FindFirstChild(ItemType.STICKY_FIREWORK)

            if Items ~= nil then
                Items = Items:FindFirstChild("Handle")

                if Items ~= nil then
                    Items = Items:Clone()
                end
            end
        end

        if not Items then
            return
        end

        v3:GiveTask(Items)
        Items.Name = "Firework"

        if p3.hitEntity then
            Items.Parent = p3.hitEntity
        end

        if p3.hitEntity then
            local v4 = RaycastParams.new()
            local t4 = {}
            local v5 = #t4
            local Children = p3.hitEntity:GetChildren()

            local function v6(p4) -- line: 64
                return p4.Name ~= "Firework"
            end

            local t5 = {}
            local n1 = 0

            for v7, v8 in Children do
                local _ = v7 - 1

                if v8.Name ~= "Firework" == true then
                    n1 += 1
                    t5[n1] = v8
                end
            end

            table.move(t5, 1, #t5, v5 + 1, t4)
            v4.FilterDescendantsInstances = t4
            v4.FilterType = Enum.RaycastFilterType.Whitelist

            local v9 = GameQueryUtil:raycast(Items.Position, p3.hitPart.Position - Items.Position, v4)

            if if v9 == nil then v9 else v9.Position then
                local Position, Position2, Normal = v9.Position, v9.Position, v9.Normal

                Items.CFrame = CFrame.new(Position, Position2 + Normal)
            end
        end

        v3:GiveTask(WeldUtil:weldParts(p3.hitPart, Items))
        task.wait(StickyFireworkConstants.TIME_TO_LAUNCH_SEC)

        local v10

        if p3.hitEntity == Players.LocalPlayer.Character then
            v10 = true
            p2:getLaunched()
        else
            v10 = false
        end

        AudioManager:playAudio(GameSound.FIREWORK_LAUNCH, {
            position = if v10 then nil else Items.CFrame.Position
        })

        local v11 = AudioManager:playAudio(GameSound.FIREWORK_TRAIL, {
            looped = true,
            position = if v10 then nil else Items.CFrame.Position
        })

        if v11 then
            v3:GiveTask(v11)
        end

        local ParticleEmitter = Items:FindFirstChildWhichIsA("ParticleEmitter")

        if ParticleEmitter then
            ParticleEmitter.Enabled = true
        end

        task.wait(StickyFireworkConstants.LAUNCH_DURATION_SEC)
        p2:playEffect(Items.CFrame)
        v3:DoCleaning()
    end)
end

function self.getLaunched(_) -- line: 123
    -- upvalues: make (copy), Players (copy), StickyFireworkConstants (copy)
    local Character = Players.LocalPlayer.Character

    if Character ~= nil then
        Character = Character.PrimaryPart
    end

    if not Character then
        return nil
    end

    local Character2 = Players.LocalPlayer.Character

    if Character2 ~= nil then
        Character2 = Character2:FindFirstChild("Humanoid")
    end

    local v13 = make("BodyForce", {
        Parent = Character,
        Force = Vector3.new(0, StickyFireworkConstants.FIREWORK_VERTICAL_FORCE * Character.AssemblyMass, 0)
    })

    if Character2 then
        Character2.PlatformStand = true

        local delay = task.delay
        local Character = Character2

        delay(0.2, function() -- line: 143
            -- upvalues: Character (copy)
            Character.PlatformStand = false
        end)
    end

    Character.AssemblyLinearVelocity *= Vector3.new(1, 20, 1)
    task.delay(StickyFireworkConstants.LAUNCH_DURATION_SEC, function() -- line: 151
        -- upvalues: Character (ref), v13 (copy)
        if v13.Parent then
            v13:Destroy()
        end

        local AssemblyLinearVelocity = Character.AssemblyLinearVelocity

        Character.AssemblyLinearVelocity = AssemblyLinearVelocity * Vector3.new(1, 0, 1)
    end)
end

function self.playEffect(_, p7) -- line: 160
    -- upvalues: AudioCategory (copy), AudioManager (copy), KnitClient (copy), FireworkType (copy), GameSound (copy)
    AudioManager:playAudio(GameSound.GOO_SPLAT, {
        rollOffMaxDistance = 45,
        position = p7.Position,
        category = AudioCategory.EFFECTS
    })
    KnitClient.Controllers.FireworkController:playFireworkEffect(p7.Position, FireworkType.NORMAL)
end

KnitClient.CreateController(self.new())

return nil
