-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local AudioManager = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out").AudioManager
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, UserInputService = services.Players, services.ReplicatedStorage, services.UserInputService
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local KnitController = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent, "lib", "knit", "knit-controller").KnitController
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local MapWindTunnel = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "game", "map", "map-wind-tunnel").MapWindTunnel
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 21
        return "MapWindTunnelController"
    end,
    __index = KnitController
})

self.__index = self

function self.new(...) -- line: 27
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1, ...) -- line: 31
    -- upvalues: Maid (copy), KnitController (copy)
    KnitController.constructor(p1, ...)
    p1.Name = "MapWindTunnelController"
    p1.characterMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 36
    -- upvalues: Players (copy), KnitController (copy)
    KnitController.KnitStart(p2)
    Players.LocalPlayer.CharacterAdded:Connect(function(p3) -- line: 38
        -- upvalues: p2 (copy)
        return p2:watchCharacter(p3)
    end)
    Players.LocalPlayer.CharacterRemoving:Connect(function(p4) -- line: 41
        -- upvalues: p2 (copy)
        if p2.character ~= p4 then
            return nil
        end

        p2.character = nil
        p2.characterMaid:DoCleaning()
    end)

    if Players.LocalPlayer.Character then
        p2:watchCharacter(Players.LocalPlayer.Character)
    end
end

function self.watchCharacter(p5, p6) -- line: 52
    -- upvalues: AudioManager (copy), KnitClient (copy), Maid (copy), Players (copy), ReplicatedStorage (copy), UserInputService (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), MapWindTunnel (copy), default (copy), GameSound (copy)
    if p5.character == p6 then
        return nil
    end

    p5.character = p6
    p5.characterMaid:DoCleaning()

    local v3 = Maid.new()

    p5.characterMaid = v3

    local v4 = p6:WaitForChild("Humanoid", 5)

    if not (if v4 == nil then v4 else v4:IsA("Humanoid")) or p5.character ~= p6 or p5.characterMaid ~= v3 then
        return nil
    end

    local v5 = Maid.new()
    local v6 = false

    local function v7() -- line: 74
        -- upvalues: v5 (copy), v6 (ref)
        v6 = false
        v5:DoCleaning()
    end

    v3:GiveTask(v7)

    local function v8() -- line: 79
        -- upvalues: p6 (copy), v4 (copy), v5 (copy), v6 (ref), AudioManager (copy), KnitClient (copy), Players (copy), ReplicatedStorage (copy), UserInputService (copy), ClientSyncEvents (copy), AnimationType (copy), GameAnimationUtil (copy), MapWindTunnel (copy), default (copy), GameSound (copy)
        local v9 = p6:GetAttribute(MapWindTunnel.ATTRIBUTE) == true and v4.Health > 0

        if v6 == v9 then
            return nil
        end

        v6 = false
        v5:DoCleaning()

        if not v9 then
            return nil
        end

        v6 = true

        local v10 = time()
        local v11 = false

        v4:ChangeState(Enum.HumanoidStateType.Physics)

        local v12 = GameAnimationUtil:playAnimation(p6, AnimationType.WIND_TUNNEL_FLYING, {
            looped = true
        })

        if v12 then
            v12.Priority = Enum.AnimationPriority.Action
        end

        local v13 = AudioManager:playAudio(GameSound.WIND_TUNNEL_FLYING, {
            looped = true
        })

        v5:GiveTask(function() -- line: 101
            -- upvalues: v12 (copy), v13 (copy), p6 (copy), v4 (copy), Players (copy)
            if v12 ~= nil then
                v12:Stop()
            end

            v13:Destroy()

            if Players.LocalPlayer.Character == p6 and v4.Parent and v4.Health > 0 then
                v4:ChangeState(if v4.FloorMaterial == Enum.Material.Air then Enum.HumanoidStateType.Freefall else Enum.HumanoidStateType.GettingUp)
            end
        end)
        v5:GiveTask(KnitClient.Controllers.ScreenParticlesController:emitParticlesOnScreen({
            keepEnabled = true,
            particleEmitter = { ReplicatedStorage.Assets.Effects.WindTunnelParticles }
        }))
        v5:GiveTask(ClientSyncEvents.PerformCombat:connect(function(p7) -- line: 115
            return p7:setCancelled(true)
        end))
        v5:GiveTask(UserInputService.JumpRequest:Connect(function() -- line: 118
            -- upvalues: v10 (copy), v11 (ref), p6 (copy), Players (copy), MapWindTunnel (copy), default (copy)
            if v11 or time() - v10 < MapWindTunnel.JUMP_BUFFER_SECONDS or Players.LocalPlayer.Character ~= p6 or p6:GetAttribute(MapWindTunnel.ATTRIBUTE) ~= true then
                return nil
            end

            v11 = true
            default.Client:Get("ExitMapWindTunnel"):SendToServer()
        end))
    end

    v3:GiveTask(p6:GetAttributeChangedSignal(MapWindTunnel.ATTRIBUTE):Connect(v8))
    v3:GiveTask(v4.Died:Connect(v7))
    v8()
end

KnitClient.CreateController(self.new())

return nil
