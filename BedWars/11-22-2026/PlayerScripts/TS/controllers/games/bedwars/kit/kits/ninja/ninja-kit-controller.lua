-- https://lua.expert

local RuntimeLib = require(game:GetService("ReplicatedStorage"):WaitForChild("rbxts_include"):WaitForChild("RuntimeLib"))
local out = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "game-core", "out")
local AnimationUtil, AudioManager, WatchCharacter = out.AnimationUtil, out.AudioManager, out.WatchCharacter
local KnitClient = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@easy-games", "knit", "src").KnitClient
local Maid = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "maid", "Maid")
local services = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "rbxts_include", "node_modules", "@rbxts", "services")
local Players, ReplicatedStorage, Workspace = services.Players, services.ReplicatedStorage, services.Workspace
local ClientSyncEvents = RuntimeLib.import(script, script.Parent.Parent.Parent.Parent.Parent.Parent.Parent, "client-sync-events").ClientSyncEvents
local AnimationType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-type").AnimationType
local GameAnimationUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "animation", "animation-util").GameAnimationUtil
local BedwarsKit = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "games", "bedwars", "kit", "bedwars-kit").BedwarsKit
local default = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "remotes").default
local GameSound = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "sound", "game-sound").GameSound
local StatusEffectType = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "status-effect", "status-effect-type").StatusEffectType
local EffectUtil = RuntimeLib.import(script, game:GetService("ReplicatedStorage"), "TS", "util", "effect", "effect-util").EffectUtil
local BaseKitController = RuntimeLib.import(script, script.Parent.Parent.Parent, "base-kit-controller").BaseKitController
local t1 = {
    GameSound.NINJA_SMOKE_1,
    GameSound.NINJA_SMOKE_2,
    GameSound.NINJA_SMOKE_3
}
local self = setmetatable({}, {
    __tostring = function() -- __tostring | line: 27
        return "NinjaKitController"
    end,
    __index = BaseKitController
})

self.__index = self

function self.new(...) -- line: 33
    -- upvalues: self (copy)
    local self2 = setmetatable({}, self)

    return self2:constructor(...) or self2
end

