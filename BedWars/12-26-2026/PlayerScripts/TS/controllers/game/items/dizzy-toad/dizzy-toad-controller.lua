-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, RunService, Workspace = services.Players, services.ReplicatedStorage, services.RunService, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local EntityUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "entity", "entity-util").EntityUtil
local ItemType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "item", "item-type").ItemType
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 20
        return "DizzyToadController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 26
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 30
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1)
    p1.Name = "DizzyToadController"
    p1.dizzyMaid = Maid.new()
    p1.dizzinessAngle = 0
    p1.effectMap = {}
end

function self.KnitStart(p2) -- line: 37
    -- upvalues: KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), ClientSyncEvents (copy), KnitController (copy), EntityUtil (copy), ItemType (copy), GameSound (copy), StatusEffectType (copy)
    KnitController.KnitStart(p2)
    KnitClient.Controllers.PreloadController:preloadForItemType(ItemType.DIZZY_TOAD, {
        sounds = { GameSound.TOAD_CROAK }
    })
    ClientSyncEvents.StatusEffectAdded:connect(function(p3) -- line: 42
        -- upvalues: p2 (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), RunService (copy), Workspace (copy), EntityUtil (copy), StatusEffectType (copy)
        if p3.statusEffect ~= StatusEffectType.DIZZY then
            return nil
        end

        if p3.entityInstance == Players.LocalPlayer.Character then
            p2.dizzinessAngle = 0
            RunService:BindToRenderStep("dizzy-status", Enum.RenderPriority.Character.Value + 1, function(p4) -- line: 48
                -- upvalues: p2 (copy), Players (copy)
                p2.dizzinessAngle += p4 * math.random() * 2

                local Character = Players.LocalPlayer.Character

                if Character ~= nil then
                    Character = Character:FindFirstChild("Humanoid")
                end

                if not Character or Character.MoveDirection.Magnitude == 0 then
                    return nil
                end

                Character:Move(CFrame.Angles(0, math.sin(p2.dizzinessAngle * 2 * 3.141592653589793 / 1.2) * 0.5235987755982988, 0) * Character.MoveDirection)
            end)
            p2.dizzyMaid:GiveTask(function() -- line: 63
                -- upvalues: RunService (copy)
                return RunService:UnbindFromRenderStep("dizzy-status")
            end)
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p3.entityInstance)
        local PrimaryPart = p3.entityInstance.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart = PrimaryPart.Position
        end

        local v4 = EntityUtil:getEntity(p3.entityInstance)

        if v4 and PrimaryPart and PlayerFromCharacter and p2.effectMap[PlayerFromCharacter] == nil then
            local v5 = Maid.new()
            local clone = ReplicatedStorage.Assets.Effects.DizzyEffect:Clone()

            v5:GiveTask(clone)
            clone.Parent = Workspace
            clone:PivotTo(CFrame.new(PrimaryPart + Vector3.new(0, 6, 0)))
            p2.effectMap[PlayerFromCharacter] = v5

            local n1 = 0

            v5:GiveTask(RunService.Heartbeat:Connect(function(p5) -- line: 85
                -- upvalues: p3 (copy), PlayerFromCharacter (copy), v4 (copy), v5 (copy), clone (copy), n1 (ref), p2 (copy)
                local PrimaryPart = p3.entityInstance.PrimaryPart

                if PrimaryPart ~= nil then
                    PrimaryPart = PrimaryPart.Position
                end

                if p2.effectMap[PlayerFromCharacter] == nil or v4:isDead() or not PrimaryPart then
                    v5:DoCleaning()

                    return nil
                end

                clone:PivotTo(CFrame.new(PrimaryPart + Vector3.new(0, 6, 0)) * CFrame.Angles(0, -3.141592653589793 * n1 * 5, 0))
                n1 += p5
            end))
        end
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p6) -- line: 105
        -- upvalues: p2 (copy), Players (copy), StatusEffectType (copy)
        if p6.statusEffect ~= StatusEffectType.DIZZY then
            return nil
        end

        local PlayerFromCharacter = Players:GetPlayerFromCharacter(p6.entityInstance)

        if PlayerFromCharacter then
            local v7 = p2.effectMap[PlayerFromCharacter]

            if v7 then
                v7:DoCleaning()
            end

            p2.effectMap[PlayerFromCharacter] = nil
        end

        if p6.entityInstance ~= Players.LocalPlayer.Character then
            return nil
        end

        p2.dizzyMaid:DoCleaning()
    end)
end

KnitClient.CreateController(self.new())

return nil