function self.constructor(p1) -- line: 37
    -- upvalues: Maid (copy), AnimationType (copy), BedwarsKit (copy), BaseKitController (copy), t1 (copy)
    local NINJA = BedwarsKit.NINJA
    local t5 = {}
    local t6 = {}
    local v3 = #t6

    table.move(t1, 1, #t1, v3 + 1, t6)
    t5.sounds = t6
    t5.animations = { AnimationType.NINJA_RUN }
    BaseKitController.constructor(p1, NINJA, t5)
    p1.Name = "NinjaKitController"
    p1.animationMaid = Maid.new()
end

function self.KnitStart(p2) -- line: 50
    -- upvalues: BaseKitController (copy)
    BaseKitController.KnitStart(p2)
end

function self.onKitLocalActivated(_, _) -- line: 53
end

function self.onKitLocalDeactivated(_) -- line: 55
end

function self.onKitReplicationActivated(p6, _) -- line: 57
    -- upvalues: WatchCharacter (copy), KnitClient (copy), ClientSyncEvents (copy), BedwarsKit (copy), default (copy), StatusEffectType (copy)
    WatchCharacter(function(p8, p9) -- line: 58
        -- upvalues: KnitClient (copy), BedwarsKit (copy)
        if not KnitClient.Controllers.KitController:isUsingKit(p8, BedwarsKit.NINJA) then
            return nil
        end

        local v4 = p9:WaitForChild("Animate", 5)

        if not v4 then
            return nil
        end

        local v5 = v4:WaitForChild("run", 5)

        if not v5 then
            return nil
        end

        local v6 = v5:WaitForChild("RunAnim", 5)

        if not v6 then
            return nil
        end

        v6.AnimationId = "http://www.roblox.com/asset/?id=15516100146"
    end)
    default.Client:OnEvent("NinjaSubstitutionActivated", function(p10) -- line: 78
        -- upvalues: p6 (copy)
        if not p10.player then
            return nil
        end

        p6:playerActivateSubstitution(p10.player)
    end)
    ClientSyncEvents.StatusEffectRemoved:connect(function(p11) -- line: 85
        -- upvalues: p6 (copy), StatusEffectType (copy)
        if p11.statusEffect ~= StatusEffectType.NINJA_INVISIBLE then
            return nil
        end

        p6:removeInvisibility(p11.entityInstance)
    end)
end

function self.onKitReplicationDeactivated(_) -- line: 92
end

function self.onInnateAbilityEnabled(_, _, _) -- line: 94
end

function self.onAbilityUsed(_, _, _) -- line: 96
end

function self.playerActivateSubstitution(_, p20) -- line: 98
    -- upvalues: AudioManager (copy), Players (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t1 (copy)
    local Character

    if p20 ~= nil then
        Character = p20.Character

        if Character ~= nil then
            Character = Character.PrimaryPart
        end
    else
        Character = p20
    end

    if not Character then
        return nil
    end

    local PrimaryPartPosition = p20.Character.PrimaryPart.Position
    local v7 = CFrame.new(PrimaryPartPosition)
    local clone = ReplicatedStorage.Assets.Effects.NinjaSmoke:Clone()

    clone.Parent = Workspace
    clone:PivotTo(v7)
    task.delay(0.5, function() -- line: 116
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:disableEffects(clone:GetDescendants())
    end)
    task.delay(4, function() -- line: 119
        -- upvalues: clone (copy)
        clone:Destroy()
    end)

    local clone2 = ReplicatedStorage.Assets.Misc.NinjaLog:Clone()

    clone2.Parent = Workspace

    local v10 = Vector3.new(math.random(-360, 360), math.random(-360, 360), math.random(-360, 360))

    clone2.PrimaryPart:PivotTo(v7)
    clone2.PrimaryPart.Orientation = v10
    task.delay(8, function() -- line: 130
        -- upvalues: clone2 (copy)
        clone2:Destroy()
    end)
    task.delay(0.5, function() -- line: 134
        -- upvalues: clone2 (copy)
        clone2.PrimaryPart.Anchored = false

        local v12 = Vector3.new(math.random(-1, 1), 0, math.random(-1, 1))
        local PrimaryPart = clone2.PrimaryPart

        if PrimaryPart ~= nil then
            PrimaryPart:ApplyImpulse(v12 * 5)
        end
    end)
    AudioManager:playAudio(t1[math.random(0, #t1 - 1) + 1], {
        position = PrimaryPartPosition
    })

    if p20 == Players.LocalPlayer then
    end
end

function self.removeInvisibility(_, p22) -- line: 151
    -- upvalues: AudioManager (copy), ReplicatedStorage (copy), Workspace (copy), EffectUtil (copy), t1 (copy)
    local Pivot = p22:GetPivot()

    if Pivot ~= nil then
        Pivot = Pivot.Position
    end

    if not Pivot then
        return nil
    end

    local v13 = CFrame.new(Pivot)
    local clone = ReplicatedStorage.Assets.Effects.NinjaSmoke:Clone()

    clone.Parent = Workspace
    clone:PivotTo(v13)
    task.delay(0.5, function() -- line: 166
        -- upvalues: clone (copy), EffectUtil (copy)
        EffectUtil:disableEffects(clone:GetDescendants())
    end)
    task.delay(4, function() -- line: 169
        -- upvalues: clone (copy)
        clone:Destroy()
    end)
    AudioManager:playAudio(t1[math.random(0, #t1 - 1) + 1], {
        position = Pivot
    })
end

function self.setUpAnimation(p23, p24, p25) -- line: 177
    -- upvalues: AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
    local v14 = p25:WaitForChild("Humanoid", 5)

    if not v14 then
        return nil
    end

    local v15

    p23.animationMaid:GiveTask(function() -- line: 183
        -- upvalues: v15 (ref)
        local v16 = v15

        if v16 ~= nil then
            v16:Stop()
        end

        local v17 = v15

        if v17 ~= nil then
            v17:Destroy()
        end
    end)
    p23.animationMaid:GiveTask(v14:GetPropertyChangedSignal("MoveDirection"):Connect(function() -- line: 193
        -- upvalues: p24 (copy), v14 (copy), v15 (ref), AnimationUtil (copy), AnimationType (copy), GameAnimationUtil (copy)
        if not (v14.WalkSpeed > 14) then
            return
        end

        local v18 = v15

        if v18 ~= nil then
            v18:Stop()
        end

        local v19 = v15

        if v19 ~= nil then
            v19:Destroy()
        end

        v15 = AnimationUtil:playAnimation(p24, GameAnimationUtil:getAssetId(AnimationType.NINJA_RUN), {
            looped = true
        })

        local v20 = v15

        if v20 ~= nil then
            v20:AdjustSpeed(1)
        end
    end))
    p23.animationMaid:GiveTask(v14.StateChanged:Connect(function(_, _) -- line: 219
    end))
end

function self.cleanUpAnimation(p28) -- line: 221
    p28.animationMaid:DoCleaning()
end

KnitClient.CreateController(self.new())

return nil
